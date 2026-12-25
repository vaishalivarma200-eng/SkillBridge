import '../generated/protocol.dart';

/// Immutable snapshot of actual caller-owned records supplied to a
/// [ProjectAnalysisProvider].
class ProjectAnalysisContext {
  final String authUserId;
  final ProjectWorkspace workspace;
  final LearnerProfile? profile;
  final List<UserSkill> skills;
  final LearningGoal? relatedGoal;

  const ProjectAnalysisContext({
    required this.authUserId,
    required this.workspace,
    required this.profile,
    required this.skills,
    required this.relatedGoal,
  });
}

/// Structured analysis draft keeping **facts**, **assumptions**, **suggestions**,
/// and **unknowns** strictly separated.
///
/// Providers must never fabricate market research, costs, benchmarks, or
/// external feasibility claims.
class ProjectAnalysisDraft {
  final ProjectAnalysisType analysisType;
  final List<String> facts;
  final List<String> assumptions;
  final List<String> suggestions;
  final List<String> unknowns;
  final List<String> evidenceReferences;

  const ProjectAnalysisDraft({
    required this.analysisType,
    required this.facts,
    required this.assumptions,
    required this.suggestions,
    required this.unknowns,
    this.evidenceReferences = const [],
  });
}

/// Clean architectural boundary for project analysis reasoning providers.
///
/// Phase 6 provides [RuleBasedProjectAnalysisProvider]. A future AI-powered
/// reasoning provider remains intentionally unimplemented until approved.
abstract interface class ProjectAnalysisProvider {
  String get providerId;

  Future<ProjectAnalysisDraft> analyze(ProjectAnalysisContext context);
}
