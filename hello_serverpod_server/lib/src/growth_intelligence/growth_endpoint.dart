import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import '../shared/skillbridge_auth.dart';
import 'growth_service.dart';

/// Authenticated endpoint for Growth Intelligence: milestones, audited evidence,
/// server-derived skill history, and qualitative growth summaries.
///
/// Intentionally exposes NO update/delete methods for [GrowthEvidenceAudit] or
/// [SkillHistoryEntry], and never accepts client-submitted historical skill values.
class GrowthEndpoint extends Endpoint {
  static const GrowthService _service = GrowthService();

  @override
  bool get requireLogin => true;

  Future<GrowthMilestone> createMilestone(
    Session session, {
    required String title,
    required String description,
    DateTime? targetDate,
    GrowthMilestoneStatus? status,
    int? relatedLearningGoalId,
    int? relatedRoadmapStepId,
    int? relatedProjectWorkspaceId,
    String? reflectionNote,
  }) {
    final authUserId = SkillBridgeAuth.requireAuthUserId(session);
    return _service.createMilestone(
      session,
      authUserId: authUserId,
      title: title,
      description: description,
      targetDate: targetDate,
      status: status,
      relatedLearningGoalId: relatedLearningGoalId,
      relatedRoadmapStepId: relatedRoadmapStepId,
      relatedProjectWorkspaceId: relatedProjectWorkspaceId,
      reflectionNote: reflectionNote,
    );
  }

  Future<List<GrowthMilestone>> getMilestones(
    Session session, {
    GrowthMilestoneStatus? status,
    int? relatedLearningGoalId,
    int? relatedProjectWorkspaceId,
  }) {
    final authUserId = SkillBridgeAuth.requireAuthUserId(session);
    return _service.getMilestones(
      session,
      authUserId: authUserId,
      status: status,
      relatedLearningGoalId: relatedLearningGoalId,
      relatedProjectWorkspaceId: relatedProjectWorkspaceId,
    );
  }

  Future<GrowthMilestone> updateMilestone(
    Session session, {
    required int milestoneId,
    String? title,
    String? description,
    DateTime? targetDate,
    bool? clearTargetDate,
    GrowthMilestoneStatus? status,
    String? reflectionNote,
  }) {
    final authUserId = SkillBridgeAuth.requireAuthUserId(session);
    return _service.updateMilestone(
      session,
      authUserId: authUserId,
      milestoneId: milestoneId,
      title: title,
      description: description,
      targetDate: targetDate,
      clearTargetDate: clearTargetDate,
      status: status,
      reflectionNote: reflectionNote,
    );
  }

  Future<GrowthMilestone> updateMilestoneStatus(
    Session session,
    int milestoneId,
    GrowthMilestoneStatus status,
  ) {
    final authUserId = SkillBridgeAuth.requireAuthUserId(session);
    return _service.updateMilestoneStatus(
      session,
      authUserId: authUserId,
      milestoneId: milestoneId,
      status: status,
    );
  }

  Future<GrowthEvidence> submitEvidence(
    Session session, {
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
  }) {
    final authUserId = SkillBridgeAuth.requireAuthUserId(session);
    return _service.submitEvidence(
      session,
      authUserId: authUserId,
      title: title,
      description: description,
      evidenceType: evidenceType,
      evidenceReference: evidenceReference,
      verificationStatus: verificationStatus,
      userFeedbackNote: userFeedbackNote,
      relatedSkillId: relatedSkillId,
      relatedLearningGoalId: relatedLearningGoalId,
      relatedRoadmapStepId: relatedRoadmapStepId,
      relatedProjectWorkspaceId: relatedProjectWorkspaceId,
      relatedMilestoneId: relatedMilestoneId,
    );
  }

  Future<List<GrowthEvidence>> getEvidenceList(
    Session session, {
    SkillEvidenceType? evidenceType,
    SkillVerificationStatus? verificationStatus,
    int? relatedSkillId,
    int? relatedLearningGoalId,
    int? relatedRoadmapStepId,
    int? relatedProjectWorkspaceId,
    int? relatedMilestoneId,
  }) {
    final authUserId = SkillBridgeAuth.requireAuthUserId(session);
    return _service.getEvidenceList(
      session,
      authUserId: authUserId,
      evidenceType: evidenceType,
      verificationStatus: verificationStatus,
      relatedSkillId: relatedSkillId,
      relatedLearningGoalId: relatedLearningGoalId,
      relatedRoadmapStepId: relatedRoadmapStepId,
      relatedProjectWorkspaceId: relatedProjectWorkspaceId,
      relatedMilestoneId: relatedMilestoneId,
    );
  }

  Future<GrowthEvidence> updateEvidence(
    Session session, {
    required int evidenceId,
    String? title,
    String? description,
    SkillEvidenceType? evidenceType,
    String? evidenceReference,
    bool? clearEvidenceReference,
    SkillVerificationStatus? verificationStatus,
    String? userFeedbackNote,
    String? auditNote,
  }) {
    final authUserId = SkillBridgeAuth.requireAuthUserId(session);
    return _service.updateEvidence(
      session,
      authUserId: authUserId,
      evidenceId: evidenceId,
      title: title,
      description: description,
      evidenceType: evidenceType,
      evidenceReference: evidenceReference,
      clearEvidenceReference: clearEvidenceReference,
      verificationStatus: verificationStatus,
      userFeedbackNote: userFeedbackNote,
      auditNote: auditNote,
    );
  }

  Future<List<GrowthEvidenceAudit>> getEvidenceAuditTrail(
    Session session,
    int evidenceId,
  ) {
    final authUserId = SkillBridgeAuth.requireAuthUserId(session);
    return _service.getEvidenceAuditTrail(
      session,
      authUserId: authUserId,
      evidenceId: evidenceId,
    );
  }

  /// Derives a new append-only history snapshot strictly from the owned
  /// [UserSkill] in the database. Clients cannot supply proficiency or status.
  Future<SkillHistoryEntry> recordSkillHistorySnapshot(
    Session session,
    int skillId, {
    String? changeNote,
  }) {
    final authUserId = SkillBridgeAuth.requireAuthUserId(session);
    return _service.recordSkillHistorySnapshot(
      session,
      authUserId: authUserId,
      skillId: skillId,
      changeNote: changeNote,
    );
  }

  Future<List<SkillHistoryEntry>> getSkillHistory(
    Session session, {
    int? skillId,
  }) {
    final authUserId = SkillBridgeAuth.requireAuthUserId(session);
    return _service.getSkillHistory(
      session,
      authUserId: authUserId,
      skillId: skillId,
    );
  }

  Future<GrowthSummary> getGrowthSummary(Session session) {
    final authUserId = SkillBridgeAuth.requireAuthUserId(session);
    return _service.getGrowthSummary(session, authUserId: authUserId);
  }
}
