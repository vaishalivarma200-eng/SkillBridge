import '../generated/protocol.dart';
import 'guidance_reasoning_provider.dart';

/// Deterministic, explainable rule-based [GuidanceReasoningProvider].
///
/// Contains zero AI calls, zero numerical scores or rankings, and never
/// fabricates user achievements, skills, sources, or technology updates.
class RuleBasedGuidanceProvider implements GuidanceReasoningProvider {
  const RuleBasedGuidanceProvider();

  static const Duration _approachingWindow = Duration(days: 14);

  @override
  String get providerId => 'rule_based_v1';

  @override
  Future<List<RecommendationDraft>> generate(
    GuidanceInputContext context,
  ) async {
    final drafts = <RecommendationDraft>[];
    final profile = context.profile;
    final prefs = context.preferences;

    // 1. Missing profile — be explicit instead of assuming interests or level.
    if (profile == null) {
      drafts.add(
        const RecommendationDraft(
          ruleId: 'missing_profile',
          title: 'Complete your learner profile',
          explanation:
              'No learner profile is recorded yet, so SkillBridge cannot tailor guidance to your experience level, preferred technology domains, or learning style without making assumptions.',
          recommendationType: RecommendationType.generalGuidance,
          suggestedAction:
              'Create your learner profile with your display name, experience level, areas of interest, and preferred technology domains.',
          priority: RecommendationPriority.important,
          stateFingerprint: 'no_profile',
        ),
      );
    }

    // 2. Active goals vs missing goals.
    final activeGoals = context.goals
        .where((g) => g.status == GoalStatus.active)
        .toList();
    if (activeGoals.isEmpty) {
      final hasPaused = context.goals.any((g) => g.status == GoalStatus.paused);
      drafts.add(
        RecommendationDraft(
          ruleId: 'missing_active_goal',
          title: hasPaused
              ? 'Review your paused learning goals'
              : 'Define an active learning goal',
          explanation: hasPaused
              ? 'You have paused learning goals on record, but no currently active goal to anchor skill-gap or technology-relevance guidance.'
              : 'No active learning goal is currently recorded, so guidance cannot connect your skills or updates to a concrete learning target.',
          recommendationType: RecommendationType.reviewGoal,
          suggestedAction: hasPaused
              ? 'Review your paused goals and reactivate one priority goal or archive goals you no longer plan to pursue.'
              : 'Add at least one active learning goal describing what you want to build or understand next.',
          priority: hasPaused
              ? RecommendationPriority.normal
              : RecommendationPriority.important,
          stateFingerprint: hasPaused
              ? 'no_active_has_paused:${context.goals.length}'
              : 'no_goals',
        ),
      );
    }

    // 3. Evaluate each active goal for target-date timing & skill gaps.
    for (final goal in activeGoals) {
      if (goal.id == null) continue;

      final targetDate = goal.targetDate?.toUtc();
      if (targetDate != null) {
        final remaining = targetDate.difference(context.nowUtc);
        if (remaining.isNegative) {
          drafts.add(
            RecommendationDraft(
              ruleId: 'goal_past_target_date',
              title: 'Review target date for "${goal.title}"',
              explanation:
                  'Your active goal "${goal.title}" (${goal.category}) has a recorded target date of ${_isoDate(targetDate)}, which has passed.',
              recommendationType: RecommendationType.reviewGoal,
              relatedLearningGoalId: goal.id,
              suggestedAction:
                  'Decide whether to mark this goal completed, pause it, or adjust its target date based on your actual progress.',
              priority: RecommendationPriority.important,
              stateFingerprint:
                  '${goal.status.name}|${_isoDate(targetDate)}|${goal.category.toLowerCase()}',
            ),
          );
        } else if (remaining <= _approachingWindow) {
          drafts.add(
            RecommendationDraft(
              ruleId: 'goal_approaching_target_date',
              title: 'Check readiness for "${goal.title}"',
              explanation:
                  'Your active goal "${goal.title}" (${goal.category}) has an upcoming target date of ${_isoDate(targetDate)}.',
              recommendationType: RecommendationType.reviewGoal,
              relatedLearningGoalId: goal.id,
              suggestedAction:
                  'Review what remains unfinished for "${goal.title}" and focus on one concrete deliverable before the target date.',
              priority: RecommendationPriority.normal,
              stateFingerprint:
                  '${goal.status.name}|${_isoDate(targetDate)}|${goal.category.toLowerCase()}',
            ),
          );
        }
      }

      // Compare goal category/title tokens against recorded skills.
      final matchingSkills = context.skills
          .where((s) => _skillMatchesGoal(s, goal))
          .toList();

      if (matchingSkills.isEmpty) {
        drafts.add(
          RecommendationDraft(
            ruleId: 'goal_missing_recorded_skill',
            title: 'Record or build foundation skills for "${goal.title}"',
            explanation:
                'No skill in your profile currently matches your active goal "${goal.title}" (category: ${goal.category}). This reflects missing recorded information rather than proof that you lack ability.',
            recommendationType: RecommendationType.learnSkill,
            relatedLearningGoalId: goal.id,
            suggestedAction:
                'If you already have experience in ${goal.category}, add it to your skills profile. Otherwise, start with one foundational learning exercise aligned with "${goal.title}".',
            priority: RecommendationPriority.important,
            stateFingerprint:
                'no_match|${goal.category.toLowerCase()}|${goal.title.toLowerCase()}|skills:${context.skills.length}',
          ),
        );
      } else {
        final hasIndependentlyEvidenced = matchingSkills.any(
          (s) =>
              s.verificationStatus ==
              SkillVerificationStatus.independentlyEvidenced,
        );
        if (!hasIndependentlyEvidenced) {
          final skillNames = matchingSkills.map((s) => s.skillName).toList()
            ..sort();
          final statuses =
              matchingSkills
                  .map((s) => '${s.skillName}:${s.verificationStatus.name}')
                  .toList()
                ..sort();
          drafts.add(
            RecommendationDraft(
              ruleId: 'goal_skill_needs_evidence',
              title: 'Attach practical evidence for "${goal.title}"',
              explanation:
                  'Your matching skill(s) (${skillNames.join(', ')}) for "${goal.title}" are currently self-reported or in progress with no independently verified evidence attached yet. Recording tangible work helps distinguish demonstrated ability from self-reported familiarity.',
              recommendationType: RecommendationType.improveProject,
              relatedLearningGoalId: goal.id,
              suggestedAction:
                  'Document a small project, repository, or completed exercise tied to ${skillNames.first} and attach the reference to your skill record.',
              priority: RecommendationPriority.normal,
              stateFingerprint:
                  '${goal.category.toLowerCase()}|${statuses.join(',')}',
            ),
          );
        }
      }
    }

    // 4. Paused goals reminder (only if user has at least one active goal too).
    if (activeGoals.isNotEmpty) {
      for (final paused in context.goals.where(
        (g) => g.status == GoalStatus.paused,
      )) {
        if (paused.id == null) continue;
        drafts.add(
          RecommendationDraft(
            ruleId: 'paused_goal_review',
            title: 'Decide next step for paused goal "${paused.title}"',
            explanation:
                'The goal "${paused.title}" (${paused.category}) is currently paused.',
            recommendationType: RecommendationType.reviewGoal,
            relatedLearningGoalId: paused.id,
            suggestedAction:
                'Keep it paused intentionally, reactivate it once an active goal finishes, or archive it to keep focus clear.',
            priority: RecommendationPriority.low,
            stateFingerprint:
                '${paused.status.name}|${paused.category.toLowerCase()}|${_isoDate(paused.updatedAt.toUtc())}',
          ),
        );
      }
    }

    // 5. Connect actual saved TechnologyUpdate records to profile/interests/goals.
    final interestTokens = _collectInterestTokens(
      profile: profile,
      preferences: prefs,
      goals: activeGoals,
    );

    if (context.technologyUpdates.isNotEmpty && interestTokens.isNotEmpty) {
      for (final update in context.technologyUpdates) {
        if (update.id == null) continue;
        final matchedReasons = _matchReasonsForUpdate(
          update: update,
          interestTokens: interestTokens,
          activeGoals: activeGoals,
        );
        if (matchedReasons.isEmpty) continue;

        final linkedGoal = activeGoals
            .where((g) => _updateMatchesGoal(update, g))
            .cast<LearningGoal?>()
            .firstWhere((_) => true, orElse: () => null);

        final evidenceNote = switch (update.evidenceStatus) {
          EvidenceStatus.verified => 'marked verified',
          EvidenceStatus.sourceProvided =>
            'source provided (not yet independently verified)',
          EvidenceStatus.unverified => 'currently unverified',
        };

        drafts.add(
          RecommendationDraft(
            ruleId: 'relevant_technology_update',
            title: 'Explore "${update.title}"',
            explanation:
                'Saved update from ${update.sourceName} (${update.sourceUrl}, $evidenceNote) connects to your ${matchedReasons.join(' and ')}. Summary: ${update.summary}',
            recommendationType: RecommendationType.exploreTechnology,
            relatedTechnologyUpdateId: update.id,
            relatedLearningGoalId: linkedGoal?.id,
            suggestedAction:
                update.relevanceDescription?.trim().isNotEmpty == true
                ? 'Review the source (${update.sourceUrl}) and evaluate: ${update.relevanceDescription}'
                : 'Read the source (${update.sourceUrl}) and note whether it changes your next step for ${linkedGoal != null ? '"${linkedGoal.title}"' : update.technologyDomain.name}.',
            priority: update.evidenceStatus == EvidenceStatus.verified
                ? RecommendationPriority.important
                : RecommendationPriority.normal,
            stateFingerprint:
                '${update.normalizedSourceUrl}|${update.evidenceStatus.name}|${update.technologyDomain.name}|g:${linkedGoal?.id ?? 'none'}|${update.updatedAt.toUtc().toIso8601String()}',
          ),
        );
      }
    }

    // 6. When user has profile & goals but zero saved updates yet, note honestly.
    if (profile != null &&
        activeGoals.isNotEmpty &&
        context.technologyUpdates.isEmpty) {
      drafts.add(
        const RecommendationDraft(
          ruleId: 'no_saved_technology_updates',
          title: 'Add technology updates to connect trends to your goals',
          explanation:
              'You have no saved technology updates yet, so SkillBridge cannot link external developments to your active goals without fabricating sources.',
          recommendationType: RecommendationType.exploreTechnology,
          suggestedAction:
              'Save a credible documentation page, security advisory, or research update in Technology Updates to generate source-backed guidance.',
          priority: RecommendationPriority.low,
          stateFingerprint: 'no_updates',
        ),
      );
    }

    return drafts;
  }

  bool _skillMatchesGoal(UserSkill skill, LearningGoal goal) {
    final skillCat = skill.technologyCategory.trim().toLowerCase();
    final skillName = skill.skillName.trim().toLowerCase();
    final goalCat = goal.category.trim().toLowerCase();
    final goalTitle = goal.title.trim().toLowerCase();

    if (skillCat.isNotEmpty && goalCat.isNotEmpty) {
      if (skillCat == goalCat ||
          skillCat.contains(goalCat) ||
          goalCat.contains(skillCat)) {
        return true;
      }
    }
    if (skillName.length >= 3 &&
        (goalTitle.contains(skillName) || goalCat.contains(skillName))) {
      return true;
    }
    return false;
  }

  Set<String> _collectInterestTokens({
    required LearnerProfile? profile,
    required UserPreferences? preferences,
    required List<LearningGoal> goals,
  }) {
    final tokens = <String>{};
    void addAll(List<String> values) {
      for (final raw in values) {
        final cleaned = raw.trim().toLowerCase();
        if (cleaned.isNotEmpty) tokens.add(cleaned);
      }
    }

    if (profile != null) {
      addAll(profile.areasOfInterest);
      addAll(profile.preferredTechDomains);
    }
    if (preferences != null) {
      addAll(preferences.technologyInterests);
      addAll(preferences.goalFocusPreferences);
    }
    for (final goal in goals) {
      final cat = goal.category.trim().toLowerCase();
      if (cat.isNotEmpty) tokens.add(cat);
    }
    return tokens;
  }

  List<String> _matchReasonsForUpdate({
    required TechnologyUpdate update,
    required Set<String> interestTokens,
    required List<LearningGoal> activeGoals,
  }) {
    final reasons = <String>[];
    final domainLabel = _humanizeDomain(update.technologyDomain).toLowerCase();
    final updateTags = update.tags.map((t) => t.trim().toLowerCase()).toSet();

    final matchingGoals = activeGoals
        .where((g) => _updateMatchesGoal(update, g))
        .map((g) => '"${g.title}"')
        .toList();
    if (matchingGoals.isNotEmpty) {
      reasons.add('active goal ${matchingGoals.first}');
    }

    final matchedInterest = interestTokens.any((token) {
      if (domainLabel.contains(token) || token.contains(domainLabel)) {
        return true;
      }
      if (updateTags.any(
        (tag) => tag == token || tag.contains(token) || token.contains(tag),
      )) {
        return true;
      }
      return update.title.toLowerCase().contains(token);
    });
    if (matchedInterest) {
      reasons.add(
        'recorded interests in ${_humanizeDomain(update.technologyDomain)}',
      );
    }

    return reasons;
  }

  bool _updateMatchesGoal(TechnologyUpdate update, LearningGoal goal) {
    final goalCat = goal.category.trim().toLowerCase();
    final domainLabel = _humanizeDomain(update.technologyDomain).toLowerCase();
    if (goalCat.isNotEmpty &&
        (domainLabel.contains(goalCat) || goalCat.contains(domainLabel))) {
      return true;
    }
    return update.tags.any((tag) {
      final t = tag.trim().toLowerCase();
      return t.isNotEmpty &&
          (t == goalCat || t.contains(goalCat) || goalCat.contains(t));
    });
  }

  String _humanizeDomain(TechnologyDomain domain) {
    switch (domain) {
      case TechnologyDomain.artificialIntelligence:
        return 'artificial intelligence';
      case TechnologyDomain.softwareDevelopment:
        return 'software development';
      case TechnologyDomain.cybersecurity:
        return 'cybersecurity';
      case TechnologyDomain.cloudComputing:
        return 'cloud computing';
      case TechnologyDomain.dataScience:
        return 'data science';
      case TechnologyDomain.robotics:
        return 'robotics';
      case TechnologyDomain.emergingTechnology:
        return 'emerging technology';
      case TechnologyDomain.other:
        return 'other';
    }
  }

  String _isoDate(DateTime utc) {
    final y = utc.year.toString().padLeft(4, '0');
    final m = utc.month.toString().padLeft(2, '0');
    final d = utc.day.toString().padLeft(2, '0');
    return '$y-$m-$d';
  }
}
