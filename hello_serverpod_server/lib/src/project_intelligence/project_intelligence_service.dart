import 'package:serverpod/serverpod.dart';

import '../ai/ai_request_guard.dart';
import '../ai/gemini_config.dart';
import '../ai/gemini_http_client.dart';
import '../generated/protocol.dart';
import '../shared/skillbridge_auth.dart';
import '../technology_intelligence/technology_url_utils.dart';
import 'gemini_project_analysis_provider.dart';
import 'project_analysis_provider.dart';

/// Core domain service for Project Intelligence.
///
/// Validates ownership and existence of all parent and linked records before
/// database writes, rejects malformed evidence URLs, and creates roadmap drafts
/// transactionally without ever altering existing active roadmaps.
class ProjectIntelligenceService {
  const ProjectIntelligenceService();

  static const int _maxTitleLength = 180;
  static const int _maxLongTextLength = 4000;
  static const int _maxListItemLength = 300;
  static const int _maxEvidenceRefLength = 2048;
  static final AiRequestGuard _aiGuard = AiRequestGuard();

  /// Generates and persists a Gemini-powered [ProjectAnalysis] keeping facts,
  /// assumptions, suggestions, and unknowns strictly separated.
  /// Never silently falls back to rule-based output.
  Future<ProjectAnalysis> generateAiProjectAnalysis(
    Session session, {
    required String authUserId,
    required int workspaceId,
    ProjectAnalysisType? analysisType,
    GeminiHttpTransport? transport,
  }) async {
    return _aiGuard.run(
      authUserId: authUserId,
      featureKey: 'project_analysis_ai:$workspaceId',
      action: () async {
        final config = GeminiConfig.fromSession(session);
        config.requireApiKey();
        final context = await _loadAiContext(
          session,
          authUserId: authUserId,
          workspaceId: workspaceId,
        );
        final priorAnalyses = await ProjectAnalysis.db.find(
          session,
          where: (t) =>
              t.workspaceId.equals(workspaceId) &
              t.authUserId.equals(authUserId),
          orderBy: (t) => t.createdAt.desc(),
          limit: 3,
        );
        final provider = GeminiProjectAnalysisProvider(
          client: GeminiJsonClient(
            config: config,
            transport: transport ?? const DartIoGeminiHttpTransport(),
          ),
          analysisType: analysisType ?? ProjectAnalysisType.problemFraming,
          existingAnalyses: priorAnalyses,
        );
        final draft = await provider.analyze(context);

        final findingsText = [
          if (draft.facts.isNotEmpty)
            'FACTS (user-provided):\n${draft.facts.map((e) => '- $e').join('\n')}',
          if (draft.suggestions.isNotEmpty)
            'AI SUGGESTIONS (${provider.providerId}):\n${draft.suggestions.map((e) => '- $e').join('\n')}',
        ].join('\n\n');
        final assumptionsText = draft.assumptions.isEmpty
            ? 'No explicit assumptions identified.'
            : draft.assumptions.map((e) => '- $e').join('\n');
        final limitationsText = draft.unknowns.isEmpty
            ? 'Review feasibility and validate directly with target users.'
            : draft.unknowns.map((e) => '- $e').join('\n');

        return addProjectAnalysis(
          session,
          authUserId: authUserId,
          workspaceId: workspaceId,
          analysisType: draft.analysisType,
          findings: _truncate(findingsText, _maxLongTextLength),
          assumptions: _truncate(assumptionsText, _maxLongTextLength),
          limitations: _truncate(limitationsText, _maxLongTextLength),
          evidenceReferences: draft.evidenceReferences,
        );
      },
    );
  }

  /// Generates and persists a draft [ProjectPlan] using real Gemini AI.
  /// Never silently falls back to rule-based output.
  Future<ProjectPlan> generateAiProjectPlan(
    Session session, {
    required String authUserId,
    required int workspaceId,
    String? title,
    GeminiHttpTransport? transport,
  }) async {
    return _aiGuard.run(
      authUserId: authUserId,
      featureKey: 'project_plan_ai:$workspaceId',
      action: () async {
        final config = GeminiConfig.fromSession(session);
        config.requireApiKey();
        final context = await _loadAiContext(
          session,
          authUserId: authUserId,
          workspaceId: workspaceId,
        );
        final priorAnalyses = await ProjectAnalysis.db.find(
          session,
          where: (t) =>
              t.workspaceId.equals(workspaceId) &
              t.authUserId.equals(authUserId),
          orderBy: (t) => t.createdAt.desc(),
          limit: 3,
        );
        final provider = GeminiProjectAnalysisProvider(
          client: GeminiJsonClient(
            config: config,
            transport: transport ?? const DartIoGeminiHttpTransport(),
          ),
          existingAnalyses: priorAnalyses,
        );
        final draft = await provider.generateProjectPlanDraft(
          context,
          requestedTitle: title,
        );

        final stampedArch =
            '[Generated by ${provider.providerId} — review before approving]\n${draft.architectureDescription}';
        return createProjectPlan(
          session,
          authUserId: authUserId,
          workspaceId: workspaceId,
          title: draft.title,
          architectureDescription: _truncate(stampedArch, _maxLongTextLength),
          suggestedTechnologyStack: draft.suggestedTechnologyStack,
          mvpScope: _truncate(draft.mvpScope, _maxLongTextLength),
          dependencies: draft.dependencies,
          risks: draft.risks,
          validationQuestions: draft.validationQuestions,
          status: ProjectPlanStatus.draft,
        );
      },
    );
  }

  Future<ProjectAnalysisContext> _loadAiContext(
    Session session, {
    required String authUserId,
    required int workspaceId,
  }) async {
    final workspace = await _requireOwnedWorkspace(
      session,
      authUserId: authUserId,
      workspaceId: workspaceId,
    );
    final profile = await LearnerProfile.db.findFirstRow(
      session,
      where: (t) => t.authUserId.equals(authUserId),
    );
    final skills = await UserSkill.db.find(
      session,
      where: (t) => t.authUserId.equals(authUserId),
      orderBy: (t) => t.updatedAt.desc(),
      limit: 15,
    );
    LearningGoal? relatedGoal;
    if (workspace.relatedLearningGoalId != null) {
      relatedGoal = await LearningGoal.db.findFirstRow(
        session,
        where: (t) =>
            t.id.equals(workspace.relatedLearningGoalId!) &
            t.authUserId.equals(authUserId),
      );
    }
    return ProjectAnalysisContext(
      authUserId: authUserId,
      workspace: workspace,
      profile: profile,
      skills: skills,
      relatedGoal: relatedGoal,
    );
  }

  String _truncate(String value, int maxLen) =>
      value.length <= maxLen ? value : value.substring(0, maxLen);

  Future<ProjectWorkspace> createWorkspace(
    Session session, {
    required String authUserId,
    required String title,
    required String problemStatement,
    required String targetUsers,
    required String currentAlternatives,
    required String proposedApproach,
    ProjectStage? projectStage,
    int? relatedIdeaId,
    int? relatedLearningGoalId,
  }) async {
    if (relatedIdeaId != null) {
      await _requireExistingIdea(session, relatedIdeaId);
    }
    if (relatedLearningGoalId != null) {
      await _requireOwnedGoal(
        session,
        authUserId: authUserId,
        goalId: relatedLearningGoalId,
      );
    }

    final now = DateTime.now().toUtc();
    final created = await ProjectWorkspace.db.insertRow(
      session,
      ProjectWorkspace(
        authUserId: authUserId,
        title: SkillBridgeAuth.requireText(
          title,
          field: 'title',
          maxLength: _maxTitleLength,
        ),
        problemStatement: SkillBridgeAuth.requireText(
          problemStatement,
          field: 'problemStatement',
          maxLength: _maxLongTextLength,
        ),
        targetUsers: SkillBridgeAuth.requireText(
          targetUsers,
          field: 'targetUsers',
          maxLength: _maxLongTextLength,
        ),
        currentAlternatives: SkillBridgeAuth.requireText(
          currentAlternatives,
          field: 'currentAlternatives',
          maxLength: _maxLongTextLength,
        ),
        proposedApproach: SkillBridgeAuth.requireText(
          proposedApproach,
          field: 'proposedApproach',
          maxLength: _maxLongTextLength,
        ),
        projectStage: projectStage ?? ProjectStage.exploration,
        relatedIdeaId: relatedIdeaId,
        relatedLearningGoalId: relatedLearningGoalId,
        createdAt: now,
        updatedAt: now,
      ),
    );
    session.log(
      'Created ProjectWorkspace #${created.id} (${created.projectStage.name})',
      level: LogLevel.info,
    );
    return created;
  }

  Future<List<ProjectWorkspace>> getWorkspaces(
    Session session, {
    required String authUserId,
    ProjectStage? projectStage,
    int? relatedLearningGoalId,
  }) async {
    if (relatedLearningGoalId != null) {
      await _requireOwnedGoal(
        session,
        authUserId: authUserId,
        goalId: relatedLearningGoalId,
      );
    }

    return ProjectWorkspace.db.find(
      session,
      where: (t) {
        Expression<dynamic> filter = t.authUserId.equals(authUserId);
        if (projectStage != null) {
          filter = filter & t.projectStage.equals(projectStage);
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

  Future<ProjectWorkspaceDetail> getWorkspaceById(
    Session session, {
    required String authUserId,
    required int id,
  }) async {
    final workspace = await _requireOwnedWorkspace(
      session,
      authUserId: authUserId,
      workspaceId: id,
    );
    final analyses = await ProjectAnalysis.db.find(
      session,
      where: (t) =>
          t.workspaceId.equals(workspace.id!) & t.authUserId.equals(authUserId),
      orderBy: (t) => t.createdAt.desc(),
    );
    final plans = await ProjectPlan.db.find(
      session,
      where: (t) =>
          t.workspaceId.equals(workspace.id!) & t.authUserId.equals(authUserId),
      orderBy: (t) => t.updatedAt.desc(),
    );

    return ProjectWorkspaceDetail(
      workspace: workspace,
      analyses: analyses,
      plans: plans,
    );
  }

  Future<ProjectWorkspace> updateWorkspace(
    Session session, {
    required String authUserId,
    required int id,
    String? title,
    String? problemStatement,
    String? targetUsers,
    String? currentAlternatives,
    String? proposedApproach,
    ProjectStage? projectStage,
    int? relatedIdeaId,
    bool? clearRelatedIdea,
    int? relatedLearningGoalId,
    bool? clearRelatedLearningGoal,
  }) async {
    final existing = await _requireOwnedWorkspace(
      session,
      authUserId: authUserId,
      workspaceId: id,
    );

    if (title != null) {
      existing.title = SkillBridgeAuth.requireText(
        title,
        field: 'title',
        maxLength: _maxTitleLength,
      );
    }
    if (problemStatement != null) {
      existing.problemStatement = SkillBridgeAuth.requireText(
        problemStatement,
        field: 'problemStatement',
        maxLength: _maxLongTextLength,
      );
    }
    if (targetUsers != null) {
      existing.targetUsers = SkillBridgeAuth.requireText(
        targetUsers,
        field: 'targetUsers',
        maxLength: _maxLongTextLength,
      );
    }
    if (currentAlternatives != null) {
      existing.currentAlternatives = SkillBridgeAuth.requireText(
        currentAlternatives,
        field: 'currentAlternatives',
        maxLength: _maxLongTextLength,
      );
    }
    if (proposedApproach != null) {
      existing.proposedApproach = SkillBridgeAuth.requireText(
        proposedApproach,
        field: 'proposedApproach',
        maxLength: _maxLongTextLength,
      );
    }
    if (projectStage != null) {
      existing.projectStage = projectStage;
    }
    if (clearRelatedIdea == true) {
      existing.relatedIdeaId = null;
    } else if (relatedIdeaId != null) {
      await _requireExistingIdea(session, relatedIdeaId);
      existing.relatedIdeaId = relatedIdeaId;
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

    return ProjectWorkspace.db.updateRow(session, existing);
  }

  Future<ProjectWorkspace> deleteWorkspace(
    Session session, {
    required String authUserId,
    required int id,
  }) async {
    final existing = await _requireOwnedWorkspace(
      session,
      authUserId: authUserId,
      workspaceId: id,
    );
    return ProjectWorkspace.db.deleteRow(session, existing);
  }

  Future<ProjectWorkspace> linkProjectToLearningGoal(
    Session session, {
    required String authUserId,
    required int workspaceId,
    required int learningGoalId,
  }) async {
    final workspace = await _requireOwnedWorkspace(
      session,
      authUserId: authUserId,
      workspaceId: workspaceId,
    );
    await _requireOwnedGoal(
      session,
      authUserId: authUserId,
      goalId: learningGoalId,
    );
    workspace.relatedLearningGoalId = learningGoalId;
    workspace.updatedAt = DateTime.now().toUtc();
    return ProjectWorkspace.db.updateRow(
      session,
      workspace,
      columns: (t) => [t.relatedLearningGoalId, t.updatedAt],
    );
  }

  Future<ProjectAnalysis> addProjectAnalysis(
    Session session, {
    required String authUserId,
    required int workspaceId,
    required ProjectAnalysisType analysisType,
    required String findings,
    required String assumptions,
    required String limitations,
    List<String>? evidenceReferences,
  }) async {
    final workspace = await _requireOwnedWorkspace(
      session,
      authUserId: authUserId,
      workspaceId: workspaceId,
    );
    final validatedRefs = _validateEvidenceReferences(
      evidenceReferences ?? const [],
    );

    final now = DateTime.now().toUtc();
    final created = await ProjectAnalysis.db.insertRow(
      session,
      ProjectAnalysis(
        workspaceId: workspace.id!,
        authUserId: authUserId,
        analysisType: analysisType,
        findings: SkillBridgeAuth.requireText(
          findings,
          field: 'findings',
          maxLength: _maxLongTextLength,
        ),
        assumptions: SkillBridgeAuth.requireText(
          assumptions,
          field: 'assumptions',
          maxLength: _maxLongTextLength,
        ),
        limitations: SkillBridgeAuth.requireText(
          limitations,
          field: 'limitations',
          maxLength: _maxLongTextLength,
        ),
        evidenceReferences: validatedRefs,
        createdAt: now,
        updatedAt: now,
      ),
    );
    session.log(
      'Added ProjectAnalysis #${created.id} (${created.analysisType.name})',
      level: LogLevel.info,
    );
    return created;
  }

  Future<List<ProjectAnalysis>> getProjectAnalyses(
    Session session, {
    required String authUserId,
    required int workspaceId,
    ProjectAnalysisType? analysisType,
  }) async {
    final workspace = await _requireOwnedWorkspace(
      session,
      authUserId: authUserId,
      workspaceId: workspaceId,
    );

    return ProjectAnalysis.db.find(
      session,
      where: (t) {
        Expression<dynamic> filter =
            t.workspaceId.equals(workspace.id!) &
            t.authUserId.equals(authUserId);
        if (analysisType != null) {
          filter = filter & t.analysisType.equals(analysisType);
        }
        return filter;
      },
      orderBy: (t) => t.createdAt.desc(),
    );
  }

  Future<ProjectPlan> createProjectPlan(
    Session session, {
    required String authUserId,
    required int workspaceId,
    required String title,
    required String architectureDescription,
    List<String>? suggestedTechnologyStack,
    required String mvpScope,
    List<String>? dependencies,
    List<String>? risks,
    List<String>? validationQuestions,
    ProjectPlanStatus? status,
  }) async {
    final workspace = await _requireOwnedWorkspace(
      session,
      authUserId: authUserId,
      workspaceId: workspaceId,
    );

    final now = DateTime.now().toUtc();
    return ProjectPlan.db.insertRow(
      session,
      ProjectPlan(
        workspaceId: workspace.id!,
        authUserId: authUserId,
        title: SkillBridgeAuth.requireText(
          title,
          field: 'title',
          maxLength: _maxTitleLength,
        ),
        architectureDescription: SkillBridgeAuth.requireText(
          architectureDescription,
          field: 'architectureDescription',
          maxLength: _maxLongTextLength,
        ),
        suggestedTechnologyStack: SkillBridgeAuth.sanitizeStringList(
          suggestedTechnologyStack ?? const [],
          field: 'suggestedTechnologyStack',
          maxItemLength: _maxListItemLength,
        ),
        mvpScope: SkillBridgeAuth.requireText(
          mvpScope,
          field: 'mvpScope',
          maxLength: _maxLongTextLength,
        ),
        dependencies: SkillBridgeAuth.sanitizeStringList(
          dependencies ?? const [],
          field: 'dependencies',
          maxItemLength: _maxListItemLength,
        ),
        risks: SkillBridgeAuth.sanitizeStringList(
          risks ?? const [],
          field: 'risks',
          maxItemLength: _maxListItemLength,
        ),
        validationQuestions: SkillBridgeAuth.sanitizeStringList(
          validationQuestions ?? const [],
          field: 'validationQuestions',
          maxItemLength: _maxListItemLength,
        ),
        status: status ?? ProjectPlanStatus.draft,
        createdAt: now,
        updatedAt: now,
      ),
    );
  }

  Future<ProjectPlan> updateProjectPlan(
    Session session, {
    required String authUserId,
    required int planId,
    String? title,
    String? architectureDescription,
    List<String>? suggestedTechnologyStack,
    String? mvpScope,
    List<String>? dependencies,
    List<String>? risks,
    List<String>? validationQuestions,
  }) async {
    final existing = await _requireOwnedPlan(
      session,
      authUserId: authUserId,
      planId: planId,
    );

    if (title != null) {
      existing.title = SkillBridgeAuth.requireText(
        title,
        field: 'title',
        maxLength: _maxTitleLength,
      );
    }
    if (architectureDescription != null) {
      existing.architectureDescription = SkillBridgeAuth.requireText(
        architectureDescription,
        field: 'architectureDescription',
        maxLength: _maxLongTextLength,
      );
    }
    if (suggestedTechnologyStack != null) {
      existing.suggestedTechnologyStack = SkillBridgeAuth.sanitizeStringList(
        suggestedTechnologyStack,
        field: 'suggestedTechnologyStack',
        maxItemLength: _maxListItemLength,
      );
    }
    if (mvpScope != null) {
      existing.mvpScope = SkillBridgeAuth.requireText(
        mvpScope,
        field: 'mvpScope',
        maxLength: _maxLongTextLength,
      );
    }
    if (dependencies != null) {
      existing.dependencies = SkillBridgeAuth.sanitizeStringList(
        dependencies,
        field: 'dependencies',
        maxItemLength: _maxListItemLength,
      );
    }
    if (risks != null) {
      existing.risks = SkillBridgeAuth.sanitizeStringList(
        risks,
        field: 'risks',
        maxItemLength: _maxListItemLength,
      );
    }
    if (validationQuestions != null) {
      existing.validationQuestions = SkillBridgeAuth.sanitizeStringList(
        validationQuestions,
        field: 'validationQuestions',
        maxItemLength: _maxListItemLength,
      );
    }
    existing.updatedAt = DateTime.now().toUtc();

    return ProjectPlan.db.updateRow(session, existing);
  }

  Future<ProjectPlan> updateProjectPlanStatus(
    Session session, {
    required String authUserId,
    required int planId,
    required ProjectPlanStatus status,
  }) async {
    final existing = await _requireOwnedPlan(
      session,
      authUserId: authUserId,
      planId: planId,
    );
    existing.status = status;
    existing.updatedAt = DateTime.now().toUtc();
    return ProjectPlan.db.updateRow(
      session,
      existing,
      columns: (t) => [t.status, t.updatedAt],
    );
  }

  /// Creates a **new draft** [LearningRoadmap] from an owned [ProjectPlan]
  /// inside a database transaction (atomic rollback on any failure).
  ///
  /// Never modifies or overwrites any existing active roadmap.
  Future<RoadmapDetail> createRoadmapDraftFromProjectPlan(
    Session session, {
    required String authUserId,
    required int projectPlanId,
    String? roadmapTitle,
  }) async {
    return session.db.transaction((transaction) async {
      final plan = await _requireOwnedPlan(
        session,
        authUserId: authUserId,
        planId: projectPlanId,
        transaction: transaction,
      );
      final workspace = await _requireOwnedWorkspace(
        session,
        authUserId: authUserId,
        workspaceId: plan.workspaceId,
        transaction: transaction,
      );

      // Re-verify linked goal ownership inside the transaction if present.
      if (workspace.relatedLearningGoalId != null) {
        await _requireOwnedGoal(
          session,
          authUserId: authUserId,
          goalId: workspace.relatedLearningGoalId!,
          transaction: transaction,
        );
      }

      final now = DateTime.now().toUtc();
      final title = roadmapTitle?.trim().isNotEmpty == true
          ? SkillBridgeAuth.requireText(
              roadmapTitle!,
              field: 'roadmapTitle',
              maxLength: _maxTitleLength,
            )
          : 'Draft Roadmap: ${plan.title}';

      final roadmap = await LearningRoadmap.db.insertRow(
        session,
        LearningRoadmap(
          authUserId: authUserId,
          title: title,
          description:
              'Draft roadmap derived from project plan "${plan.title}" in workspace "${workspace.title}". Review and explicitly activate when ready.',
          relatedLearningGoalId: workspace.relatedLearningGoalId,
          status: RoadmapStatus.draft,
          createdAt: now,
          updatedAt: now,
        ),
        transaction: transaction,
      );

      final stepSpecs = <({String title, String description, String objective, String rationale})>[
        (
          title: 'Review architecture and technical stack',
          description: plan.architectureDescription,
          objective:
              'Confirm architecture trade-offs and verify selected tools: ${plan.suggestedTechnologyStack.isEmpty ? 'to be decided' : plan.suggestedTechnologyStack.join(', ')}.',
          rationale:
              'Derived directly from the project plan architecture description before writing MVP code.',
        ),
        (
          title: 'Build MVP scope',
          description: plan.mvpScope,
          objective:
              'Implement the minimal functional scope without unvalidated additions.',
          rationale:
              'Derived from the explicit mvpScope recorded on "${plan.title}".',
        ),
        (
          title: 'Check dependencies and documented risks',
          description: plan.dependencies.isEmpty && plan.risks.isEmpty
              ? 'Document any newly discovered dependencies, assumptions, or technical risks.'
              : 'Dependencies: ${plan.dependencies.isEmpty ? 'none recorded' : plan.dependencies.join('; ')}. Risks: ${plan.risks.isEmpty ? 'none recorded' : plan.risks.join('; ')}.',
          objective:
              'Surface blockers early and keep risks visible during execution.',
          rationale:
              'Distinguishes known plan dependencies and risks from unverified assumptions.',
        ),
        (
          title: 'Run user validation questions',
          description: plan.validationQuestions.isEmpty
              ? 'Define concrete validation questions to test "${workspace.proposedApproach}" with target users (${workspace.targetUsers}).'
              : 'Answer: ${plan.validationQuestions.join('; ')}.',
          objective:
              'Gather real feedback before deciding whether to expand or pivot.',
          rationale:
              'Derived from the recorded validation questions on "${plan.title}".',
        ),
      ];

      final steps = <LearningRoadmapStep>[];
      final history = <RoadmapStepHistory>[];
      for (int i = 0; i < stepSpecs.length; i++) {
        final spec = stepSpecs[i];
        final step = await LearningRoadmapStep.db.insertRow(
          session,
          LearningRoadmapStep(
            roadmapId: roadmap.id!,
            authUserId: authUserId,
            title: spec.title,
            description: spec.description,
            learningObjective: spec.objective,
            rationale: spec.rationale,
            stepOrder: i,
            status: RoadmapStepStatus.pending,
            createdAt: now,
            updatedAt: now,
          ),
          transaction: transaction,
        );
        steps.add(step);
        history.add(
          await RoadmapStepHistory.db.insertRow(
            session,
            RoadmapStepHistory(
              roadmapId: roadmap.id!,
              stepId: step.id!,
              authUserId: authUserId,
              previousStatus: null,
              newStatus: RoadmapStepStatus.pending,
              note: 'Draft step created from ProjectPlan #${plan.id}.',
              changedAt: now,
            ),
            transaction: transaction,
          ),
        );
      }

      session.log(
        'Created draft LearningRoadmap #${roadmap.id} from ProjectPlan #${plan.id}',
        level: LogLevel.info,
      );
      return RoadmapDetail(
        roadmap: roadmap,
        steps: steps,
        history: history,
      );
    });
  }

  List<String> _validateEvidenceReferences(List<String> references) {
    final seen = <String>{};
    final result = <String>[];
    for (final raw in references) {
      final cleaned = raw.trim();
      if (cleaned.isEmpty) {
        throw SkillBridgeException(
          code: 'validation_error',
          message: 'Evidence references cannot contain empty entries.',
          field: 'evidenceReferences',
          retryable: false,
        );
      }
      if (cleaned.length > _maxEvidenceRefLength) {
        throw SkillBridgeException(
          code: 'validation_error',
          message:
              'Each evidence reference must be $_maxEvidenceRefLength characters or fewer.',
          field: 'evidenceReferences',
          retryable: false,
        );
      }
      // If the reference looks like a URL scheme, enforce valid http/https URL.
      if (cleaned.contains('://')) {
        TechnologyUrlUtils.validateAndNormalize(
          cleaned,
          field: 'evidenceReferences',
        );
      }
      if (seen.add(cleaned.toLowerCase())) {
        result.add(cleaned);
      }
    }
    return result;
  }

  Future<Idea> _requireExistingIdea(Session session, int ideaId) async {
    if (ideaId <= 0) {
      throw SkillBridgeException(
        code: 'invalid_idea_id',
        message: 'Idea ID must be a positive integer.',
        field: 'relatedIdeaId',
        retryable: false,
      );
    }
    final idea = await Idea.db.findById(session, ideaId);
    if (idea == null) {
      throw SkillBridgeException(
        code: 'idea_not_found',
        message: 'No idea found for ID $ideaId.',
        field: 'relatedIdeaId',
        retryable: false,
      );
    }
    return idea;
  }

  Future<LearningGoal> _requireOwnedGoal(
    Session session, {
    required String authUserId,
    required int goalId,
    Transaction? transaction,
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
      transaction: transaction,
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

  Future<ProjectWorkspace> _requireOwnedWorkspace(
    Session session, {
    required String authUserId,
    required int workspaceId,
    Transaction? transaction,
  }) async {
    if (workspaceId <= 0) {
      throw SkillBridgeException(
        code: 'invalid_workspace_id',
        message: 'Workspace ID must be a positive integer.',
        field: 'workspaceId',
        retryable: false,
      );
    }
    final workspace = await ProjectWorkspace.db.findFirstRow(
      session,
      where: (t) => t.id.equals(workspaceId) & t.authUserId.equals(authUserId),
      transaction: transaction,
    );
    if (workspace == null) {
      throw SkillBridgeException(
        code: 'workspace_not_found',
        message: 'No project workspace found for ID $workspaceId.',
        field: 'workspaceId',
        retryable: false,
      );
    }
    return workspace;
  }

  Future<ProjectPlan> _requireOwnedPlan(
    Session session, {
    required String authUserId,
    required int planId,
    Transaction? transaction,
  }) async {
    if (planId <= 0) {
      throw SkillBridgeException(
        code: 'invalid_plan_id',
        message: 'Project plan ID must be a positive integer.',
        field: 'projectPlanId',
        retryable: false,
      );
    }
    final plan = await ProjectPlan.db.findFirstRow(
      session,
      where: (t) => t.id.equals(planId) & t.authUserId.equals(authUserId),
      transaction: transaction,
    );
    if (plan == null) {
      throw SkillBridgeException(
        code: 'project_plan_not_found',
        message: 'No project plan found for ID $planId.',
        field: 'projectPlanId',
        retryable: false,
      );
    }
    return plan;
  }
}
