import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import '../shared/skillbridge_auth.dart';
import 'roadmap_service.dart';

/// Authenticated endpoint for managing adaptive SkillBridge learning roadmaps,
/// ordered steps, immutable step history, and attributed learning resources.
///
/// Intentionally exposes no edit or delete methods for [RoadmapStepHistory].
class RoadmapEndpoint extends Endpoint {
  static const RoadmapService _service = RoadmapService();

  @override
  bool get requireLogin => true;

  Future<LearningRoadmap> createRoadmap(
    Session session, {
    required String title,
    required String description,
    int? relatedLearningGoalId,
    RoadmapStatus? status,
  }) {
    final authUserId = SkillBridgeAuth.requireAuthUserId(session);
    return _service.createRoadmap(
      session,
      authUserId: authUserId,
      title: title,
      description: description,
      relatedLearningGoalId: relatedLearningGoalId,
      status: status,
    );
  }

  /// Creates a suggested **draft** roadmap from the caller's actual goal,
  /// profile, skills, and guidance context. Never modifies active roadmaps.
  Future<RoadmapDetail> createSuggestedDraftRoadmap(
    Session session, {
    required int relatedLearningGoalId,
    String? title,
  }) {
    final authUserId = SkillBridgeAuth.requireAuthUserId(session);
    return _service.createSuggestedDraftRoadmap(
      session,
      authUserId: authUserId,
      relatedLearningGoalId: relatedLearningGoalId,
      title: title,
    );
  }

  /// Creates an AI-generated **draft** roadmap using server-side Google Gemini
  /// AI. Optionally incorporates an owned project workspace. Never overwrites
  /// active roadmaps and never falls back silently to rule-based planning.
  Future<RoadmapDetail> createAiDraftRoadmap(
    Session session, {
    required int relatedLearningGoalId,
    int? relatedProjectWorkspaceId,
    String? title,
  }) {
    final authUserId = SkillBridgeAuth.requireAuthUserId(session);
    return _service.createAiDraftRoadmap(
      session,
      authUserId: authUserId,
      relatedLearningGoalId: relatedLearningGoalId,
      relatedProjectWorkspaceId: relatedProjectWorkspaceId,
      title: title,
    );
  }

  Future<List<LearningRoadmap>> getRoadmaps(
    Session session, {
    RoadmapStatus? status,
    int? relatedLearningGoalId,
  }) {
    final authUserId = SkillBridgeAuth.requireAuthUserId(session);
    return _service.getRoadmaps(
      session,
      authUserId: authUserId,
      status: status,
      relatedLearningGoalId: relatedLearningGoalId,
    );
  }

  Future<RoadmapDetail> getRoadmapById(Session session, int id) {
    final authUserId = SkillBridgeAuth.requireAuthUserId(session);
    return _service.getRoadmapById(session, authUserId: authUserId, id: id);
  }

  Future<LearningRoadmap> updateRoadmap(
    Session session, {
    required int id,
    String? title,
    String? description,
    int? relatedLearningGoalId,
    bool? clearRelatedLearningGoal,
  }) {
    final authUserId = SkillBridgeAuth.requireAuthUserId(session);
    return _service.updateRoadmap(
      session,
      authUserId: authUserId,
      id: id,
      title: title,
      description: description,
      relatedLearningGoalId: relatedLearningGoalId,
      clearRelatedLearningGoal: clearRelatedLearningGoal,
    );
  }

  Future<LearningRoadmap> updateRoadmapStatus(
    Session session,
    int id,
    RoadmapStatus status,
  ) {
    final authUserId = SkillBridgeAuth.requireAuthUserId(session);
    return _service.updateRoadmapStatus(
      session,
      authUserId: authUserId,
      id: id,
      status: status,
    );
  }

  Future<LearningRoadmap> deleteRoadmap(Session session, int id) {
    final authUserId = SkillBridgeAuth.requireAuthUserId(session);
    return _service.deleteRoadmap(session, authUserId: authUserId, id: id);
  }

  Future<LearningRoadmapStep> addRoadmapStep(
    Session session, {
    required int roadmapId,
    required String title,
    required String description,
    required String learningObjective,
    String? rationale,
    String? relatedSkillName,
    String? estimatedDuration,
  }) {
    final authUserId = SkillBridgeAuth.requireAuthUserId(session);
    return _service.addRoadmapStep(
      session,
      authUserId: authUserId,
      roadmapId: roadmapId,
      title: title,
      description: description,
      learningObjective: learningObjective,
      rationale: rationale,
      relatedSkillName: relatedSkillName,
      estimatedDuration: estimatedDuration,
    );
  }

  Future<LearningRoadmapStep> updateRoadmapStep(
    Session session, {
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
  }) {
    final authUserId = SkillBridgeAuth.requireAuthUserId(session);
    return _service.updateRoadmapStep(
      session,
      authUserId: authUserId,
      stepId: stepId,
      title: title,
      description: description,
      learningObjective: learningObjective,
      rationale: rationale,
      status: status,
      relatedSkillName: relatedSkillName,
      estimatedDuration: estimatedDuration,
      completionEvidence: completionEvidence,
      historyNote: historyNote,
    );
  }

  Future<List<LearningRoadmapStep>> reorderRoadmapSteps(
    Session session, {
    required int roadmapId,
    required List<int> orderedStepIds,
  }) {
    final authUserId = SkillBridgeAuth.requireAuthUserId(session);
    return _service.reorderRoadmapSteps(
      session,
      authUserId: authUserId,
      roadmapId: roadmapId,
      orderedStepIds: orderedStepIds,
    );
  }

  Future<LearningRoadmapStep> completeRoadmapStep(
    Session session, {
    required int stepId,
    required String completionEvidence,
    String? note,
  }) {
    final authUserId = SkillBridgeAuth.requireAuthUserId(session);
    return _service.completeRoadmapStep(
      session,
      authUserId: authUserId,
      stepId: stepId,
      completionEvidence: completionEvidence,
      note: note,
    );
  }

  Future<List<LearningResource>> getRoadmapResources(
    Session session, {
    required int roadmapId,
    int? stepId,
  }) {
    final authUserId = SkillBridgeAuth.requireAuthUserId(session);
    return _service.getRoadmapResources(
      session,
      authUserId: authUserId,
      roadmapId: roadmapId,
      stepId: stepId,
    );
  }

  Future<LearningResource> attachResourceToStep(
    Session session, {
    required int stepId,
    int? resourceId,
    String? title,
    String? description,
    String? resourceUrl,
    ResourceType? resourceType,
    TechnologyDomain? technologyDomain,
    String? sourceName,
    EvidenceStatus? verificationStatus,
  }) {
    final authUserId = SkillBridgeAuth.requireAuthUserId(session);
    return _service.attachResourceToStep(
      session,
      authUserId: authUserId,
      stepId: stepId,
      resourceId: resourceId,
      title: title,
      description: description,
      resourceUrl: resourceUrl,
      resourceType: resourceType,
      technologyDomain: technologyDomain,
      sourceName: sourceName,
      verificationStatus: verificationStatus,
    );
  }
}
