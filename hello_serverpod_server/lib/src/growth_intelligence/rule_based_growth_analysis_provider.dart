import '../generated/protocol.dart';
import 'growth_analysis_provider.dart';

/// Deterministic, zero-score [GrowthAnalysisProvider] distinguishing missing
/// information from demonstrated ability.
class RuleBasedGrowthAnalysisProvider implements GrowthAnalysisProvider {
  const RuleBasedGrowthAnalysisProvider();

  @override
  String get providerId => 'rule_based_growth_v1';

  @override
  Future<GrowthAnalysisResult> analyze(GrowthAnalysisContext context) async {
    final gaps = <String>[];
    final suggestions = <String>[];
    final missing = <String>[];

    if (context.profile == null) {
      missing.add(
        'No learner profile is recorded yet; growth context cannot align against preferred domains or experience level.',
      );
    }

    final activeGoals = context.goals
        .where((g) => g.status == GoalStatus.active)
        .toList();
    if (activeGoals.isEmpty) {
      missing.add(
        'No active learning goals are recorded; milestones and evidence cannot be mapped to active priorities.',
      );
    }

    if (context.skills.isEmpty) {
      missing.add(
        'No skills are recorded yet. This reflects missing profile information rather than lack of ability.',
      );
    } else {
      for (final skill in context.skills) {
        final hasEvidence = context.evidence.any(
          (e) => e.relatedSkillId == skill.id,
        );
        if (skill.verificationStatus !=
                SkillVerificationStatus.independentlyEvidenced &&
            !hasEvidence) {
          gaps.add(
            'Skill "${skill.skillName}" is currently ${skill.verificationStatus.name} with no linked GrowthEvidence record.',
          );
          suggestions.add(
            'Attach a documentation note, exercise, or repository reference as GrowthEvidence for "${skill.skillName}".',
          );
        } else if (skill.verificationStatus ==
                SkillVerificationStatus.selfReported &&
            hasEvidence) {
          gaps.add(
            'Skill "${skill.skillName}" has user-submitted evidence on record, but remains self-reported pending independent verification.',
          );
        }
      }
    }

    if (context.milestones.isEmpty && activeGoals.isNotEmpty) {
      missing.add(
        'No growth milestones are recorded for your active learning goals yet.',
      );
      suggestions.add(
        'Add concrete milestones linked to your active goals to track progress cleanly over time.',
      );
    }

    if (context.skillHistory.isEmpty && context.skills.isNotEmpty) {
      suggestions.add(
        'Record an initial skill history snapshot so future changes remain visible over time.',
      );
    }

    return GrowthAnalysisResult(
      gapObservations: gaps,
      suggestedImprovements: suggestions,
      missingInformationNotes: missing,
    );
  }
}
