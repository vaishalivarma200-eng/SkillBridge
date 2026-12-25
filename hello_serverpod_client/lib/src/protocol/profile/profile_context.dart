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
import '../learning_goals/learning_goal.dart' as _iqq4lkn6;
import '../profile/learner_profile.dart' as _isdtiu16;
import '../profile/user_preferences.dart' as _ikb7o9gv;
import '../profile/user_skill.dart' as _iy9ganpg;

abstract class ProfileContext
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  ProfileContext._({
    required this.profile,
    required this.preferences,
    required this.skills,
    required this.goals,
  });

  factory ProfileContext({
    required _isdtiu16.LearnerProfile profile,
    required _ikb7o9gv.UserPreferences preferences,
    required List<_iy9ganpg.UserSkill> skills,
    required List<_iqq4lkn6.LearningGoal> goals,
  }) = _ProfileContextImpl;

  factory ProfileContext.fromJson(Map<String, dynamic> jsonSerialization) {
    return ProfileContext(
      profile: _irfvbxxn.Protocol().deserialize<_isdtiu16.LearnerProfile>(
        jsonSerialization['profile'],
      ),
      preferences: _irfvbxxn.Protocol().deserialize<_ikb7o9gv.UserPreferences>(
        jsonSerialization['preferences'],
      ),
      skills: _irfvbxxn.Protocol().deserialize<List<_iy9ganpg.UserSkill>>(
        jsonSerialization['skills'],
      ),
      goals: _irfvbxxn.Protocol().deserialize<List<_iqq4lkn6.LearningGoal>>(
        jsonSerialization['goals'],
      ),
    );
  }

  _isdtiu16.LearnerProfile profile;

  _ikb7o9gv.UserPreferences preferences;

  List<_iy9ganpg.UserSkill> skills;

  List<_iqq4lkn6.LearningGoal> goals;

  /// Returns a shallow copy of this [ProfileContext]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  ProfileContext copyWith({
    _isdtiu16.LearnerProfile? profile,
    _ikb7o9gv.UserPreferences? preferences,
    List<_iy9ganpg.UserSkill>? skills,
    List<_iqq4lkn6.LearningGoal>? goals,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ProfileContext',
      'profile': profile.toJson(),
      'preferences': preferences.toJson(),
      'skills': skills.toJson(valueToJson: (v) => v.toJson()),
      'goals': goals.toJson(valueToJson: (v) => v.toJson()),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'ProfileContext',
      'profile': profile.toJsonForProtocol(),
      'preferences': preferences.toJsonForProtocol(),
      'skills': skills.toJson(valueToJson: (v) => v.toJsonForProtocol()),
      'goals': goals.toJson(valueToJson: (v) => v.toJsonForProtocol()),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _ProfileContextImpl extends ProfileContext {
  _ProfileContextImpl({
    required _isdtiu16.LearnerProfile profile,
    required _ikb7o9gv.UserPreferences preferences,
    required List<_iy9ganpg.UserSkill> skills,
    required List<_iqq4lkn6.LearningGoal> goals,
  }) : super._(
         profile: profile,
         preferences: preferences,
         skills: skills,
         goals: goals,
       );

  /// Returns a shallow copy of this [ProfileContext]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  ProfileContext copyWith({
    _isdtiu16.LearnerProfile? profile,
    _ikb7o9gv.UserPreferences? preferences,
    List<_iy9ganpg.UserSkill>? skills,
    List<_iqq4lkn6.LearningGoal>? goals,
  }) {
    return ProfileContext(
      profile: profile ?? this.profile.copyWith(),
      preferences: preferences ?? this.preferences.copyWith(),
      skills: skills ?? this.skills.map((e0) => e0.copyWith()).toList(),
      goals: goals ?? this.goals.map((e0) => e0.copyWith()).toList(),
    );
  }
}
