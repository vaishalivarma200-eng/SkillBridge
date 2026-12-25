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
import '../profile/experience_level.dart' as _io385a0u;

abstract class LearnerProfile
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  LearnerProfile._({
    this.id,
    required this.authUserId,
    required this.displayName,
    required this.areasOfInterest,
    required this.learningPreferences,
    _io385a0u.ExperienceLevel? experienceLevel,
    required this.preferredTechDomains,
    required this.createdAt,
    required this.updatedAt,
  }) : experienceLevel = experienceLevel ?? _io385a0u.ExperienceLevel.beginner;

  factory LearnerProfile({
    int? id,
    required String authUserId,
    required String displayName,
    required List<String> areasOfInterest,
    required List<String> learningPreferences,
    _io385a0u.ExperienceLevel? experienceLevel,
    required List<String> preferredTechDomains,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _LearnerProfileImpl;

  factory LearnerProfile.fromJson(Map<String, dynamic> jsonSerialization) {
    return LearnerProfile(
      id: jsonSerialization['id'] as int?,
      authUserId: jsonSerialization['authUserId'] as String,
      displayName: jsonSerialization['displayName'] as String,
      areasOfInterest: _irfvbxxn.Protocol().deserialize<List<String>>(
        jsonSerialization['areasOfInterest'],
      ),
      learningPreferences: _irfvbxxn.Protocol().deserialize<List<String>>(
        jsonSerialization['learningPreferences'],
      ),
      experienceLevel: jsonSerialization['experienceLevel'] == null
          ? null
          : _io385a0u.ExperienceLevel.fromJson(
              (jsonSerialization['experienceLevel'] as String),
            ),
      preferredTechDomains: _irfvbxxn.Protocol().deserialize<List<String>>(
        jsonSerialization['preferredTechDomains'],
      ),
      createdAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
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

  String authUserId;

  String displayName;

  List<String> areasOfInterest;

  List<String> learningPreferences;

  _io385a0u.ExperienceLevel experienceLevel;

  List<String> preferredTechDomains;

  DateTime createdAt;

  DateTime updatedAt;

  /// Returns a shallow copy of this [LearnerProfile]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  LearnerProfile copyWith({
    int? id,
    String? authUserId,
    String? displayName,
    List<String>? areasOfInterest,
    List<String>? learningPreferences,
    _io385a0u.ExperienceLevel? experienceLevel,
    List<String>? preferredTechDomains,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'LearnerProfile',
      if (id != null) 'id': id,
      'authUserId': authUserId,
      'displayName': displayName,
      'areasOfInterest': areasOfInterest.toJson(),
      'learningPreferences': learningPreferences.toJson(),
      'experienceLevel': experienceLevel.toJson(),
      'preferredTechDomains': preferredTechDomains.toJson(),
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'LearnerProfile',
      if (id != null) 'id': id,
      'authUserId': authUserId,
      'displayName': displayName,
      'areasOfInterest': areasOfInterest.toJson(),
      'learningPreferences': learningPreferences.toJson(),
      'experienceLevel': experienceLevel.toJson(),
      'preferredTechDomains': preferredTechDomains.toJson(),
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _LearnerProfileImpl extends LearnerProfile {
  _LearnerProfileImpl({
    int? id,
    required String authUserId,
    required String displayName,
    required List<String> areasOfInterest,
    required List<String> learningPreferences,
    _io385a0u.ExperienceLevel? experienceLevel,
    required List<String> preferredTechDomains,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) : super._(
         id: id,
         authUserId: authUserId,
         displayName: displayName,
         areasOfInterest: areasOfInterest,
         learningPreferences: learningPreferences,
         experienceLevel: experienceLevel,
         preferredTechDomains: preferredTechDomains,
         createdAt: createdAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [LearnerProfile]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  LearnerProfile copyWith({
    Object? id = _Undefined,
    String? authUserId,
    String? displayName,
    List<String>? areasOfInterest,
    List<String>? learningPreferences,
    _io385a0u.ExperienceLevel? experienceLevel,
    List<String>? preferredTechDomains,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return LearnerProfile(
      id: id is int? ? id : this.id,
      authUserId: authUserId ?? this.authUserId,
      displayName: displayName ?? this.displayName,
      areasOfInterest:
          areasOfInterest ?? this.areasOfInterest.map((e0) => e0).toList(),
      learningPreferences:
          learningPreferences ??
          this.learningPreferences.map((e0) => e0).toList(),
      experienceLevel: experienceLevel ?? this.experienceLevel,
      preferredTechDomains:
          preferredTechDomains ??
          this.preferredTechDomains.map((e0) => e0).toList(),
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
