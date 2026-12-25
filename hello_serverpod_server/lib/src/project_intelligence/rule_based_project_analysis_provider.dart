import '../generated/protocol.dart';
import 'project_analysis_provider.dart';

/// Deterministic, zero-score [ProjectAnalysisProvider] grounded strictly in
/// user-provided workspace fields and recorded SkillBridge profile data.
///
/// Never invents costs, market sizes, benchmarks, or external evidence.
class RuleBasedProjectAnalysisProvider implements ProjectAnalysisProvider {
  const RuleBasedProjectAnalysisProvider();

  @override
  String get providerId => 'rule_based_project_analysis_v1';

  @override
  Future<ProjectAnalysisDraft> analyze(ProjectAnalysisContext context) async {
    final ws = context.workspace;
    final facts = <String>[
      'Workspace "${ws.title}" is currently in stage "${ws.projectStage.name}".',
      'Problem statement recorded: ${ws.problemStatement}',
      'Target users recorded: ${ws.targetUsers}',
    ];
    final assumptions = <String>[
      'Current proposed approach ("${ws.proposedApproach}") assumes it addresses the stated problem better than recorded alternatives ("${ws.currentAlternatives}").',
    ];
    final suggestions = <String>[];
    final unknowns = <String>[
      'Actual infrastructure cost, maintenance effort, and scalability limits are not measured by this workspace record.',
      'External market demand and competitor behavior have not been independently verified.',
    ];

    if (context.relatedGoal != null) {
      facts.add(
        'Linked to learning goal "${context.relatedGoal!.title}" (${context.relatedGoal!.category}).',
      );
    } else {
      unknowns.add(
        'No learning goal is linked yet; alignment with long-term learning priorities is unspecified.',
      );
      suggestions.add(
        'Link this workspace to an active LearningGoal if it supports a broader skill target.',
      );
    }

    if (context.skills.isEmpty) {
      unknowns.add(
        'No skills are recorded in the learner profile; this reflects missing information rather than lack of ability.',
      );
    } else {
      final evidenced = context.skills
          .where(
            (s) =>
                s.verificationStatus ==
                SkillVerificationStatus.independentlyEvidenced,
          )
          .map((s) => s.skillName)
          .toList();
      facts.add(
        evidenced.isEmpty
            ? 'Recorded skills (${context.skills.length}) are currently self-reported or in progress.'
            : 'Independently evidenced skills on record: ${evidenced.join(', ')}.',
      );
    }

    suggestions.add(
      'Validate one narrow assumption from "${ws.proposedApproach}" with real target users before expanding MVP scope.',
    );

    return ProjectAnalysisDraft(
      analysisType: ProjectAnalysisType.feasibilityReview,
      facts: facts,
      assumptions: assumptions,
      suggestions: suggestions,
      unknowns: unknowns,
    );
  }
}
