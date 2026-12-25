import 'package:hello_serverpod_client/hello_serverpod_client.dart';

import '../core/api_error.dart';

/// Thin repository wrapping authenticated `client.growth` operations.
///
/// Mirrors server integrity rules: never submits
/// [SkillVerificationStatus.independentlyEvidenced], and exposes no edit/delete
/// methods for immutable evidence audits or skill history entries.
class GrowthRepository {
  final Client _client;

  GrowthRepository({required this._client});

  Future<GrowthSummary> getGrowthSummary() async {
    try {
      return await _client.growth.getGrowthSummary();
    } catch (e) {
      throw ApiError.from(e);
    }
  }

  Future<List<GrowthMilestone>> getMilestones({
    GrowthMilestoneStatus? status,
    int? relatedLearningGoalId,
    int? relatedProjectWorkspaceId,
  }) async {
    try {
      return await _client.growth.getMilestones(
        status: status,
        relatedLearningGoalId: relatedLearningGoalId,
        relatedProjectWorkspaceId: relatedProjectWorkspaceId,
      );
    } catch (e) {
      throw ApiError.from(e);
    }
  }

  Future<GrowthMilestone> createMilestone({
    required String title,
    required String description,
    DateTime? targetDate,
    GrowthMilestoneStatus? status,
    int? relatedLearningGoalId,
    int? relatedRoadmapStepId,
    int? relatedProjectWorkspaceId,
    String? reflectionNote,
  }) async {
    try {
      return await _client.growth.createMilestone(
        title: title.trim(),
        description: description.trim(),
        targetDate: targetDate,
        status: status,
        relatedLearningGoalId: relatedLearningGoalId,
        relatedRoadmapStepId: relatedRoadmapStepId,
        relatedProjectWorkspaceId: relatedProjectWorkspaceId,
        reflectionNote: _emptyToNull(reflectionNote),
      );
    } catch (e) {
      throw ApiError.from(e);
    }
  }

  Future<GrowthMilestone> updateMilestone({
    required int milestoneId,
    String? title,
    String? description,
    DateTime? targetDate,
    bool? clearTargetDate,
    GrowthMilestoneStatus? status,
    String? reflectionNote,
  }) async {
    try {
      return await _client.growth.updateMilestone(
        milestoneId: milestoneId,
        title: title?.trim(),
        description: description?.trim(),
        targetDate: targetDate,
        clearTargetDate: clearTargetDate,
        status: status,
        reflectionNote: _emptyToNull(reflectionNote),
      );
    } catch (e) {
      throw ApiError.from(e);
    }
  }

  Future<GrowthMilestone> updateMilestoneStatus(
    int milestoneId,
    GrowthMilestoneStatus status,
  ) async {
    try {
      return await _client.growth.updateMilestoneStatus(milestoneId, status);
    } catch (e) {
      throw ApiError.from(e);
    }
  }

  Future<List<GrowthEvidence>> getEvidenceList({
    SkillEvidenceType? evidenceType,
    SkillVerificationStatus? verificationStatus,
    int? relatedSkillId,
    int? relatedLearningGoalId,
    int? relatedMilestoneId,
  }) async {
    try {
      return await _client.growth.getEvidenceList(
        evidenceType: evidenceType,
        verificationStatus: verificationStatus,
        relatedSkillId: relatedSkillId,
        relatedLearningGoalId: relatedLearningGoalId,
        relatedMilestoneId: relatedMilestoneId,
      );
    } catch (e) {
      throw ApiError.from(e);
    }
  }

  Future<GrowthEvidence> submitEvidence({
    required String title,
    required String description,
    required SkillEvidenceType evidenceType,
    String? evidenceReference,
    SkillVerificationStatus? verificationStatus,
    String? userFeedbackNote,
    int? relatedSkillId,
    int? relatedLearningGoalId,
    int? relatedMilestoneId,
  }) async {
    _rejectClientIndependentVerification(verificationStatus);
    try {
      return await _client.growth.submitEvidence(
        title: title.trim(),
        description: description.trim(),
        evidenceType: evidenceType,
        evidenceReference: _emptyToNull(evidenceReference),
        verificationStatus: verificationStatus,
        userFeedbackNote: _emptyToNull(userFeedbackNote),
        relatedSkillId: relatedSkillId,
        relatedLearningGoalId: relatedLearningGoalId,
        relatedMilestoneId: relatedMilestoneId,
      );
    } catch (e) {
      throw ApiError.from(e);
    }
  }

  Future<List<GrowthEvidenceAudit>> getEvidenceAuditTrail(
    int evidenceId,
  ) async {
    try {
      return await _client.growth.getEvidenceAuditTrail(evidenceId);
    } catch (e) {
      throw ApiError.from(e);
    }
  }

  Future<SkillHistoryEntry> recordSkillHistorySnapshot(
    int skillId, {
    String? changeNote,
  }) async {
    try {
      return await _client.growth.recordSkillHistorySnapshot(
        skillId,
        changeNote: _emptyToNull(changeNote),
      );
    } catch (e) {
      throw ApiError.from(e);
    }
  }

  Future<List<SkillHistoryEntry>> getSkillHistory({int? skillId}) async {
    try {
      return await _client.growth.getSkillHistory(skillId: skillId);
    } catch (e) {
      throw ApiError.from(e);
    }
  }

  void _rejectClientIndependentVerification(SkillVerificationStatus? status) {
    if (status == SkillVerificationStatus.independentlyEvidenced) {
      throw const ApiError(
        kind: ApiErrorKind.unauthorized,
        code: 'forbidden_verification_status',
        message:
            'Independently evidenced status is reserved for trusted server verification.',
      );
    }
  }

  String? _emptyToNull(String? value) {
    final trimmed = value?.trim();
    if (trimmed == null || trimmed.isEmpty) return null;
    return trimmed;
  }
}
