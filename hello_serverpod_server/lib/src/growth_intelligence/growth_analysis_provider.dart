import '../generated/protocol.dart';

/// Immutable snapshot of actual caller-owned records for growth analysis.
class GrowthAnalysisContext {
  final String authUserId;
  final LearnerProfile? profile;
  final List<UserSkill> skills;
  final List<LearningGoal> goals;
  final List<GrowthMilestone> milestones;
  final List<GrowthEvidence> evidence;
  final List<SkillHistoryEntry> skillHistory;

  const GrowthAnalysisContext({
    required this.authUserId,
    required this.profile,
    required this.skills,
    required this.goals,
    required this.milestones,
    required this.evidence,
    required this.skillHistory,
  });
}

/// Qualitative growth analysis output (zero scores, zero rankings).
class GrowthAnalysisResult {
  final List<String> gapObservations;
  final List<String> suggestedImprovements;
  final List<String> missingInformationNotes;

  const GrowthAnalysisResult({
    required this.gapObservations,
    required this.suggestedImprovements,
    required this.missingInformationNotes,
  });
}

/// Future-AI boundary for growth analysis. Only [RuleBasedGrowthAnalysisProvider]
/// is implemented in Phase 7.
abstract interface class GrowthAnalysisProvider {
  String get providerId;

  Future<GrowthAnalysisResult> analyze(GrowthAnalysisContext context);
}
