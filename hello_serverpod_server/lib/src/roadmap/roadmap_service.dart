import 'package:serverpod/serverpod.dart';

import '../ai/ai_request_guard.dart';
import '../ai/gemini_config.dart';
import '../ai/gemini_http_client.dart';
import '../generated/protocol.dart';
import '../shared/skillbridge_auth.dart';
import '../technology_intelligence/technology_url_utils.dart';
import 'gemini_roadmap_planner.dart';
import 'roadmap_planner.dart';

/// Core domain service for the Adaptive Learning Navigator.
///
/// Enforces strict `authUserId` ownership on every roadmap, step, resource,
/// and goal relationship, keeps [RoadmapStepHistory] strictly append-only,
/// requires transactional permutation checks for reordering, and prevents
/// clients from assigning [EvidenceStatus.verified] on resources.
class RoadmapService {
  final RoadmapPlanner planner;

  const RoadmapService({
    this.planner = const RuleBasedRoadmapPlanner(),
  });

  static const int _maxTitleLength = 180;
  static const int _maxDescriptionLength = 2000;
  static const int _maxObjectiveLength = 1000;
  static const int _maxRationaleLength = 1500;
  static const int _maxEvidenceLength = 2000;
  static const int _maxSourceNameLength = 120;
  static const int _maxShortFieldLength = 100;
  static final AiRequestGuard _aiGuard = AiRequestGuard();

  /// Generates a **draft** roadmap using real server-side Gemini AI grounded in
  /// the caller's goal, skills, recommendations, and optional owned project
  /// workspace. Never modifies active roadmaps and never falls back silently.
  Future<RoadmapDetail> createAiDraftRoadmap(
    Session session, {
    required String authUserId,
    required int relatedLearningGoalId,
    int? relatedProjectWorkspaceId,
    String? title,
    GeminiHttpTransport? transport,
  }) async {
    return _aiGuard.run(
      authUserId: authUserId,
      featureKey: 'roadmap_ai:$relatedLearningGoalId',
      action: () async {
        final config = GeminiConfig.fromSession(session);
        config.requireApiKey();
        ProjectWorkspace? projectContext;
        if (relatedProjectWorkspaceId != null) {
          projectContext = await ProjectWorkspace.db.findFirstRow(
            session,
            where: (t) =>
                t.id.equals(relatedProjectWorkspaceId) &
                t.authUserId.equals(authUserId),
          );
          if (projectContext == null) {
            throw SkillBridgeException(
              code: 'workspace_not_found',
              message:
                  'No project workspace found for ID $relatedProjectWorkspaceId.',
              field: 'relatedProjectWorkspaceId',
              retryable: false,
            );
          }
        }
        final aiService = RoadmapService(
          planner: GeminiRoadmapPlanner(
            client: GeminiJsonClient(
              config: config,
              transport: transport ?? const DartIoGeminiHttpTransport(),
            ),
            projectContext: projectContext,
          ),
        );
        return aiService.createSuggestedDraftRoadmap(
          session,
          authUserId: authUserId,
          relatedLearningGoalId: relatedLearningGoalId,
          title: title?.trim().isNotEmpty == true ? title : null,
        );
      },
    );
  }

  Future<LearningRoadmap> createRoadmap(
    Session session, {
    required String authUserId,
    required String title,
    required String description,
    int? relatedLearningGoalId,
    RoadmapStatus? status,
  }) async {
    if (relatedLearningGoalId != null) {
      await _requireOwnedGoal(
        session,
        authUserId: authUserId,
        goalId: relatedLearningGoalId,
      );
    }

    final now = DateTime.now().toUtc();
    final created = await LearningRoadmap.db.insertRow(
      session,
      LearningRoadmap(
        authUserId: authUserId,
        title: SkillBridgeAuth.requireText(
          title,
          field: 'title',
          maxLength: _maxTitleLength,
        ),
        description: SkillBridgeAuth.requireText(
          description,
          field: 'description',
          maxLength: _maxDescriptionLength,
        ),
        relatedLearningGoalId: relatedLearningGoalId,
        status: status ?? RoadmapStatus.draft,
        createdAt: now,
        updatedAt: now,
      ),
    );
    session.log(
      'Created LearningRoadmap #${created.id} (${created.status.name})',
      level: LogLevel.info,
    );
    return created;
  }

  /// Generates a draft roadmap using [RuleBasedRoadmapPlanner] from actual
  /// caller records. Always persists as [RoadmapStatus.draft] so no active
  /// roadmap is ever silently modified or replaced.
  Future<RoadmapDetail> createSuggestedDraftRoadmap(
    Session session, {
    required String authUserId,
    required int relatedLearningGoalId,
    String? title,
  }) async {
    final goal = await _requireOwnedGoal(
      session,
      authUserId: authUserId,
      goalId: relatedLearningGoalId,
    );
    final profile = await LearnerProfile.db.findFirstRow(
      session,
      where: (t) => t.authUserId.equals(authUserId),
    );
    final preferences = await UserPreferences.db.findFirstRow(
      session,
      where: (t) => t.authUserId.equals(authUserId),
    );
    final skills = await UserSkill.db.find(
      session,
      where: (t) => t.authUserId.equals(authUserId),
      orderBy: (t) => t.updatedAt.desc(),
    );
    final recommendations = await GuidanceRecommendation.db.find(
      session,
      where: (t) =>
          t.authUserId.equals(authUserId) &
          t.relatedLearningGoalId.equals(goal.id!),
      orderBy: (t) => t.createdAt.desc(),
    );

    final drafts = await planner.buildDraftSequence(
      RoadmapPlanningContext(
        authUserId: authUserId,
        goal: goal,
        profile: profile,
        preferences: preferences,
        skills: skills,
        recommendations: recommendations,
      ),
    );

    final cleanedTitle = title?.trim().isNotEmpty == true
        ? SkillBridgeAuth.requireText(
            title!,
            field: 'title',
            maxLength: _maxTitleLength,
          )
        : 'Draft roadmap for "${goal.title}"';

    final now = DateTime.now().toUtc();
    return session.db.transaction((transaction) async {
      final roadmap = await LearningRoadmap.db.insertRow(
        session,
        LearningRoadmap(
          authUserId: authUserId,
          title: cleanedTitle,
          description:
              'Draft learning sequence prepared by ${planner.plannerId} for your goal "${goal.title}". Review, reorder, or edit steps before activating.',
          relatedLearningGoalId: goal.id,
          status: RoadmapStatus.draft,
          createdAt: now,
          updatedAt: now,
        ),
        transaction: transaction,
      );

      final steps = <LearningRoadmapStep>[];
      final history = <RoadmapStepHistory>[];
      for (int i = 0; i < drafts.length; i++) {
        final d = drafts[i];
        final step = await LearningRoadmapStep.db.insertRow(
          session,
          LearningRoadmapStep(
            roadmapId: roadmap.id!,
            authUserId: authUserId,
            title: d.title,
            description: d.description,
            learningObjective: d.learningObjective,
            rationale: d.rationale,
            stepOrder: i,
            status: RoadmapStepStatus.pending,
            relatedSkillName: d.relatedSkillName,
            estimatedDuration: d.estimatedDuration,
            createdAt: now,
            updatedAt: now,
          ),
          transaction: transaction,
        );
        steps.add(step);
        history.add(
          await _appendHistory(
            session,
            roadmapId: roadmap.id!,
            stepId: step.id!,
            authUserId: authUserId,
            previousStatus: null,
            newStatus: RoadmapStepStatus.pending,
            note: 'Draft step proposed by ${planner.plannerId}.',
            transaction: transaction,
          ),
        );
      }

      return RoadmapDetail(
        roadmap: roadmap,
        steps: steps,
        history: history,
      );
    });
  }

  Future<List<LearningRoadmap>> getRoadmaps(
    Session session, {
    required String authUserId,
    RoadmapStatus? status,
    int? relatedLearningGoalId,
  }) async {
    if (relatedLearningGoalId != null) {
      await _requireOwnedGoal(
        session,
        authUserId: authUserId,
        goalId: relatedLearningGoalId,
      );
    }

    return LearningRoadmap.db.find(
      session,
      where: (t) {
        Expression<dynamic> filter = t.authUserId.equals(authUserId);
        if (status != null) {
          filter = filter & t.status.equals(status);
        }
        if (relatedLearningGoalId != null) {
          filter =
              filter & t.relatedLearningGoalId.equals(relatedLearningGoalId);
        }
        return filter;
      },
      orderBy: (t) => t.updatedAt.desc(),
    );
  }

  Future<RoadmapDetail> getRoadmapById(
    Session session, {
    required String authUserId,
    required int id,
  }) async {
    final roadmap = await _requireOwnedRoadmap(
      session,
      authUserId: authUserId,
      roadmapId: id,
    );
    final steps = await LearningRoadmapStep.db.find(
      session,
      where: (t) =>
          t.roadmapId.equals(roadmap.id!) & t.authUserId.equals(authUserId),
      orderBy: (t) => t.stepOrder,
    );
    final history = await RoadmapStepHistory.db.find(
      session,
      where: (t) =>
          t.roadmapId.equals(roadmap.id!) & t.authUserId.equals(authUserId),
      orderBy: (t) => t.changedAt.desc(),
    );

    return RoadmapDetail(
      roadmap: roadmap,
      steps: steps,
      history: history,
    );
  }

  Future<LearningRoadmap> updateRoadmap(
    Session session, {
    required String authUserId,
    required int id,
    String? title,
    String? description,
    int? relatedLearningGoalId,
    bool? clearRelatedLearningGoal,
  }) async {
    final existing = await _requireOwnedRoadmap(
      session,
      authUserId: authUserId,
      roadmapId: id,
    );

    if (title != null) {
      existing.title = SkillBridgeAuth.requireText(
        title,
        field: 'title',
        maxLength: _maxTitleLength,
      );
    }
    if (description != null) {
      existing.description = SkillBridgeAuth.requireText(
        description,
        field: 'description',
        maxLength: _maxDescriptionLength,
      );
    }
    if (clearRelatedLearningGoal == true) {
      existing.relatedLearningGoalId = null;
    } else if (relatedLearningGoalId != null) {
      await _requireOwnedGoal(
        session,
        authUserId: authUserId,
        goalId: relatedLearningGoalId,
      );
      existing.relatedLearningGoalId = relatedLearningGoalId;
    }
    existing.updatedAt = DateTime.now().toUtc();

    return LearningRoadmap.db.updateRow(session, existing);
  }

  Future<LearningRoadmap> updateRoadmapStatus(
    Session session, {
    required String authUserId,
    required int id,
    required RoadmapStatus status,
  }) async {
    final existing = await _requireOwnedRoadmap(
      session,
      authUserId: authUserId,
      roadmapId: id,
    );

    if (existing.status == status) {
      return existing;
    }

    existing.status = status;
    existing.updatedAt = DateTime.now().toUtc();
    final updated = await LearningRoadmap.db.updateRow(
      session,
      existing,
      columns: (t) => [t.status, t.updatedAt],
    );
    session.log(
      'Updated LearningRoadmap #${updated.id} status to ${status.name}',
      level: LogLevel.info,
    );
    return updated;
  }

  Future<LearningRoadmap> deleteRoadmap(
    Session session, {
    required String authUserId,
    required int id,
  }) async {
    final existing = await _requireOwnedRoadmap(
      session,
      authUserId: authUserId,
      roadmapId: id,
    );
    return LearningRoadmap.db.deleteRow(session, existing);
  }

  Future<LearningRoadmapStep> addRoadmapStep(
    Session session, {
    required String authUserId,
    required int roadmapId,
    required String title,
    required String description,
    required String learningObjective,
    String? rationale,
    String? relatedSkillName,
    String? estimatedDuration,
  }) async {
    final roadmap = await _requireOwnedRoadmap(
      session,
      authUserId: authUserId,
      roadmapId: roadmapId,
    );

    final cleanedTitle = SkillBridgeAuth.requireText(
      title,
      field: 'title',
      maxLength: _maxTitleLength,
    );
    final cleanedDesc = SkillBridgeAuth.requireText(
      description,
      field: 'description',
      maxLength: _maxDescriptionLength,
    );
    final cleanedObjective = SkillBridgeAuth.requireText(
      learningObjective,
      field: 'learningObjective',
      maxLength: _maxObjectiveLength,
    );
    final cleanedRationale = _cleanOptional(
      rationale,
      field: 'rationale',
      maxLength: _maxRationaleLength,
    );
    final cleanedSkill = _cleanOptional(
      relatedSkillName,
      field: 'relatedSkillName',
      maxLength: _maxShortFieldLength,
    );
    final cleanedDuration = _cleanOptional(
      estimatedDuration,
      field: 'estimatedDuration',
      maxLength: _maxShortFieldLength,
    );

    return session.db.transaction((transaction) async {
      final currentSteps = await LearningRoadmapStep.db.find(
        session,
        where: (t) =>
            t.roadmapId.equals(roadmap.id!) & t.authUserId.equals(authUserId),
        transaction: transaction,
      );
      final nextOrder = currentSteps.isEmpty
          ? 0
          : currentSteps
                    .map((s) => s.stepOrder)
                    .reduce((a, b) => a > b ? a : b) +
                1;

      final now = DateTime.now().toUtc();
      final step = await LearningRoadmapStep.db.insertRow(
        session,
        LearningRoadmapStep(
          roadmapId: roadmap.id!,
          authUserId: authUserId,
          title: cleanedTitle,
          description: cleanedDesc,
          learningObjective: cleanedObjective,
          rationale: cleanedRationale,
          stepOrder: nextOrder,
          status: RoadmapStepStatus.pending,
          relatedSkillName: cleanedSkill,
          estimatedDuration: cleanedDuration,
          createdAt: now,
          updatedAt: now,
        ),
        transaction: transaction,
      );

      await _appendHistory(
        session,
        roadmapId: roadmap.id!,
        stepId: step.id!,
        authUserId: authUserId,
        previousStatus: null,
        newStatus: RoadmapStepStatus.pending,
        note: 'Step added.',
        transaction: transaction,
      );

      roadmap.updatedAt = now;
      await LearningRoadmap.db.updateRow(
        session,
        roadmap,
        columns: (t) => [t.updatedAt],
        transaction: transaction,
      );
      return step;
    });
  }

  Future<LearningRoadmapStep> updateRoadmapStep(
    Session session, {
    required String authUserId,
    required int stepId,
    String? title,
    String? description,
    String? learningObjective,
    String? rationale,
    RoadmapStepStatus? status,
    String? relatedSkillName,
    String? estimatedDuration,
    String? completionEvidence,
    String? historyNote,
  }) async {
    return session.db.transaction((transaction) async {
      final existing = await _requireOwnedStep(
        session,
        authUserId: authUserId,
        stepId: stepId,
        transaction: transaction,
      );
      final previousStatus = existing.status;

      if (title != null) {
        existing.title = SkillBridgeAuth.requireText(
          title,
          field: 'title',
          maxLength: _maxTitleLength,
        );
      }
      if (description != null) {
        existing.description = SkillBridgeAuth.requireText(
          description,
          field: 'description',
          maxLength: _maxDescriptionLength,
        );
      }
      if (learningObjective != null) {
        existing.learningObjective = SkillBridgeAuth.requireText(
          learningObjective,
          field: 'learningObjective',
          maxLength: _maxObjectiveLength,
        );
      }
      if (rationale != null) {
        existing.rationale = _cleanOptional(
          rationale,
          field: 'rationale',
          maxLength: _maxRationaleLength,
        );
      }
      if (relatedSkillName != null) {
        existing.relatedSkillName = _cleanOptional(
          relatedSkillName,
          field: 'relatedSkillName',
          maxLength: _maxShortFieldLength,
        );
      }
      if (estimatedDuration != null) {
        existing.estimatedDuration = _cleanOptional(
          estimatedDuration,
          field: 'estimatedDuration',
          maxLength: _maxShortFieldLength,
        );
      }
      if (completionEvidence != null) {
        existing.completionEvidence = _cleanOptional(
          completionEvidence,
          field: 'completionEvidence',
          maxLength: _maxEvidenceLength,
        );
      }

      final now = DateTime.now().toUtc();
      if (status != null) {
        if (status == RoadmapStepStatus.completed &&
            (existing.completionEvidence == null ||
                existing.completionEvidence!.trim().isEmpty)) {
          throw SkillBridgeException(
            code: 'validation_error',
            message:
                'User-provided completionEvidence is required to mark a step completed.',
            field: 'completionEvidence',
            retryable: false,
          );
        }
        existing.status = status;
        existing.completedAt = status == RoadmapStepStatus.completed
            ? now
            : null;
      }

      existing.updatedAt = now;
      final updated = await LearningRoadmapStep.db.updateRow(
        session,
        existing,
        transaction: transaction,
      );

      if (status != null && status != previousStatus) {
        await _appendHistory(
          session,
          roadmapId: updated.roadmapId,
          stepId: updated.id!,
          authUserId: authUserId,
          previousStatus: previousStatus,
          newStatus: status,
          note: _cleanOptional(
            historyNote,
            field: 'historyNote',
            maxLength: _maxRationaleLength,
          ),
          evidenceSnapshot: updated.completionEvidence,
          transaction: transaction,
        );
      }
      return updated;
    });
  }

  /// Atomically reorders steps for [roadmapId] after verifying ownership and
  /// confirming [orderedStepIds] is an exact permutation of the roadmap's steps.
  Future<List<LearningRoadmapStep>> reorderRoadmapSteps(
    Session session, {
    required String authUserId,
    required int roadmapId,
    required List<int> orderedStepIds,
  }) async {
    return session.db.transaction((transaction) async {
      final roadmap = await _requireOwnedRoadmap(
        session,
        authUserId: authUserId,
        roadmapId: roadmapId,
        transaction: transaction,
      );

      final steps = await LearningRoadmapStep.db.find(
        session,
        where: (t) =>
            t.roadmapId.equals(roadmap.id!) & t.authUserId.equals(authUserId),
        transaction: transaction,
      );

      final stepById = <int, LearningRoadmapStep>{
        for (final s in steps) s.id!: s,
      };
      final uniqueProvided = orderedStepIds.toSet();

      if (uniqueProvided.length != orderedStepIds.length) {
        throw SkillBridgeException(
          code: 'validation_error',
          message: 'orderedStepIds must not contain duplicate step IDs.',
          field: 'orderedStepIds',
          retryable: false,
        );
      }

      if (uniqueProvided.length != stepById.length ||
          !uniqueProvided.every(stepById.containsKey)) {
        throw SkillBridgeException(
          code: 'invalid_step_reorder',
          message:
              'orderedStepIds must include every step belonging to roadmap $roadmapId and no foreign step IDs.',
          field: 'orderedStepIds',
          retryable: false,
        );
      }

      final now = DateTime.now().toUtc();
      final reordered = <LearningRoadmapStep>[];
      for (int i = 0; i < orderedStepIds.length; i++) {
        final step = stepById[orderedStepIds[i]]!;
        step.stepOrder = i;
        step.updatedAt = now;
        reordered.add(
          await LearningRoadmapStep.db.updateRow(
            session,
            step,
            columns: (t) => [t.stepOrder, t.updatedAt],
            transaction: transaction,
          ),
        );
      }

      roadmap.updatedAt = now;
      await LearningRoadmap.db.updateRow(
        session,
        roadmap,
        columns: (t) => [t.updatedAt],
        transaction: transaction,
      );
      return reordered;
    });
  }

  /// Marks a roadmap step completed with required user-provided evidence.
  ///
  /// Never automatically elevates any [UserSkill] to `independentlyEvidenced`.
  Future<LearningRoadmapStep> completeRoadmapStep(
    Session session, {
    required String authUserId,
    required int stepId,
    required String completionEvidence,
    String? note,
  }) async {
    final cleanedEvidence = SkillBridgeAuth.requireText(
      completionEvidence,
      field: 'completionEvidence',
      maxLength: _maxEvidenceLength,
    );
    return updateRoadmapStep(
      session,
      authUserId: authUserId,
      stepId: stepId,
      status: RoadmapStepStatus.completed,
      completionEvidence: cleanedEvidence,
      historyNote: note ?? 'Step completed with user-provided evidence.',
    );
  }

  Future<List<LearningResource>> getRoadmapResources(
    Session session, {
    required String authUserId,
    required int roadmapId,
    int? stepId,
  }) async {
    final roadmap = await _requireOwnedRoadmap(
      session,
      authUserId: authUserId,
      roadmapId: roadmapId,
    );

    if (stepId != null) {
      final step = await _requireOwnedStep(
        session,
        authUserId: authUserId,
        stepId: stepId,
      );
      if (step.roadmapId != roadmap.id) {
        throw SkillBridgeException(
          code: 'step_roadmap_mismatch',
          message: 'Step $stepId does not belong to roadmap $roadmapId.',
          field: 'stepId',
          retryable: false,
        );
      }
    }

    final links = await RoadmapStepResource.db.find(
      session,
      where: (t) {
        Expression<dynamic> filter =
            t.roadmapId.equals(roadmap.id!) & t.authUserId.equals(authUserId);
        if (stepId != null) {
          filter = filter & t.stepId.equals(stepId);
        }
        return filter;
      },
      orderBy: (t) => t.attachedAt.desc(),
    );
    if (links.isEmpty) {
      return const [];
    }

    final resourceIds = links.map((l) => l.resourceId).toSet();
    final allOwned = await LearningResource.db.find(
      session,
      where: (t) => t.authUserId.equals(authUserId) & t.id.inSet(resourceIds),
      orderBy: (t) => t.updatedAt.desc(),
    );
    return allOwned;
  }

  /// Attaches either an existing owned [resourceId] OR creates a new validated
  /// [LearningResource] (rejecting duplicate canonical URLs for the user and
  /// blocking client assignment of [EvidenceStatus.verified]) and links it to
  /// [stepId].
  Future<LearningResource> attachResourceToStep(
    Session session, {
    required String authUserId,
    required int stepId,
    int? resourceId,
    String? title,
    String? description,
    String? resourceUrl,
    ResourceType? resourceType,
    TechnologyDomain? technologyDomain,
    String? sourceName,
    EvidenceStatus? verificationStatus,
  }) async {
    return session.db.transaction((transaction) async {
      final step = await _requireOwnedStep(
        session,
        authUserId: authUserId,
        stepId: stepId,
        transaction: transaction,
      );

      final LearningResource resource;
      if (resourceId != null) {
        final existing = await LearningResource.db.findFirstRow(
          session,
          where: (t) =>
              t.id.equals(resourceId) & t.authUserId.equals(authUserId),
          transaction: transaction,
        );
        if (existing == null) {
          throw SkillBridgeException(
            code: 'resource_not_found',
            message: 'No learning resource found for ID $resourceId.',
            field: 'resourceId',
            retryable: false,
          );
        }
        resource = existing;
      } else {
        final status = verificationStatus ?? EvidenceStatus.sourceProvided;
        if (status == EvidenceStatus.verified) {
          throw SkillBridgeException(
            code: 'forbidden_evidence_status',
            message:
                'EvidenceStatus.verified can only be assigned by a trusted server-side verification process.',
            field: 'verificationStatus',
            retryable: false,
          );
        }

        if (title == null ||
            description == null ||
            resourceUrl == null ||
            resourceType == null ||
            technologyDomain == null ||
            sourceName == null) {
          throw SkillBridgeException(
            code: 'validation_error',
            message:
                'Provide either resourceId or all required resource fields (title, description, resourceUrl, resourceType, technologyDomain, sourceName).',
            field: 'resourceId',
            retryable: false,
          );
        }

        final normalized = TechnologyUrlUtils.validateAndNormalize(
          resourceUrl,
          field: 'resourceUrl',
        );
        final duplicate = await LearningResource.db.findFirstRow(
          session,
          where: (t) =>
              t.authUserId.equals(authUserId) &
              t.normalizedResourceUrl.equals(normalized.normalizedUrl),
          transaction: transaction,
        );
        if (duplicate != null) {
          resource = duplicate;
        } else {
          final now = DateTime.now().toUtc();
          resource = await LearningResource.db.insertRow(
            session,
            LearningResource(
              authUserId: authUserId,
              title: SkillBridgeAuth.requireText(
                title,
                field: 'title',
                maxLength: _maxTitleLength,
              ),
              description: SkillBridgeAuth.requireText(
                description,
                field: 'description',
                maxLength: _maxDescriptionLength,
              ),
              resourceUrl: normalized.sourceUrl,
              normalizedResourceUrl: normalized.normalizedUrl,
              resourceType: resourceType,
              technologyDomain: technologyDomain,
              sourceName: SkillBridgeAuth.requireText(
                sourceName,
                field: 'sourceName',
                maxLength: _maxSourceNameLength,
              ),
              verificationStatus: status,
              createdAt: now,
              updatedAt: now,
            ),
            transaction: transaction,
          );
        }
      }

      final alreadyLinked = await RoadmapStepResource.db.findFirstRow(
        session,
        where: (t) =>
            t.stepId.equals(step.id!) & t.resourceId.equals(resource.id!),
        transaction: transaction,
      );
      if (alreadyLinked == null) {
        await RoadmapStepResource.db.insertRow(
          session,
          RoadmapStepResource(
            roadmapId: step.roadmapId,
            stepId: step.id!,
            resourceId: resource.id!,
            authUserId: authUserId,
            attachedAt: DateTime.now().toUtc(),
          ),
          transaction: transaction,
        );
      }

      return resource;
    });
  }

  Future<RoadmapStepHistory> _appendHistory(
    Session session, {
    required int roadmapId,
    required int stepId,
    required String authUserId,
    required RoadmapStepStatus? previousStatus,
    required RoadmapStepStatus newStatus,
    String? note,
    String? evidenceSnapshot,
    required Transaction transaction,
  }) {
    return RoadmapStepHistory.db.insertRow(
      session,
      RoadmapStepHistory(
        roadmapId: roadmapId,
        stepId: stepId,
        authUserId: authUserId,
        previousStatus: previousStatus,
        newStatus: newStatus,
        note: note,
        evidenceSnapshot: evidenceSnapshot,
        changedAt: DateTime.now().toUtc(),
      ),
      transaction: transaction,
    );
  }

  Future<LearningGoal> _requireOwnedGoal(
    Session session, {
    required String authUserId,
    required int goalId,
  }) async {
    if (goalId <= 0) {
      throw SkillBridgeException(
        code: 'invalid_goal_id',
        message: 'Learning goal ID must be a positive integer.',
        field: 'relatedLearningGoalId',
        retryable: false,
      );
    }
    final goal = await LearningGoal.db.findFirstRow(
      session,
      where: (t) => t.id.equals(goalId) & t.authUserId.equals(authUserId),
    );
    if (goal == null) {
      throw SkillBridgeException(
        code: 'goal_not_found',
        message: 'No learning goal found for ID $goalId.',
        field: 'relatedLearningGoalId',
        retryable: false,
      );
    }
    return goal;
  }

  Future<LearningRoadmap> _requireOwnedRoadmap(
    Session session, {
    required String authUserId,
    required int roadmapId,
    Transaction? transaction,
  }) async {
    if (roadmapId <= 0) {
      throw SkillBridgeException(
        code: 'invalid_roadmap_id',
        message: 'Roadmap ID must be a positive integer.',
        field: 'roadmapId',
        retryable: false,
      );
    }
    final roadmap = await LearningRoadmap.db.findFirstRow(
      session,
      where: (t) => t.id.equals(roadmapId) & t.authUserId.equals(authUserId),
      transaction: transaction,
    );
    if (roadmap == null) {
      throw SkillBridgeException(
        code: 'roadmap_not_found',
        message: 'No learning roadmap found for ID $roadmapId.',
        field: 'roadmapId',
        retryable: false,
      );
    }
    return roadmap;
  }

  Future<LearningRoadmapStep> _requireOwnedStep(
    Session session, {
    required String authUserId,
    required int stepId,
    Transaction? transaction,
  }) async {
    if (stepId <= 0) {
      throw SkillBridgeException(
        code: 'invalid_step_id',
        message: 'Step ID must be a positive integer.',
        field: 'stepId',
        retryable: false,
      );
    }
    final step = await LearningRoadmapStep.db.findFirstRow(
      session,
      where: (t) => t.id.equals(stepId) & t.authUserId.equals(authUserId),
      transaction: transaction,
    );
    if (step == null) {
      throw SkillBridgeException(
        code: 'roadmap_step_not_found',
        message: 'No roadmap step found for ID $stepId.',
        field: 'stepId',
        retryable: false,
      );
    }
    return step;
  }

  String? _cleanOptional(
    String? value, {
    required String field,
    required int maxLength,
  }) {
    if (value == null) return null;
    final cleaned = value.trim();
    if (cleaned.isEmpty) return null;
    if (cleaned.length > maxLength) {
      throw SkillBridgeException(
        code: 'validation_error',
        message: 'The $field field must be $maxLength characters or fewer.',
        field: field,
        retryable: false,
      );
    }
    return cleaned;
  }
}
