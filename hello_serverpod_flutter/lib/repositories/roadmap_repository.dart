import 'package:hello_serverpod_client/hello_serverpod_client.dart';

import '../core/api_error.dart';

/// Thin repository wrapping authenticated `client.roadmap` operations.
class RoadmapRepository {
  final Client _client;

  RoadmapRepository({required this._client});

  Future<List<LearningRoadmap>> getRoadmaps({
    RoadmapStatus? status,
    int? relatedLearningGoalId,
  }) async {
    try {
      return await _client.roadmap.getRoadmaps(
        status: status,
        relatedLearningGoalId: relatedLearningGoalId,
      );
    } catch (e) {
      throw ApiError.from(e);
    }
  }

  Future<RoadmapDetail> getRoadmapById(int id) async {
    try {
      return await _client.roadmap.getRoadmapById(id);
    } catch (e) {
      throw ApiError.from(e);
    }
  }

  Future<LearningRoadmap> createRoadmap({
    required String title,
    required String description,
    int? relatedLearningGoalId,
    RoadmapStatus? status,
  }) async {
    try {
      return await _client.roadmap.createRoadmap(
        title: title.trim(),
        description: description.trim(),
        relatedLearningGoalId: relatedLearningGoalId,
        status: status,
      );
    } catch (e) {
      throw ApiError.from(e);
    }
  }

  Future<RoadmapDetail> createSuggestedDraftRoadmap({
    required int relatedLearningGoalId,
    String? title,
  }) async {
    try {
      return await _client.roadmap.createSuggestedDraftRoadmap(
        relatedLearningGoalId: relatedLearningGoalId,
        title: _emptyToNull(title),
      );
    } catch (e) {
      throw ApiError.from(e);
    }
  }

  Future<RoadmapDetail> createAiDraftRoadmap({
    required int relatedLearningGoalId,
    int? relatedProjectWorkspaceId,
    String? title,
  }) async {
    try {
      return await _client.roadmap.createAiDraftRoadmap(
        relatedLearningGoalId: relatedLearningGoalId,
        relatedProjectWorkspaceId: relatedProjectWorkspaceId,
        title: _emptyToNull(title),
      );
    } catch (e) {
      throw ApiError.from(e);
    }
  }

  Future<LearningRoadmap> updateRoadmap({
    required int id,
    String? title,
    String? description,
    int? relatedLearningGoalId,
    bool? clearRelatedLearningGoal,
  }) async {
    try {
      return await _client.roadmap.updateRoadmap(
        id: id,
        title: title?.trim(),
        description: description?.trim(),
        relatedLearningGoalId: relatedLearningGoalId,
        clearRelatedLearningGoal: clearRelatedLearningGoal,
      );
    } catch (e) {
      throw ApiError.from(e);
    }
  }

  Future<LearningRoadmap> updateRoadmapStatus(
    int id,
    RoadmapStatus status,
  ) async {
    try {
      return await _client.roadmap.updateRoadmapStatus(id, status);
    } catch (e) {
      throw ApiError.from(e);
    }
  }

  Future<LearningRoadmap> deleteRoadmap(int id) async {
    try {
      return await _client.roadmap.deleteRoadmap(id);
    } catch (e) {
      throw ApiError.from(e);
    }
  }

  Future<LearningRoadmapStep> addStep({
    required int roadmapId,
    required String title,
    required String description,
    required String learningObjective,
    String? rationale,
    String? relatedSkillName,
    String? estimatedDuration,
  }) async {
    try {
      return await _client.roadmap.addRoadmapStep(
        roadmapId: roadmapId,
        title: title.trim(),
        description: description.trim(),
        learningObjective: learningObjective.trim(),
        rationale: _emptyToNull(rationale),
        relatedSkillName: _emptyToNull(relatedSkillName),
        estimatedDuration: _emptyToNull(estimatedDuration),
      );
    } catch (e) {
      throw ApiError.from(e);
    }
  }

  Future<LearningRoadmapStep> updateStep({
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
    try {
      return await _client.roadmap.updateRoadmapStep(
        stepId: stepId,
        title: title?.trim(),
        description: description?.trim(),
        learningObjective: learningObjective?.trim(),
        rationale: _emptyToNull(rationale),
        status: status,
        relatedSkillName: _emptyToNull(relatedSkillName),
        estimatedDuration: _emptyToNull(estimatedDuration),
        completionEvidence: _emptyToNull(completionEvidence),
        historyNote: _emptyToNull(historyNote),
      );
    } catch (e) {
      throw ApiError.from(e);
    }
  }

  Future<List<LearningRoadmapStep>> reorderSteps({
    required int roadmapId,
    required List<int> orderedStepIds,
  }) async {
    try {
      return await _client.roadmap.reorderRoadmapSteps(
        roadmapId: roadmapId,
        orderedStepIds: orderedStepIds,
      );
    } catch (e) {
      throw ApiError.from(e);
    }
  }

  Future<LearningRoadmapStep> completeStep({
    required int stepId,
    required String completionEvidence,
    String? note,
  }) async {
    try {
      return await _client.roadmap.completeRoadmapStep(
        stepId: stepId,
        completionEvidence: completionEvidence.trim(),
        note: _emptyToNull(note),
      );
    } catch (e) {
      throw ApiError.from(e);
    }
  }

  Future<List<LearningResource>> getRoadmapResources({
    required int roadmapId,
    int? stepId,
  }) async {
    try {
      return await _client.roadmap.getRoadmapResources(
        roadmapId: roadmapId,
        stepId: stepId,
      );
    } catch (e) {
      throw ApiError.from(e);
    }
  }

  Future<LearningResource> attachResourceToStep({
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
    if (verificationStatus == EvidenceStatus.verified) {
      throw const ApiError(
        kind: ApiErrorKind.unauthorized,
        code: 'forbidden_verification_status',
        message: 'Verified status is reserved for trusted server verification.',
      );
    }
    try {
      return await _client.roadmap.attachResourceToStep(
        stepId: stepId,
        resourceId: resourceId,
        title: title?.trim(),
        description: description?.trim(),
        resourceUrl: resourceUrl?.trim(),
        resourceType: resourceType,
        technologyDomain: technologyDomain,
        sourceName: sourceName?.trim(),
        verificationStatus: verificationStatus,
      );
    } catch (e) {
      throw ApiError.from(e);
    }
  }

  String? _emptyToNull(String? value) {
    final trimmed = value?.trim();
    if (trimmed == null || trimmed.isEmpty) return null;
    return trimmed;
  }
}
