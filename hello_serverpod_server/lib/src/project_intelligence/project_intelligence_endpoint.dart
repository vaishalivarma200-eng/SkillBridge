import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import '../shared/skillbridge_auth.dart';
import 'project_intelligence_service.dart';

/// Authenticated endpoint for structured SkillBridge Project Intelligence:
/// workspaces, analyses, plans, goal linking, and transactional draft roadmap
/// generation.
class ProjectIntelligenceEndpoint extends Endpoint {
  static const ProjectIntelligenceService _service =
      ProjectIntelligenceService();

  @override
  bool get requireLogin => true;

  Future<ProjectWorkspace> createWorkspace(
    Session session, {
    required String title,
    required String problemStatement,
    required String targetUsers,
    required String currentAlternatives,
    required String proposedApproach,
    ProjectStage? projectStage,
    int? relatedIdeaId,
    int? relatedLearningGoalId,
  }) {
    final authUserId = SkillBridgeAuth.requireAuthUserId(session);
    return _service.createWorkspace(
      session,
      authUserId: authUserId,
      title: title,
      problemStatement: problemStatement,
      targetUsers: targetUsers,
      currentAlternatives: currentAlternatives,
      proposedApproach: proposedApproach,
      projectStage: projectStage,
      relatedIdeaId: relatedIdeaId,
      relatedLearningGoalId: relatedLearningGoalId,
    );
  }

  Future<List<ProjectWorkspace>> getWorkspaces(
    Session session, {
    ProjectStage? projectStage,
    int? relatedLearningGoalId,
  }) {
    final authUserId = SkillBridgeAuth.requireAuthUserId(session);
    return _service.getWorkspaces(
      session,
      authUserId: authUserId,
      projectStage: projectStage,
      relatedLearningGoalId: relatedLearningGoalId,
    );
  }

  Future<ProjectWorkspaceDetail> getWorkspaceById(Session session, int id) {
    final authUserId = SkillBridgeAuth.requireAuthUserId(session);
    return _service.getWorkspaceById(session, authUserId: authUserId, id: id);
  }

  Future<ProjectWorkspace> updateWorkspace(
    Session session, {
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
  }) {
    final authUserId = SkillBridgeAuth.requireAuthUserId(session);
    return _service.updateWorkspace(
      session,
      authUserId: authUserId,
      id: id,
      title: title,
      problemStatement: problemStatement,
      targetUsers: targetUsers,
      currentAlternatives: currentAlternatives,
      proposedApproach: proposedApproach,
      projectStage: projectStage,
      relatedIdeaId: relatedIdeaId,
      clearRelatedIdea: clearRelatedIdea,
      relatedLearningGoalId: relatedLearningGoalId,
      clearRelatedLearningGoal: clearRelatedLearningGoal,
    );
  }

  Future<ProjectWorkspace> deleteWorkspace(Session session, int id) {
    final authUserId = SkillBridgeAuth.requireAuthUserId(session);
    return _service.deleteWorkspace(session, authUserId: authUserId, id: id);
  }

  Future<ProjectAnalysis> addProjectAnalysis(
    Session session, {
    required int workspaceId,
    required ProjectAnalysisType analysisType,
    required String findings,
    required String assumptions,
    required String limitations,
    List<String>? evidenceReferences,
  }) {
    final authUserId = SkillBridgeAuth.requireAuthUserId(session);
    return _service.addProjectAnalysis(
      session,
      authUserId: authUserId,
      workspaceId: workspaceId,
      analysisType: analysisType,
      findings: findings,
      assumptions: assumptions,
      limitations: limitations,
      evidenceReferences: evidenceReferences,
    );
  }

  Future<List<ProjectAnalysis>> getProjectAnalyses(
    Session session, {
    required int workspaceId,
    ProjectAnalysisType? analysisType,
  }) {
    final authUserId = SkillBridgeAuth.requireAuthUserId(session);
    return _service.getProjectAnalyses(
      session,
      authUserId: authUserId,
      workspaceId: workspaceId,
      analysisType: analysisType,
    );
  }

  Future<ProjectPlan> createProjectPlan(
    Session session, {
    required int workspaceId,
    required String title,
    required String architectureDescription,
    List<String>? suggestedTechnologyStack,
    required String mvpScope,
    List<String>? dependencies,
    List<String>? risks,
    List<String>? validationQuestions,
    ProjectPlanStatus? status,
  }) {
    final authUserId = SkillBridgeAuth.requireAuthUserId(session);
    return _service.createProjectPlan(
      session,
      authUserId: authUserId,
      workspaceId: workspaceId,
      title: title,
      architectureDescription: architectureDescription,
      suggestedTechnologyStack: suggestedTechnologyStack,
      mvpScope: mvpScope,
      dependencies: dependencies,
      risks: risks,
      validationQuestions: validationQuestions,
      status: status,
    );
  }

  Future<ProjectPlan> updateProjectPlan(
    Session session, {
    required int planId,
    String? title,
    String? architectureDescription,
    List<String>? suggestedTechnologyStack,
    String? mvpScope,
    List<String>? dependencies,
    List<String>? risks,
    List<String>? validationQuestions,
  }) {
    final authUserId = SkillBridgeAuth.requireAuthUserId(session);
    return _service.updateProjectPlan(
      session,
      authUserId: authUserId,
      planId: planId,
      title: title,
      architectureDescription: architectureDescription,
      suggestedTechnologyStack: suggestedTechnologyStack,
      mvpScope: mvpScope,
      dependencies: dependencies,
      risks: risks,
      validationQuestions: validationQuestions,
    );
  }

  Future<ProjectPlan> updateProjectPlanStatus(
    Session session,
    int planId,
    ProjectPlanStatus status,
  ) {
    final authUserId = SkillBridgeAuth.requireAuthUserId(session);
    return _service.updateProjectPlanStatus(
      session,
      authUserId: authUserId,
      planId: planId,
      status: status,
    );
  }

  Future<ProjectWorkspace> linkProjectToLearningGoal(
    Session session,
    int workspaceId,
    int learningGoalId,
  ) {
    final authUserId = SkillBridgeAuth.requireAuthUserId(session);
    return _service.linkProjectToLearningGoal(
      session,
      authUserId: authUserId,
      workspaceId: workspaceId,
      learningGoalId: learningGoalId,
    );
  }

  /// Generates and persists a Gemini-powered structured analysis separating
  /// facts, assumptions, suggestions, and unknowns.
  Future<ProjectAnalysis> generateAiProjectAnalysis(
    Session session, {
    required int workspaceId,
    ProjectAnalysisType? analysisType,
  }) {
    final authUserId = SkillBridgeAuth.requireAuthUserId(session);
    return _service.generateAiProjectAnalysis(
      session,
      authUserId: authUserId,
      workspaceId: workspaceId,
      analysisType: analysisType,
    );
  }

  /// Generates and persists a draft [ProjectPlan] using real Gemini AI.
  Future<ProjectPlan> generateAiProjectPlan(
    Session session, {
    required int workspaceId,
    String? title,
  }) {
    final authUserId = SkillBridgeAuth.requireAuthUserId(session);
    return _service.generateAiProjectPlan(
      session,
      authUserId: authUserId,
      workspaceId: workspaceId,
      title: title,
    );
  }

  /// Transactionally creates a **draft** roadmap from an owned [ProjectPlan].
  /// Requires explicit user activation and never overwrites active roadmaps.
  Future<RoadmapDetail> createRoadmapDraftFromProjectPlan(
    Session session, {
    required int projectPlanId,
    String? roadmapTitle,
  }) {
    final authUserId = SkillBridgeAuth.requireAuthUserId(session);
    return _service.createRoadmapDraftFromProjectPlan(
      session,
      authUserId: authUserId,
      projectPlanId: projectPlanId,
      roadmapTitle: roadmapTitle,
    );
  }
}
