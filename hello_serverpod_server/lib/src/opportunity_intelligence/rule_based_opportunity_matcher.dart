import '../generated/protocol.dart';
import 'opportunity_matching_provider.dart';

/// Deterministic, zero-score [OpportunityMatchingProvider].
///
/// Explicitly separates:
/// - `missingEligibilityChecks` (cannot be verified from recorded profile data)
/// - `unmetEligibilityNotes` (explicit mismatch against recorded profile data)
/// - `evidencedMatches` vs `selfReportedMatches`
class RuleBasedOpportunityMatcher implements OpportunityMatchingProvider {
  const RuleBasedOpportunityMatcher();

  @override
  String get matcherId => 'rule_based_opportunity_v1';

  @override
  Future<OpportunityAssessment> assess(
    OpportunityMatchingContext context,
  ) async {
    final opp = context.opportunity;
    final alignmentReasons = <String>[];
    final matchedSkills = <String>[];
    final evidencedMatches = <String>[];
    final selfReportedMatches = <String>[];
    final missingRequiredSkills = <String>[];
    final missingEligibilityChecks = <String>[];
    final unmetEligibilityNotes = <String>[];

    final domainLabel = _humanizeDomain(opp.technologyDomain).toLowerCase();

    // Domain alignment with profile.
    if (context.profile != null) {
      final domains = [
        ...context.profile!.preferredTechDomains,
        ...context.profile!.areasOfInterest,
      ].map((d) => d.trim().toLowerCase());
      if (domains.any(
        (d) =>
            d.isNotEmpty &&
            (domainLabel.contains(d) || d.contains(domainLabel)),
      )) {
        alignmentReasons.add(
          'Matches your recorded domain interest in ${_humanizeDomain(opp.technologyDomain)}.',
        );
      }
    }

    // Linked goal & workspace alignment.
    for (final goal in context.goals.where(
      (g) => g.status == GoalStatus.active,
    )) {
      final gc = goal.category.trim().toLowerCase();
      if (opp.relatedLearningGoalId == goal.id ||
          (gc.isNotEmpty &&
              (domainLabel.contains(gc) || gc.contains(domainLabel)))) {
        alignmentReasons.add(
          'Aligns with active learning goal "${goal.title}".',
        );
      }
    }
    for (final ws in context.workspaces) {
      if (opp.relatedProjectWorkspaceId == ws.id) {
        alignmentReasons.add('Linked to project workspace "${ws.title}".');
      }
    }

    // Required skills comparison (evidenced vs self-reported vs missing).
    for (final req in opp.requiredSkills) {
      final reqLower = req.trim().toLowerCase();
      if (reqLower.isEmpty) continue;

      final match = context.skills
          .where((s) {
            final sn = s.skillName.trim().toLowerCase();
            final sc = s.technologyCategory.trim().toLowerCase();
            return sn == reqLower ||
                sn.contains(reqLower) ||
                reqLower.contains(sn) ||
                sc == reqLower;
          })
          .cast<UserSkill?>()
          .firstWhere((_) => true, orElse: () => null);

      if (match == null) {
        missingRequiredSkills.add(req);
      } else {
        matchedSkills.add(match.skillName);
        if (match.verificationStatus ==
            SkillVerificationStatus.independentlyEvidenced) {
          evidencedMatches.add(match.skillName);
        } else {
          selfReportedMatches.add(match.skillName);
        }
      }
    }

    // Eligibility checks — strictly separate UNKNOWN from UNMET.
    final profileLevel = context.profile?.experienceLevel;
    for (final criterion in opp.eligibilityCriteria) {
      final lower = criterion.trim().toLowerCase();
      if (lower.isEmpty) continue;

      if (lower.contains('advanced') || lower.contains('specialist')) {
        if (profileLevel == null) {
          missingEligibilityChecks.add(
            '"$criterion" — experience level is not recorded in your profile yet.',
          );
        } else if (profileLevel == ExperienceLevel.beginner) {
          unmetEligibilityNotes.add(
            '"$criterion" — your recorded profile experience level is beginner.',
          );
        }
      } else {
        missingEligibilityChecks.add(
          '"$criterion" — cannot be verified automatically from recorded SkillBridge profile fields.',
        );
      }
    }

    // Deadline note grounded strictly in stored deadline.
    final deadlineNote = _buildDeadlineNote(
      deadline: opp.applicationDeadline?.toUtc(),
      nowUtc: context.nowUtc,
    );

    final uncertaintyNote = opp.verificationStatus == EvidenceStatus.verified
        ? 'Opportunity source is marked verified, but always double-check official terms before applying.'
        : 'Opportunity verificationStatus is ${opp.verificationStatus.name}; confirm dates and eligibility directly at ${opp.sourceUrl}.';

    return OpportunityAssessment(
      opportunity: opp,
      alignmentReasons: alignmentReasons,
      matchedSkills: matchedSkills,
      evidencedMatches: evidencedMatches,
      selfReportedMatches: selfReportedMatches,
      missingRequiredSkills: missingRequiredSkills,
      missingEligibilityChecks: missingEligibilityChecks,
      unmetEligibilityNotes: unmetEligibilityNotes,
      deadlineNote: deadlineNote,
      uncertaintyNote: uncertaintyNote,
    );
  }

  String _buildDeadlineNote({
    required DateTime? deadline,
    required DateTime nowUtc,
  }) {
    if (deadline == null) {
      return 'No application deadline recorded; confirm directly on the source page.';
    }
    final dateStr =
        '${deadline.year.toString().padLeft(4, '0')}-${deadline.month.toString().padLeft(2, '0')}-${deadline.day.toString().padLeft(2, '0')}';
    final diff = deadline.difference(nowUtc);
    if (diff.isNegative) {
      return 'Recorded application deadline ($dateStr) has passed.';
    }
    return 'Recorded application deadline is $dateStr (${diff.inDays} day(s) remaining from now).';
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
}
