import '../generated/protocol.dart';

/// Immutable snapshot of actual caller-owned SkillBridge records provided to a
/// [GuidanceReasoningProvider].
///
/// Providers must base every recommendation strictly on this context without
/// inventing achievements, skills, sources, or technology updates.
class GuidanceInputContext {
  final String authUserId;
  final DateTime nowUtc;
  final LearnerProfile? profile;
  final UserPreferences? preferences;
  final List<UserSkill> skills;
  final List<LearningGoal> goals;
  final List<TechnologyUpdate> technologyUpdates;

  const GuidanceInputContext({
    required this.authUserId,
    required this.nowUtc,
    required this.profile,
    required this.preferences,
    required this.skills,
    required this.goals,
    required this.technologyUpdates,
  });
}

/// Candidate recommendation emitted by a [GuidanceReasoningProvider] before
/// ownership verification and deduplicated persistence.
class RecommendationDraft {
  final String ruleId;
  final String title;
  final String explanation;
  final RecommendationType recommendationType;
  final int? relatedTechnologyUpdateId;
  final int? relatedLearningGoalId;
  final String suggestedAction;
  final RecommendationPriority priority;

  /// Deterministic fingerprint of the underlying user/record state that triggered
  /// this rule. A meaningful change in underlying data yields a new fingerprint
  /// so a fresh recommendation can be generated while preserving history.
  final String stateFingerprint;

  const RecommendationDraft({
    required this.ruleId,
    required this.title,
    required this.explanation,
    required this.recommendationType,
    this.relatedTechnologyUpdateId,
    this.relatedLearningGoalId,
    required this.suggestedAction,
    required this.priority,
    required this.stateFingerprint,
  });

  /// Builds a deterministic deduplication key incorporating the authenticated
  /// user ID, recommendation type, related record IDs, rule ID, and state
  /// fingerprint.
  String buildDedupKey(String authUserId) {
    final goalPart = relatedLearningGoalId?.toString() ?? 'none';
    final updatePart = relatedTechnologyUpdateId?.toString() ?? 'none';
    return '$authUserId|${recommendationType.name}|g:$goalPart|u:$updatePart|$ruleId|$stateFingerprint';
  }
}

/// Clean interface for SkillBridge recommendation reasoning providers.
///
/// Phase 4 uses [RuleBasedGuidanceProvider]. Future AI-powered reasoning
/// providers can implement this interface once an external integration is
/// explicitly approved.
abstract interface class GuidanceReasoningProvider {
  /// Stable provider identifier for structured logging.
  String get providerId;

  /// Produces explainable, zero-score recommendations grounded strictly in
  /// [context].
  Future<List<RecommendationDraft>> generate(GuidanceInputContext context);
}
