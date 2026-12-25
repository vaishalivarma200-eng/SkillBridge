/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:hello_serverpod_client/src/protocol/protocol.dart' as _irfvbxxn;
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import '../growth_intelligence/growth_milestone.dart' as _i1vnuxr5;
import '../learning_goals/learning_goal.dart' as _iqq4lkn6;
import '../opportunity_intelligence/opportunity_item.dart' as _if5v9xip;
import '../profile/learner_profile.dart' as _isdtiu16;
import '../profile/user_skill.dart' as _iy9ganpg;
import '../project_intelligence/project_workspace.dart' as _io7s3smg;
import '../roadmap/learning_roadmap.dart' as _ik7hvxd8;
import '../technology_intelligence/technology_update.dart' as _ibx4vszh;

abstract class DashboardContext
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  DashboardContext._({
    required this.generatedAt,
    this.profile,
    required this.goals,
    required this.skills,
    required this.evidencedSkillsCount,
    required this.selfReportedSkillsCount,
    required this.recentTechnologyUpdates,
    required this.upcomingOpportunities,
    required this.activeRoadmaps,
    required this.incompleteRoadmapStepsCount,
    required this.projects,
    required this.activeMilestones,
    required this.pendingEvidenceCount,
    required this.unreadNotificationsCount,
    required this.missingDataNotes,
  });

  factory DashboardContext({
    required DateTime generatedAt,
    _isdtiu16.LearnerProfile? profile,
    required List<_iqq4lkn6.LearningGoal> goals,
    required List<_iy9ganpg.UserSkill> skills,
    required int evidencedSkillsCount,
    required int selfReportedSkillsCount,
    required List<_ibx4vszh.TechnologyUpdate> recentTechnologyUpdates,
    required List<_if5v9xip.OpportunityItem> upcomingOpportunities,
    required List<_ik7hvxd8.LearningRoadmap> activeRoadmaps,
    required int incompleteRoadmapStepsCount,
    required List<_io7s3smg.ProjectWorkspace> projects,
    required List<_i1vnuxr5.GrowthMilestone> activeMilestones,
    required int pendingEvidenceCount,
    required int unreadNotificationsCount,
    required List<String> missingDataNotes,
  }) = _DashboardContextImpl;

  factory DashboardContext.fromJson(Map<String, dynamic> jsonSerialization) {
    return DashboardContext(
      generatedAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['generatedAt'],
      ),
      profile: jsonSerialization['profile'] == null
          ? null
          : _irfvbxxn.Protocol().deserialize<_isdtiu16.LearnerProfile>(
              jsonSerialization['profile'],
            ),
      goals: _irfvbxxn.Protocol().deserialize<List<_iqq4lkn6.LearningGoal>>(
        jsonSerialization['goals'],
      ),
      skills: _irfvbxxn.Protocol().deserialize<List<_iy9ganpg.UserSkill>>(
        jsonSerialization['skills'],
      ),
      evidencedSkillsCount: jsonSerialization['evidencedSkillsCount'] as int,
      selfReportedSkillsCount:
          jsonSerialization['selfReportedSkillsCount'] as int,
      recentTechnologyUpdates: _irfvbxxn.Protocol()
          .deserialize<List<_ibx4vszh.TechnologyUpdate>>(
            jsonSerialization['recentTechnologyUpdates'],
          ),
      upcomingOpportunities: _irfvbxxn.Protocol()
          .deserialize<List<_if5v9xip.OpportunityItem>>(
            jsonSerialization['upcomingOpportunities'],
          ),
      activeRoadmaps: _irfvbxxn.Protocol()
          .deserialize<List<_ik7hvxd8.LearningRoadmap>>(
            jsonSerialization['activeRoadmaps'],
          ),
      incompleteRoadmapStepsCount:
          jsonSerialization['incompleteRoadmapStepsCount'] as int,
      projects: _irfvbxxn.Protocol()
          .deserialize<List<_io7s3smg.ProjectWorkspace>>(
            jsonSerialization['projects'],
          ),
      activeMilestones: _irfvbxxn.Protocol()
          .deserialize<List<_i1vnuxr5.GrowthMilestone>>(
            jsonSerialization['activeMilestones'],
          ),
      pendingEvidenceCount: jsonSerialization['pendingEvidenceCount'] as int,
      unreadNotificationsCount:
          jsonSerialization['unreadNotificationsCount'] as int,
      missingDataNotes: _irfvbxxn.Protocol().deserialize<List<String>>(
        jsonSerialization['missingDataNotes'],
      ),
    );
  }

  DateTime generatedAt;

  _isdtiu16.LearnerProfile? profile;

  List<_iqq4lkn6.LearningGoal> goals;

  List<_iy9ganpg.UserSkill> skills;

  int evidencedSkillsCount;

  int selfReportedSkillsCount;

  List<_ibx4vszh.TechnologyUpdate> recentTechnologyUpdates;

  List<_if5v9xip.OpportunityItem> upcomingOpportunities;

  List<_ik7hvxd8.LearningRoadmap> activeRoadmaps;

  int incompleteRoadmapStepsCount;

  List<_io7s3smg.ProjectWorkspace> projects;

  List<_i1vnuxr5.GrowthMilestone> activeMilestones;

  int pendingEvidenceCount;

  int unreadNotificationsCount;

  List<String> missingDataNotes;

  /// Returns a shallow copy of this [DashboardContext]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  DashboardContext copyWith({
    DateTime? generatedAt,
    _isdtiu16.LearnerProfile? profile =
        const _UndefinedDashboardContext$profile(),
    List<_iqq4lkn6.LearningGoal>? goals,
    List<_iy9ganpg.UserSkill>? skills,
    int? evidencedSkillsCount,
    int? selfReportedSkillsCount,
    List<_ibx4vszh.TechnologyUpdate>? recentTechnologyUpdates,
    List<_if5v9xip.OpportunityItem>? upcomingOpportunities,
    List<_ik7hvxd8.LearningRoadmap>? activeRoadmaps,
    int? incompleteRoadmapStepsCount,
    List<_io7s3smg.ProjectWorkspace>? projects,
    List<_i1vnuxr5.GrowthMilestone>? activeMilestones,
    int? pendingEvidenceCount,
    int? unreadNotificationsCount,
    List<String>? missingDataNotes,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'DashboardContext',
      'generatedAt': generatedAt.toJson(),
      if (profile != null) 'profile': profile?.toJson(),
      'goals': goals.toJson(valueToJson: (v) => v.toJson()),
      'skills': skills.toJson(valueToJson: (v) => v.toJson()),
      'evidencedSkillsCount': evidencedSkillsCount,
      'selfReportedSkillsCount': selfReportedSkillsCount,
      'recentTechnologyUpdates': recentTechnologyUpdates.toJson(
        valueToJson: (v) => v.toJson(),
      ),
      'upcomingOpportunities': upcomingOpportunities.toJson(
        valueToJson: (v) => v.toJson(),
      ),
      'activeRoadmaps': activeRoadmaps.toJson(valueToJson: (v) => v.toJson()),
      'incompleteRoadmapStepsCount': incompleteRoadmapStepsCount,
      'projects': projects.toJson(valueToJson: (v) => v.toJson()),
      'activeMilestones': activeMilestones.toJson(
        valueToJson: (v) => v.toJson(),
      ),
      'pendingEvidenceCount': pendingEvidenceCount,
      'unreadNotificationsCount': unreadNotificationsCount,
      'missingDataNotes': missingDataNotes.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'DashboardContext',
      'generatedAt': generatedAt.toJson(),
      if (profile != null) 'profile': profile?.toJsonForProtocol(),
      'goals': goals.toJson(valueToJson: (v) => v.toJsonForProtocol()),
      'skills': skills.toJson(valueToJson: (v) => v.toJsonForProtocol()),
      'evidencedSkillsCount': evidencedSkillsCount,
      'selfReportedSkillsCount': selfReportedSkillsCount,
      'recentTechnologyUpdates': recentTechnologyUpdates.toJson(
        valueToJson: (v) => v.toJsonForProtocol(),
      ),
      'upcomingOpportunities': upcomingOpportunities.toJson(
        valueToJson: (v) => v.toJsonForProtocol(),
      ),
      'activeRoadmaps': activeRoadmaps.toJson(
        valueToJson: (v) => v.toJsonForProtocol(),
      ),
      'incompleteRoadmapStepsCount': incompleteRoadmapStepsCount,
      'projects': projects.toJson(valueToJson: (v) => v.toJsonForProtocol()),
      'activeMilestones': activeMilestones.toJson(
        valueToJson: (v) => v.toJsonForProtocol(),
      ),
      'pendingEvidenceCount': pendingEvidenceCount,
      'unreadNotificationsCount': unreadNotificationsCount,
      'missingDataNotes': missingDataNotes.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _UndefinedDashboardContext$profile extends _isc.UndefinedSentinel
    implements _isdtiu16.LearnerProfile {
  const _UndefinedDashboardContext$profile();
}

class _DashboardContextImpl extends DashboardContext {
  _DashboardContextImpl({
    required DateTime generatedAt,
    _isdtiu16.LearnerProfile? profile,
    required List<_iqq4lkn6.LearningGoal> goals,
    required List<_iy9ganpg.UserSkill> skills,
    required int evidencedSkillsCount,
    required int selfReportedSkillsCount,
    required List<_ibx4vszh.TechnologyUpdate> recentTechnologyUpdates,
    required List<_if5v9xip.OpportunityItem> upcomingOpportunities,
    required List<_ik7hvxd8.LearningRoadmap> activeRoadmaps,
    required int incompleteRoadmapStepsCount,
    required List<_io7s3smg.ProjectWorkspace> projects,
    required List<_i1vnuxr5.GrowthMilestone> activeMilestones,
    required int pendingEvidenceCount,
    required int unreadNotificationsCount,
    required List<String> missingDataNotes,
  }) : super._(
         generatedAt: generatedAt,
         profile: profile,
         goals: goals,
         skills: skills,
         evidencedSkillsCount: evidencedSkillsCount,
         selfReportedSkillsCount: selfReportedSkillsCount,
         recentTechnologyUpdates: recentTechnologyUpdates,
         upcomingOpportunities: upcomingOpportunities,
         activeRoadmaps: activeRoadmaps,
         incompleteRoadmapStepsCount: incompleteRoadmapStepsCount,
         projects: projects,
         activeMilestones: activeMilestones,
         pendingEvidenceCount: pendingEvidenceCount,
         unreadNotificationsCount: unreadNotificationsCount,
         missingDataNotes: missingDataNotes,
       );

  /// Returns a shallow copy of this [DashboardContext]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  DashboardContext copyWith({
    DateTime? generatedAt,
    _isdtiu16.LearnerProfile? profile =
        const _UndefinedDashboardContext$profile(),
    List<_iqq4lkn6.LearningGoal>? goals,
    List<_iy9ganpg.UserSkill>? skills,
    int? evidencedSkillsCount,
    int? selfReportedSkillsCount,
    List<_ibx4vszh.TechnologyUpdate>? recentTechnologyUpdates,
    List<_if5v9xip.OpportunityItem>? upcomingOpportunities,
    List<_ik7hvxd8.LearningRoadmap>? activeRoadmaps,
    int? incompleteRoadmapStepsCount,
    List<_io7s3smg.ProjectWorkspace>? projects,
    List<_i1vnuxr5.GrowthMilestone>? activeMilestones,
    int? pendingEvidenceCount,
    int? unreadNotificationsCount,
    List<String>? missingDataNotes,
  }) {
    return DashboardContext(
      generatedAt: generatedAt ?? this.generatedAt,
      profile: profile is _isc.UndefinedSentinel
          ? this.profile?.copyWith()
          : profile,
      goals: goals ?? this.goals.map((e0) => e0.copyWith()).toList(),
      skills: skills ?? this.skills.map((e0) => e0.copyWith()).toList(),
      evidencedSkillsCount: evidencedSkillsCount ?? this.evidencedSkillsCount,
      selfReportedSkillsCount:
          selfReportedSkillsCount ?? this.selfReportedSkillsCount,
      recentTechnologyUpdates:
          recentTechnologyUpdates ??
          this.recentTechnologyUpdates.map((e0) => e0.copyWith()).toList(),
      upcomingOpportunities:
          upcomingOpportunities ??
          this.upcomingOpportunities.map((e0) => e0.copyWith()).toList(),
      activeRoadmaps:
          activeRoadmaps ??
          this.activeRoadmaps.map((e0) => e0.copyWith()).toList(),
      incompleteRoadmapStepsCount:
          incompleteRoadmapStepsCount ?? this.incompleteRoadmapStepsCount,
      projects: projects ?? this.projects.map((e0) => e0.copyWith()).toList(),
      activeMilestones:
          activeMilestones ??
          this.activeMilestones.map((e0) => e0.copyWith()).toList(),
      pendingEvidenceCount: pendingEvidenceCount ?? this.pendingEvidenceCount,
      unreadNotificationsCount:
          unreadNotificationsCount ?? this.unreadNotificationsCount,
      missingDataNotes:
          missingDataNotes ?? this.missingDataNotes.map((e0) => e0).toList(),
    );
  }
}
