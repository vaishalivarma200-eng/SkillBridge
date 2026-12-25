import '../generated/protocol.dart';

/// Immutable snapshot of actual caller records used to assess alignment with
/// an [OpportunityItem].
class OpportunityMatchingContext {
  final String authUserId;
  final DateTime nowUtc;
  final OpportunityItem opportunity;
  final LearnerProfile? profile;
  final List<UserSkill> skills;
  final List<LearningGoal> goals;
  final List<ProjectWorkspace> workspaces;

  const OpportunityMatchingContext({
    required this.authUserId,
    required this.nowUtc,
    required this.opportunity,
    required this.profile,
    required this.skills,
    required this.goals,
    required this.workspaces,
  });
}

/// Future AI-ready boundary for qualitative opportunity matching.
/// Only [RuleBasedOpportunityMatcher] is implemented in Phase 7.
abstract interface class OpportunityMatchingProvider {
  String get matcherId;

  Future<OpportunityAssessment> assess(OpportunityMatchingContext context);
}
