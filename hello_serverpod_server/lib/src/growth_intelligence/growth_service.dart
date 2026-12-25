import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import '../shared/skillbridge_auth.dart';
import '../technology_intelligence/technology_url_utils.dart';
import 'growth_analysis_provider.dart';
import 'rule_based_growth_analysis_provider.dart';

/// Core domain service for Growth Intelligence.
///
/// Enforces:
/// - Exclusive session-derived `authUserId`
/// - Ownership validation on all linked goals, skills, roadmap steps,
///   project workspaces, and milestones
/// - Server-derived append-only [SkillHistoryEntry] snapshots preserved across
///   skill deletion (`onDelete=SetNull`)
/// - Transactional append-only [GrowthEvidenceAudit] entries with no client
///   edit/delete methods
/// - Verification downgrade only when relevant evidence fields actually change
class GrowthService {
  final GrowthAnalysisProvider analyzer;

  const GrowthService({
    this.analyzer = const RuleBasedGrowthAnalysisProvider(),
  });

  static const int _maxTitleLength = 180;
  static const int _maxTextLength = 3000;
  static const int _maxReferenceLength = 2048;

  Future<GrowthMilestone> createMilestone(
    Session session, {
    required String authUserId,
    required String title,
    required String description,
    DateTime? targetDate,
    GrowthMilestoneStatus? status,
    int? relatedLearningGoalId,
    int? relatedRoadmapStepId,
    int? relatedProjectWorkspaceId,
    String? reflectionNote,
  }) async {
    await _validateLinks(
      session,
      authUserId: authUserId,
      goalId: relatedLearningGoalId,
      stepId: relatedRoadmapStepId,
      workspaceId: relatedProjectWorkspaceId,
    );

    final effectiveStatus = status ?? GrowthMilestoneStatus.planned;
    final now = DateTime.now().toUtc();
    return GrowthMilestone.db.insertRow(
      session,
      GrowthMilestone(
        authUserId: authUserId,
        title: SkillBridgeAuth.requireText(
          title,
          field: 'title',
          maxLength: _maxTitleLength,
        ),
        description: SkillBridgeAuth.requireText(
          description,
          field: 'description',
          maxLength: _maxTextLength,
        ),
        targetDate: targetDate?.toUtc(),
        achievedAt: effectiveStatus == GrowthMilestoneStatus.achieved
            ? now
            : null,
        status: effectiveStatus,
        relatedLearningGoalId: relatedLearningGoalId,
        relatedRoadmapStepId: relatedRoadmapStepId,
        relatedProjectWorkspaceId: relatedProjectWorkspaceId,
        reflectionNote: _cleanOptional(
          reflectionNote,
          field: 'reflectionNote',
          maxLength: _maxTextLength,
        ),
        createdAt: now,
        updatedAt: now,
      ),
    );
  }

  Future<List<GrowthMilestone>> getMilestones(
    Session session, {
    required String authUserId,
    GrowthMilestoneStatus? status,
    int? relatedLearningGoalId,
    int? relatedProjectWorkspaceId,
  }) async {
    await _validateLinks(
      session,
      authUserId: authUserId,
      goalId: relatedLearningGoalId,
      workspaceId: relatedProjectWorkspaceId,
    );

    return GrowthMilestone.db.find(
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
        if (relatedProjectWorkspaceId != null) {
          filter =
              filter &
              t.relatedProjectWorkspaceId.equals(relatedProjectWorkspaceId);
        }
        return filter;
      },
      orderBy: (t) => t.updatedAt.desc(),
    );
  }

  Future<GrowthMilestone> updateMilestone(
    Session session, {
    required String authUserId,
    required int milestoneId,
    String? title,
    String? description,
    DateTime? targetDate,
    bool? clearTargetDate,
    GrowthMilestoneStatus? status,
    String? reflectionNote,
  }) async {
    final existing = await _requireOwnedMilestone(
      session,
      authUserId: authUserId,
      milestoneId: milestoneId,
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
        maxLength: _maxTextLength,
      );
    }
    if (clearTargetDate == true) {
      existing.targetDate = null;
    } else if (targetDate != null) {
      existing.targetDate = targetDate.toUtc();
    }
    if (reflectionNote != null) {
      existing.reflectionNote = _cleanOptional(
        reflectionNote,
        field: 'reflectionNote',
        maxLength: _maxTextLength,
      );
    }

    final now = DateTime.now().toUtc();
    if (status != null) {
      existing.status = status;
      existing.achievedAt = status == GrowthMilestoneStatus.achieved
          ? (existing.achievedAt ?? now)
          : null;
    }
    existing.updatedAt = now;
    return GrowthMilestone.db.updateRow(session, existing);
  }

  Future<GrowthMilestone> updateMilestoneStatus(
    Session session, {
    required String authUserId,
    required int milestoneId,
    required GrowthMilestoneStatus status,
  }) {
    return updateMilestone(
      session,
      authUserId: authUserId,
      milestoneId: milestoneId,
      status: status,
    );
  }

  Future<GrowthEvidence> submitEvidence(
    Session session, {
    required String authUserId,
    required String title,
    required String description,
    required SkillEvidenceType evidenceType,
    String? evidenceReference,
    SkillVerificationStatus? verificationStatus,
    String? userFeedbackNote,
    int? relatedSkillId,
    int? relatedLearningGoalId,
    int? relatedRoadmapStepId,
    int? relatedProjectWorkspaceId,
    int? relatedMilestoneId,
  }) async {
    final status = verificationStatus ?? SkillVerificationStatus.selfReported;
    _rejectClientSelfVerification(status);

    final cleanedRef = _validateOptionalReference(evidenceReference);

    return session.db.transaction((transaction) async {
      await _validateLinks(
        session,
        authUserId: authUserId,
        skillId: relatedSkillId,
        goalId: relatedLearningGoalId,
        stepId: relatedRoadmapStepId,
        workspaceId: relatedProjectWorkspaceId,
        milestoneId: relatedMilestoneId,
        transaction: transaction,
      );

      final now = DateTime.now().toUtc();
      final created = await GrowthEvidence.db.insertRow(
        session,
        GrowthEvidence(
          authUserId: authUserId,
          title: SkillBridgeAuth.requireText(
            title,
            field: 'title',
            maxLength: _maxTitleLength,
          ),
          description: SkillBridgeAuth.requireText(
            description,
            field: 'description',
            maxLength: _maxTextLength,
          ),
          evidenceType: evidenceType,
          evidenceReference: cleanedRef,
          verificationStatus: status,
          userFeedbackNote: _cleanOptional(
            userFeedbackNote,
            field: 'userFeedbackNote',
            maxLength: _maxTextLength,
          ),
          relatedSkillId: relatedSkillId,
          relatedLearningGoalId: relatedLearningGoalId,
          relatedRoadmapStepId: relatedRoadmapStepId,
          relatedProjectWorkspaceId: relatedProjectWorkspaceId,
          relatedMilestoneId: relatedMilestoneId,
          submittedAt: now,
          updatedAt: now,
        ),
        transaction: transaction,
      );

      await GrowthEvidenceAudit.db.insertRow(
        session,
        GrowthEvidenceAudit(
          authUserId: authUserId,
          evidenceId: created.id!,
          eventType: GrowthEvidenceEventType.submitted,
          previousStatus: null,
          newStatus: created.verificationStatus,
          note: 'Initial user-submitted evidence recorded.',
          referenceSnapshot: created.evidenceReference,
          recordedAt: now,
        ),
        transaction: transaction,
      );

      return created;
    });
  }

  Future<List<GrowthEvidence>> getEvidenceList(
    Session session, {
    required String authUserId,
    SkillEvidenceType? evidenceType,
    SkillVerificationStatus? verificationStatus,
    int? relatedSkillId,
    int? relatedLearningGoalId,
    int? relatedRoadmapStepId,
    int? relatedProjectWorkspaceId,
    int? relatedMilestoneId,
  }) async {
    await _validateLinks(
      session,
      authUserId: authUserId,
      skillId: relatedSkillId,
      goalId: relatedLearningGoalId,
      stepId: relatedRoadmapStepId,
      workspaceId: relatedProjectWorkspaceId,
      milestoneId: relatedMilestoneId,
    );

    return GrowthEvidence.db.find(
      session,
      where: (t) {
        Expression<dynamic> filter = t.authUserId.equals(authUserId);
        if (evidenceType != null) {
          filter = filter & t.evidenceType.equals(evidenceType);
        }
        if (verificationStatus != null) {
          filter = filter & t.verificationStatus.equals(verificationStatus);
        }
        if (relatedSkillId != null) {
          filter = filter & t.relatedSkillId.equals(relatedSkillId);
        }
        if (relatedLearningGoalId != null) {
          filter =
              filter & t.relatedLearningGoalId.equals(relatedLearningGoalId);
        }
        if (relatedRoadmapStepId != null) {
          filter = filter & t.relatedRoadmapStepId.equals(relatedRoadmapStepId);
        }
        if (relatedProjectWorkspaceId != null) {
          filter =
              filter &
              t.relatedProjectWorkspaceId.equals(relatedProjectWorkspaceId);
        }
        if (relatedMilestoneId != null) {
          filter = filter & t.relatedMilestoneId.equals(relatedMilestoneId);
        }
        return filter;
      },
      orderBy: (t) => t.updatedAt.desc(),
    );
  }

  Future<GrowthEvidence> updateEvidence(
    Session session, {
    required String authUserId,
    required int evidenceId,
    String? title,
    String? description,
    SkillEvidenceType? evidenceType,
    String? evidenceReference,
    bool? clearEvidenceReference,
    SkillVerificationStatus? verificationStatus,
    String? userFeedbackNote,
    String? auditNote,
  }) async {
    if (verificationStatus != null) {
      _rejectClientSelfVerification(verificationStatus);
    }

    return session.db.transaction((transaction) async {
      final existing = await _requireOwnedEvidence(
        session,
        authUserId: authUserId,
        evidenceId: evidenceId,
        transaction: transaction,
      );
      final previousStatus = existing.verificationStatus;
      var evidenceFieldsChanged = false;
      var feedbackUpdated = false;

      if (title != null) {
        existing.title = SkillBridgeAuth.requireText(
          title,
          field: 'title',
          maxLength: _maxTitleLength,
        );
      }
      if (description != null) {
        final cleanedDesc = SkillBridgeAuth.requireText(
          description,
          field: 'description',
          maxLength: _maxTextLength,
        );
        if (cleanedDesc != existing.description) {
          evidenceFieldsChanged = true;
        }
        existing.description = cleanedDesc;
      }
      if (evidenceType != null && evidenceType != existing.evidenceType) {
        existing.evidenceType = evidenceType;
        evidenceFieldsChanged = true;
      }
      if (clearEvidenceReference == true) {
        if (existing.evidenceReference != null) {
          evidenceFieldsChanged = true;
        }
        existing.evidenceReference = null;
      } else if (evidenceReference != null) {
        final cleanedRef = _validateOptionalReference(evidenceReference);
        if (cleanedRef != existing.evidenceReference) {
          evidenceFieldsChanged = true;
        }
        existing.evidenceReference = cleanedRef;
      }
      if (userFeedbackNote != null) {
        final cleanedFeedback = _cleanOptional(
          userFeedbackNote,
          field: 'userFeedbackNote',
          maxLength: _maxTextLength,
        );
        if (cleanedFeedback != existing.userFeedbackNote) {
          feedbackUpdated = true;
        }
        existing.userFeedbackNote = cleanedFeedback;
      }

      if (verificationStatus != null) {
        existing.verificationStatus = verificationStatus;
      } else if (evidenceFieldsChanged &&
          previousStatus == SkillVerificationStatus.independentlyEvidenced) {
        // Downgrade ONLY when relevant evidence/source fields actually change.
        existing.verificationStatus = SkillVerificationStatus.selfReported;
      }

      final now = DateTime.now().toUtc();
      existing.updatedAt = now;
      final updated = await GrowthEvidence.db.updateRow(
        session,
        existing,
        transaction: transaction,
      );

      final eventType = evidenceFieldsChanged
          ? GrowthEvidenceEventType.referenceUpdated
          : (updated.verificationStatus != previousStatus
                ? GrowthEvidenceEventType.statusChanged
                : (feedbackUpdated
                      ? GrowthEvidenceEventType.reviewAttached
                      : GrowthEvidenceEventType.statusChanged));

      await GrowthEvidenceAudit.db.insertRow(
        session,
        GrowthEvidenceAudit(
          authUserId: authUserId,
          evidenceId: updated.id!,
          eventType: eventType,
          previousStatus: previousStatus,
          newStatus: updated.verificationStatus,
          note:
              _cleanOptional(
                auditNote,
                field: 'auditNote',
                maxLength: _maxTextLength,
              ) ??
              (evidenceFieldsChanged
                  ? 'Evidence details updated.'
                  : (feedbackUpdated
                        ? 'User feedback note updated.'
                        : 'Evidence record updated.')),
          referenceSnapshot: updated.evidenceReference,
          recordedAt: now,
        ),
        transaction: transaction,
      );

      return updated;
    });
  }

  Future<List<GrowthEvidenceAudit>> getEvidenceAuditTrail(
    Session session, {
    required String authUserId,
    required int evidenceId,
  }) async {
    final evidence = await _requireOwnedEvidence(
      session,
      authUserId: authUserId,
      evidenceId: evidenceId,
    );
    return GrowthEvidenceAudit.db.find(
      session,
      where: (t) =>
          t.evidenceId.equals(evidence.id!) & t.authUserId.equals(authUserId),
      orderBy: (t) => t.recordedAt.desc(),
    );
  }

  /// Derives an append-only [SkillHistoryEntry] strictly from the actual owned
  /// [UserSkill] row and its latest recorded history snapshot.
  ///
  /// Clients can NEVER submit historical proficiency or verification values.
  Future<SkillHistoryEntry> recordSkillHistorySnapshot(
    Session session, {
    required String authUserId,
    required int skillId,
    String? changeNote,
  }) async {
    return session.db.transaction((transaction) async {
      final skill = await _requireOwnedSkill(
        session,
        authUserId: authUserId,
        skillId: skillId,
        transaction: transaction,
      );

      final latest = await SkillHistoryEntry.db.findFirstRow(
        session,
        where: (t) =>
            t.skillId.equals(skill.id!) & t.authUserId.equals(authUserId),
        orderBy: (t) => t.recordedAt.desc(),
        transaction: transaction,
      );

      return SkillHistoryEntry.db.insertRow(
        session,
        SkillHistoryEntry(
          authUserId: authUserId,
          skillId: skill.id,
          skillNameSnapshot: skill.skillName,
          previousProficiencyDescription: latest?.newProficiencyDescription,
          newProficiencyDescription: skill.proficiencyDescription,
          previousVerificationStatus: latest?.newVerificationStatus,
          newVerificationStatus: skill.verificationStatus,
          changeNote: _cleanOptional(
            changeNote,
            field: 'changeNote',
            maxLength: _maxTextLength,
          ),
          recordedAt: DateTime.now().toUtc(),
        ),
        transaction: transaction,
      );
    });
  }

  Future<List<SkillHistoryEntry>> getSkillHistory(
    Session session, {
    required String authUserId,
    int? skillId,
  }) async {
    if (skillId != null && skillId <= 0) {
      throw SkillBridgeException(
        code: 'invalid_skill_id',
        message: 'Skill ID must be a positive integer.',
        field: 'skillId',
        retryable: false,
      );
    }

    return SkillHistoryEntry.db.find(
      session,
      where: (t) {
        Expression<dynamic> filter = t.authUserId.equals(authUserId);
        if (skillId != null) {
          filter = filter & t.skillId.equals(skillId);
        }
        return filter;
      },
      orderBy: (t) => t.recordedAt.desc(),
    );
  }

  Future<GrowthSummary> getGrowthSummary(
    Session session, {
    required String authUserId,
  }) async {
    final profile = await LearnerProfile.db.findFirstRow(
      session,
      where: (t) => t.authUserId.equals(authUserId),
    );
    final skills = await UserSkill.db.find(
      session,
      where: (t) => t.authUserId.equals(authUserId),
      orderBy: (t) => t.updatedAt.desc(),
    );
    final goals = await LearningGoal.db.find(
      session,
      where: (t) => t.authUserId.equals(authUserId),
      orderBy: (t) => t.createdAt.desc(),
    );
    final milestones = await GrowthMilestone.db.find(
      session,
      where: (t) => t.authUserId.equals(authUserId),
      orderBy: (t) => t.updatedAt.desc(),
    );
    final evidence = await GrowthEvidence.db.find(
      session,
      where: (t) => t.authUserId.equals(authUserId),
      orderBy: (t) => t.updatedAt.desc(),
    );
    final history = await SkillHistoryEntry.db.find(
      session,
      where: (t) => t.authUserId.equals(authUserId),
      orderBy: (t) => t.recordedAt.desc(),
    );

    final analysis = await analyzer.analyze(
      GrowthAnalysisContext(
        authUserId: authUserId,
        profile: profile,
        skills: skills,
        goals: goals,
        milestones: milestones,
        evidence: evidence,
        skillHistory: history,
      ),
    );

    return GrowthSummary(
      milestones: milestones,
      evidence: evidence,
      skillHistory: history,
      gapObservations: analysis.gapObservations,
      suggestedImprovements: analysis.suggestedImprovements,
      missingInformationNotes: analysis.missingInformationNotes,
    );
  }

  Future<void> _validateLinks(
    Session session, {
    required String authUserId,
    int? skillId,
    int? goalId,
    int? stepId,
    int? workspaceId,
    int? milestoneId,
    Transaction? transaction,
  }) async {
    if (skillId != null) {
      await _requireOwnedSkill(
        session,
        authUserId: authUserId,
        skillId: skillId,
        transaction: transaction,
      );
    }
    if (goalId != null) {
      if (goalId <= 0) {
        throw SkillBridgeException(
          code: 'invalid_goal_id',
          message: 'Goal ID must be a positive integer.',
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
    }
    if (stepId != null) {
      if (stepId <= 0) {
        throw SkillBridgeException(
          code: 'invalid_step_id',
          message: 'Roadmap step ID must be a positive integer.',
          field: 'relatedRoadmapStepId',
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
          field: 'relatedRoadmapStepId',
          retryable: false,
        );
      }
    }
    if (workspaceId != null) {
      if (workspaceId <= 0) {
        throw SkillBridgeException(
          code: 'invalid_workspace_id',
          message: 'Project workspace ID must be a positive integer.',
          field: 'relatedProjectWorkspaceId',
          retryable: false,
        );
      }
      final ws = await ProjectWorkspace.db.findFirstRow(
        session,
        where: (t) =>
            t.id.equals(workspaceId) & t.authUserId.equals(authUserId),
        transaction: transaction,
      );
      if (ws == null) {
        throw SkillBridgeException(
          code: 'workspace_not_found',
          message: 'No project workspace found for ID $workspaceId.',
          field: 'relatedProjectWorkspaceId',
          retryable: false,
        );
      }
    }
    if (milestoneId != null) {
      await _requireOwnedMilestone(
        session,
        authUserId: authUserId,
        milestoneId: milestoneId,
        transaction: transaction,
      );
    }
  }

  Future<UserSkill> _requireOwnedSkill(
    Session session, {
    required String authUserId,
    required int skillId,
    Transaction? transaction,
  }) async {
    if (skillId <= 0) {
      throw SkillBridgeException(
        code: 'invalid_skill_id',
        message: 'Skill ID must be a positive integer.',
        field: 'skillId',
        retryable: false,
      );
    }
    final skill = await UserSkill.db.findFirstRow(
      session,
      where: (t) => t.id.equals(skillId) & t.authUserId.equals(authUserId),
      transaction: transaction,
    );
    if (skill == null) {
      throw SkillBridgeException(
        code: 'skill_not_found',
        message: 'No skill found for ID $skillId.',
        field: 'skillId',
        retryable: false,
      );
    }
    return skill;
  }

  Future<GrowthMilestone> _requireOwnedMilestone(
    Session session, {
    required String authUserId,
    required int milestoneId,
    Transaction? transaction,
  }) async {
    if (milestoneId <= 0) {
      throw SkillBridgeException(
        code: 'invalid_milestone_id',
        message: 'Milestone ID must be a positive integer.',
        field: 'milestoneId',
        retryable: false,
      );
    }
    final milestone = await GrowthMilestone.db.findFirstRow(
      session,
      where: (t) => t.id.equals(milestoneId) & t.authUserId.equals(authUserId),
      transaction: transaction,
    );
    if (milestone == null) {
      throw SkillBridgeException(
        code: 'milestone_not_found',
        message: 'No growth milestone found for ID $milestoneId.',
        field: 'milestoneId',
        retryable: false,
      );
    }
    return milestone;
  }

  Future<GrowthEvidence> _requireOwnedEvidence(
    Session session, {
    required String authUserId,
    required int evidenceId,
    Transaction? transaction,
  }) async {
    if (evidenceId <= 0) {
      throw SkillBridgeException(
        code: 'invalid_evidence_id',
        message: 'Evidence ID must be a positive integer.',
        field: 'evidenceId',
        retryable: false,
      );
    }
    final evidence = await GrowthEvidence.db.findFirstRow(
      session,
      where: (t) => t.id.equals(evidenceId) & t.authUserId.equals(authUserId),
      transaction: transaction,
    );
    if (evidence == null) {
      throw SkillBridgeException(
        code: 'evidence_not_found',
        message: 'No growth evidence found for ID $evidenceId.',
        field: 'evidenceId',
        retryable: false,
      );
    }
    return evidence;
  }

  String? _validateOptionalReference(String? raw) {
    final cleaned = _cleanOptional(
      raw,
      field: 'evidenceReference',
      maxLength: _maxReferenceLength,
    );
    if (cleaned == null) return null;
    if (cleaned.contains('://')) {
      return TechnologyUrlUtils.validateAndNormalize(
        cleaned,
        field: 'evidenceReference',
      ).sourceUrl;
    }
    return cleaned;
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

  void _rejectClientSelfVerification(SkillVerificationStatus status) {
    if (status == SkillVerificationStatus.independentlyEvidenced) {
      throw SkillBridgeException(
        code: 'forbidden_verification_status',
        message:
            'The independentlyEvidenced status can only be assigned by a trusted server-side verification workflow.',
        field: 'verificationStatus',
        retryable: false,
      );
    }
  }
}
