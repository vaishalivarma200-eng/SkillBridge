import 'package:hello_serverpod_client/hello_serverpod_client.dart';

import '../core/api_error.dart';

/// Thin repository wrapping authenticated `client.projectIntelligence` calls.
class ProjectRepository {
  final Client _client;

  ProjectRepository({required this._client});

  Future<List<ProjectWorkspace>> getWorkspaces({
    ProjectStage? projectStage,
    int? relatedLearningGoalId,
  }) async {
    try {
      return await _client.projectIntelligence.getWorkspaces(
        projectStage: projectStage,
        relatedLearningGoalId: relatedLearningGoalId,
      );
    } catch (e) {
      throw ApiError.from(e);
    }
  }

  Future<ProjectWorkspaceDetail> getWorkspaceById(int id) async {
    try {
      return await _client.projectIntelligence.getWorkspaceById(id);
    } catch (e) {
      throw ApiError.from(e);
    }
  }

  Future<ProjectWorkspace> createWorkspace({
    required String title,
    required String problemStatement,
    required String targetUsers,
    required String currentAlternatives,
    required String proposedApproach,
    ProjectStage? projectStage,
    int? relatedIdeaId,
    int? relatedLearningGoalId,
  }) async {
    try {
      return await _client.projectIntelligence.createWorkspace(
        title: title.trim(),
        problemStatement: problemStatement.trim(),
        targetUsers: targetUsers.trim(),
        currentAlternatives: currentAlternatives.trim(),
        proposedApproach: proposedApproach.trim(),
        projectStage: projectStage,
        relatedIdeaId: relatedIdeaId,
        relatedLearningGoalId: relatedLearningGoalId,
      );
    } catch (e) {
      throw ApiError.from(e);
    }
  }

  Future<ProjectWorkspace> updateWorkspace({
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
    try {
      return await _client.projectIntelligence.updateWorkspace(
        id: id,
        title: title?.trim(),
        problemStatement: problemStatement?.trim(),
        targetUsers: targetUsers?.trim(),
        currentAlternatives: currentAlternatives?.trim(),
        proposedApproach: proposedApproach?.trim(),
        projectStage: projectStage,
        relatedIdeaId: relatedIdeaId,
        clearRelatedIdea: clearRelatedIdea,
        relatedLearningGoalId: relatedLearningGoalId,
        clearRelatedLearningGoal: clearRelatedLearningGoal,
      );
    } catch (e) {
      throw ApiError.from(e);
    }
  }

  Future<ProjectWorkspace> deleteWorkspace(int id) async {
    try {
      return await _client.projectIntelligence.deleteWorkspace(id);
    } catch (e) {
      throw ApiError.from(e);
    }
  }

  Future<ProjectWorkspace> linkToLearningGoal(
    int workspaceId,
    int learningGoalId,
  ) async {
    try {
      return await _client.projectIntelligence.linkProjectToLearningGoal(
        workspaceId,
        learningGoalId,
      );
    } catch (e) {
      throw ApiError.from(e);
    }
  }

  Future<ProjectAnalysis> generateAiAnalysis({
    required int workspaceId,
    ProjectAnalysisType? analysisType,
  }) async {
    try {
      return await _client.projectIntelligence.generateAiProjectAnalysis(
        workspaceId: workspaceId,
        analysisType: analysisType,
      );
    } catch (e) {
      throw ApiError.from(e);
    }
  }

  Future<ProjectPlan> generateAiPlan({
    required int workspaceId,
    String? title,
  }) async {
    try {
      return await _client.projectIntelligence.generateAiProjectPlan(
        workspaceId: workspaceId,
        title: _emptyToNull(title),
      );
    } catch (e) {
      throw ApiError.from(e);
    }
  }

  Future<ProjectAnalysis> addAnalysis({
    required int workspaceId,
    required ProjectAnalysisType analysisType,
    required String findings,
    required String assumptions,
    required String limitations,
    List<String>? evidenceReferences,
  }) async {
    try {
      return await _client.projectIntelligence.addProjectAnalysis(
        workspaceId: workspaceId,
        analysisType: analysisType,
        findings: findings.trim(),
        assumptions: assumptions.trim(),
        limitations: limitations.trim(),
        evidenceReferences: evidenceReferences,
      );
    } catch (e) {
      throw ApiError.from(e);
    }
  }

  Future<List<ProjectAnalysis>> getAnalyses({
    required int workspaceId,
    ProjectAnalysisType? analysisType,
  }) async {
    try {
      return await _client.projectIntelligence.getProjectAnalyses(
        workspaceId: workspaceId,
        analysisType: analysisType,
      );
    } catch (e) {
      throw ApiError.from(e);
    }
  }

  Future<ProjectPlan> createPlan({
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
    try {
      return await _client.projectIntelligence.createProjectPlan(
        workspaceId: workspaceId,
        title: title.trim(),
        architectureDescription: architectureDescription.trim(),
        suggestedTechnologyStack: suggestedTechnologyStack,
        mvpScope: mvpScope.trim(),
        dependencies: dependencies,
        risks: risks,
        validationQuestions: validationQuestions,
        status: status,
      );
    } catch (e) {
      throw ApiError.from(e);
    }
  }

  Future<ProjectPlan> updatePlan({
    required int planId,
    String? title,
    String? architectureDescription,
    List<String>? suggestedTechnologyStack,
    String? mvpScope,
    List<String>? dependencies,
    List<String>? risks,
    List<String>? validationQuestions,
  }) async {
    try {
      return await _client.projectIntelligence.updateProjectPlan(
        planId: planId,
        title: title?.trim(),
        architectureDescription: architectureDescription?.trim(),
        suggestedTechnologyStack: suggestedTechnologyStack,
        mvpScope: mvpScope?.trim(),
        dependencies: dependencies,
        risks: risks,
        validationQuestions: validationQuestions,
      );
    } catch (e) {
      throw ApiError.from(e);
    }
  }

  Future<ProjectPlan> updatePlanStatus(
    int planId,
    ProjectPlanStatus status,
  ) async {
    try {
      return await _client.projectIntelligence.updateProjectPlanStatus(
        planId,
        status,
      );
    } catch (e) {
      throw ApiError.from(e);
    }
  }

  Future<RoadmapDetail> createRoadmapDraftFromPlan({
    required int projectPlanId,
    String? roadmapTitle,
  }) async {
    try {
      return await _client.projectIntelligence
          .createRoadmapDraftFromProjectPlan(
            projectPlanId: projectPlanId,
            roadmapTitle: _emptyToNull(roadmapTitle),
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
