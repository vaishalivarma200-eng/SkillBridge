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
import '../profile/guidance_style_preference.dart' as _imte7gqz;
import '../profile/update_cadence_preference.dart' as _ipassysc;

abstract class UserPreferences
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  UserPreferences._({
    this.id,
    required this.profileId,
    required this.authUserId,
    required this.technologyInterests,
    required this.goalFocusPreferences,
    bool? notificationsEnabled,
    bool? importantUpdatesEnabled,
    bool? ordinaryUpdatesEnabled,
    _ipassysc.UpdateCadencePreference? updateCadence,
    _imte7gqz.GuidanceStylePreference? guidanceStyle,
    bool? proactiveSuggestionsEnabled,
    bool? challengeAssumptionsEnabled,
    required this.updatedAt,
  }) : notificationsEnabled = notificationsEnabled ?? true,
       importantUpdatesEnabled = importantUpdatesEnabled ?? true,
       ordinaryUpdatesEnabled = ordinaryUpdatesEnabled ?? true,
       updateCadence =
           updateCadence ?? _ipassysc.UpdateCadencePreference.balancedDigest,
       guidanceStyle =
           guidanceStyle ?? _imte7gqz.GuidanceStylePreference.conciseActionable,
       proactiveSuggestionsEnabled = proactiveSuggestionsEnabled ?? true,
       challengeAssumptionsEnabled = challengeAssumptionsEnabled ?? true;

  factory UserPreferences({
    int? id,
    required int profileId,
    required String authUserId,
    required List<String> technologyInterests,
    required List<String> goalFocusPreferences,
    bool? notificationsEnabled,
    bool? importantUpdatesEnabled,
    bool? ordinaryUpdatesEnabled,
    _ipassysc.UpdateCadencePreference? updateCadence,
    _imte7gqz.GuidanceStylePreference? guidanceStyle,
    bool? proactiveSuggestionsEnabled,
    bool? challengeAssumptionsEnabled,
    required DateTime updatedAt,
  }) = _UserPreferencesImpl;

  factory UserPreferences.fromJson(Map<String, dynamic> jsonSerialization) {
    return UserPreferences(
      id: jsonSerialization['id'] as int?,
      profileId: jsonSerialization['profileId'] as int,
      authUserId: jsonSerialization['authUserId'] as String,
      technologyInterests: _irfvbxxn.Protocol().deserialize<List<String>>(
        jsonSerialization['technologyInterests'],
      ),
      goalFocusPreferences: _irfvbxxn.Protocol().deserialize<List<String>>(
        jsonSerialization['goalFocusPreferences'],
      ),
      notificationsEnabled: jsonSerialization['notificationsEnabled'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(
              jsonSerialization['notificationsEnabled'],
            ),
      importantUpdatesEnabled:
          jsonSerialization['importantUpdatesEnabled'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(
              jsonSerialization['importantUpdatesEnabled'],
            ),
      ordinaryUpdatesEnabled:
          jsonSerialization['ordinaryUpdatesEnabled'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(
              jsonSerialization['ordinaryUpdatesEnabled'],
            ),
      updateCadence: jsonSerialization['updateCadence'] == null
          ? null
          : _ipassysc.UpdateCadencePreference.fromJson(
              (jsonSerialization['updateCadence'] as String),
            ),
      guidanceStyle: jsonSerialization['guidanceStyle'] == null
          ? null
          : _imte7gqz.GuidanceStylePreference.fromJson(
              (jsonSerialization['guidanceStyle'] as String),
            ),
      proactiveSuggestionsEnabled:
          jsonSerialization['proactiveSuggestionsEnabled'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(
              jsonSerialization['proactiveSuggestionsEnabled'],
            ),
      challengeAssumptionsEnabled:
          jsonSerialization['challengeAssumptionsEnabled'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(
              jsonSerialization['challengeAssumptionsEnabled'],
            ),
      updatedAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['updatedAt'],
      ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int profileId;

  String authUserId;

  List<String> technologyInterests;

  List<String> goalFocusPreferences;

  bool notificationsEnabled;

  bool importantUpdatesEnabled;

  bool ordinaryUpdatesEnabled;

  _ipassysc.UpdateCadencePreference updateCadence;

  _imte7gqz.GuidanceStylePreference guidanceStyle;

  bool proactiveSuggestionsEnabled;

  bool challengeAssumptionsEnabled;

  DateTime updatedAt;

  /// Returns a shallow copy of this [UserPreferences]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  UserPreferences copyWith({
    int? id,
    int? profileId,
    String? authUserId,
    List<String>? technologyInterests,
    List<String>? goalFocusPreferences,
    bool? notificationsEnabled,
    bool? importantUpdatesEnabled,
    bool? ordinaryUpdatesEnabled,
    _ipassysc.UpdateCadencePreference? updateCadence,
    _imte7gqz.GuidanceStylePreference? guidanceStyle,
    bool? proactiveSuggestionsEnabled,
    bool? challengeAssumptionsEnabled,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'UserPreferences',
      if (id != null) 'id': id,
      'profileId': profileId,
      'authUserId': authUserId,
      'technologyInterests': technologyInterests.toJson(),
      'goalFocusPreferences': goalFocusPreferences.toJson(),
      'notificationsEnabled': notificationsEnabled,
      'importantUpdatesEnabled': importantUpdatesEnabled,
      'ordinaryUpdatesEnabled': ordinaryUpdatesEnabled,
      'updateCadence': updateCadence.toJson(),
      'guidanceStyle': guidanceStyle.toJson(),
      'proactiveSuggestionsEnabled': proactiveSuggestionsEnabled,
      'challengeAssumptionsEnabled': challengeAssumptionsEnabled,
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'UserPreferences',
      if (id != null) 'id': id,
      'profileId': profileId,
      'authUserId': authUserId,
      'technologyInterests': technologyInterests.toJson(),
      'goalFocusPreferences': goalFocusPreferences.toJson(),
      'notificationsEnabled': notificationsEnabled,
      'importantUpdatesEnabled': importantUpdatesEnabled,
      'ordinaryUpdatesEnabled': ordinaryUpdatesEnabled,
      'updateCadence': updateCadence.toJson(),
      'guidanceStyle': guidanceStyle.toJson(),
      'proactiveSuggestionsEnabled': proactiveSuggestionsEnabled,
      'challengeAssumptionsEnabled': challengeAssumptionsEnabled,
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _UserPreferencesImpl extends UserPreferences {
  _UserPreferencesImpl({
    int? id,
    required int profileId,
    required String authUserId,
    required List<String> technologyInterests,
    required List<String> goalFocusPreferences,
    bool? notificationsEnabled,
    bool? importantUpdatesEnabled,
    bool? ordinaryUpdatesEnabled,
    _ipassysc.UpdateCadencePreference? updateCadence,
    _imte7gqz.GuidanceStylePreference? guidanceStyle,
    bool? proactiveSuggestionsEnabled,
    bool? challengeAssumptionsEnabled,
    required DateTime updatedAt,
  }) : super._(
         id: id,
         profileId: profileId,
         authUserId: authUserId,
         technologyInterests: technologyInterests,
         goalFocusPreferences: goalFocusPreferences,
         notificationsEnabled: notificationsEnabled,
         importantUpdatesEnabled: importantUpdatesEnabled,
         ordinaryUpdatesEnabled: ordinaryUpdatesEnabled,
         updateCadence: updateCadence,
         guidanceStyle: guidanceStyle,
         proactiveSuggestionsEnabled: proactiveSuggestionsEnabled,
         challengeAssumptionsEnabled: challengeAssumptionsEnabled,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [UserPreferences]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  UserPreferences copyWith({
    Object? id = _Undefined,
    int? profileId,
    String? authUserId,
    List<String>? technologyInterests,
    List<String>? goalFocusPreferences,
    bool? notificationsEnabled,
    bool? importantUpdatesEnabled,
    bool? ordinaryUpdatesEnabled,
    _ipassysc.UpdateCadencePreference? updateCadence,
    _imte7gqz.GuidanceStylePreference? guidanceStyle,
    bool? proactiveSuggestionsEnabled,
    bool? challengeAssumptionsEnabled,
    DateTime? updatedAt,
  }) {
    return UserPreferences(
      id: id is int? ? id : this.id,
      profileId: profileId ?? this.profileId,
      authUserId: authUserId ?? this.authUserId,
      technologyInterests:
          technologyInterests ??
          this.technologyInterests.map((e0) => e0).toList(),
      goalFocusPreferences:
          goalFocusPreferences ??
          this.goalFocusPreferences.map((e0) => e0).toList(),
      notificationsEnabled: notificationsEnabled ?? this.notificationsEnabled,
      importantUpdatesEnabled:
          importantUpdatesEnabled ?? this.importantUpdatesEnabled,
      ordinaryUpdatesEnabled:
          ordinaryUpdatesEnabled ?? this.ordinaryUpdatesEnabled,
      updateCadence: updateCadence ?? this.updateCadence,
      guidanceStyle: guidanceStyle ?? this.guidanceStyle,
      proactiveSuggestionsEnabled:
          proactiveSuggestionsEnabled ?? this.proactiveSuggestionsEnabled,
      challengeAssumptionsEnabled:
          challengeAssumptionsEnabled ?? this.challengeAssumptionsEnabled,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
