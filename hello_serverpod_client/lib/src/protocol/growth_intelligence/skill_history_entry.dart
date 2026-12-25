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
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import '../profile/skill_verification_status.dart' as _i7p2rhcl;

abstract class SkillHistoryEntry
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  SkillHistoryEntry._({
    this.id,
    required this.authUserId,
    this.skillId,
    required this.skillNameSnapshot,
    this.previousProficiencyDescription,
    required this.newProficiencyDescription,
    this.previousVerificationStatus,
    required this.newVerificationStatus,
    this.changeNote,
    required this.recordedAt,
  });

  factory SkillHistoryEntry({
    int? id,
    required String authUserId,
    int? skillId,
    required String skillNameSnapshot,
    String? previousProficiencyDescription,
    required String newProficiencyDescription,
    _i7p2rhcl.SkillVerificationStatus? previousVerificationStatus,
    required _i7p2rhcl.SkillVerificationStatus newVerificationStatus,
    String? changeNote,
    required DateTime recordedAt,
  }) = _SkillHistoryEntryImpl;

  factory SkillHistoryEntry.fromJson(Map<String, dynamic> jsonSerialization) {
    return SkillHistoryEntry(
      id: jsonSerialization['id'] as int?,
      authUserId: jsonSerialization['authUserId'] as String,
      skillId: jsonSerialization['skillId'] as int?,
      skillNameSnapshot: jsonSerialization['skillNameSnapshot'] as String,
      previousProficiencyDescription:
          jsonSerialization['previousProficiencyDescription'] as String?,
      newProficiencyDescription:
          jsonSerialization['newProficiencyDescription'] as String,
      previousVerificationStatus:
          jsonSerialization['previousVerificationStatus'] == null
          ? null
          : _i7p2rhcl.SkillVerificationStatus.fromJson(
              (jsonSerialization['previousVerificationStatus'] as String),
            ),
      newVerificationStatus: _i7p2rhcl.SkillVerificationStatus.fromJson(
        (jsonSerialization['newVerificationStatus'] as String),
      ),
      changeNote: jsonSerialization['changeNote'] as String?,
      recordedAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['recordedAt'],
      ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  String authUserId;

  int? skillId;

  String skillNameSnapshot;

  String? previousProficiencyDescription;

  String newProficiencyDescription;

  _i7p2rhcl.SkillVerificationStatus? previousVerificationStatus;

  _i7p2rhcl.SkillVerificationStatus newVerificationStatus;

  String? changeNote;

  DateTime recordedAt;

  /// Returns a shallow copy of this [SkillHistoryEntry]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  SkillHistoryEntry copyWith({
    int? id,
    String? authUserId,
    int? skillId,
    String? skillNameSnapshot,
    String? previousProficiencyDescription,
    String? newProficiencyDescription,
    _i7p2rhcl.SkillVerificationStatus? previousVerificationStatus,
    _i7p2rhcl.SkillVerificationStatus? newVerificationStatus,
    String? changeNote,
    DateTime? recordedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'SkillHistoryEntry',
      if (id != null) 'id': id,
      'authUserId': authUserId,
      if (skillId != null) 'skillId': skillId,
      'skillNameSnapshot': skillNameSnapshot,
      if (previousProficiencyDescription != null)
        'previousProficiencyDescription': previousProficiencyDescription,
      'newProficiencyDescription': newProficiencyDescription,
      if (previousVerificationStatus != null)
        'previousVerificationStatus': previousVerificationStatus?.toJson(),
      'newVerificationStatus': newVerificationStatus.toJson(),
      if (changeNote != null) 'changeNote': changeNote,
      'recordedAt': recordedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'SkillHistoryEntry',
      if (id != null) 'id': id,
      'authUserId': authUserId,
      if (skillId != null) 'skillId': skillId,
      'skillNameSnapshot': skillNameSnapshot,
      if (previousProficiencyDescription != null)
        'previousProficiencyDescription': previousProficiencyDescription,
      'newProficiencyDescription': newProficiencyDescription,
      if (previousVerificationStatus != null)
        'previousVerificationStatus': previousVerificationStatus?.toJson(),
      'newVerificationStatus': newVerificationStatus.toJson(),
      if (changeNote != null) 'changeNote': changeNote,
      'recordedAt': recordedAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _SkillHistoryEntryImpl extends SkillHistoryEntry {
  _SkillHistoryEntryImpl({
    int? id,
    required String authUserId,
    int? skillId,
    required String skillNameSnapshot,
    String? previousProficiencyDescription,
    required String newProficiencyDescription,
    _i7p2rhcl.SkillVerificationStatus? previousVerificationStatus,
    required _i7p2rhcl.SkillVerificationStatus newVerificationStatus,
    String? changeNote,
    required DateTime recordedAt,
  }) : super._(
         id: id,
         authUserId: authUserId,
         skillId: skillId,
         skillNameSnapshot: skillNameSnapshot,
         previousProficiencyDescription: previousProficiencyDescription,
         newProficiencyDescription: newProficiencyDescription,
         previousVerificationStatus: previousVerificationStatus,
         newVerificationStatus: newVerificationStatus,
         changeNote: changeNote,
         recordedAt: recordedAt,
       );

  /// Returns a shallow copy of this [SkillHistoryEntry]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  SkillHistoryEntry copyWith({
    Object? id = _Undefined,
    String? authUserId,
    Object? skillId = _Undefined,
    String? skillNameSnapshot,
    Object? previousProficiencyDescription = _Undefined,
    String? newProficiencyDescription,
    Object? previousVerificationStatus = _Undefined,
    _i7p2rhcl.SkillVerificationStatus? newVerificationStatus,
    Object? changeNote = _Undefined,
    DateTime? recordedAt,
  }) {
    return SkillHistoryEntry(
      id: id is int? ? id : this.id,
      authUserId: authUserId ?? this.authUserId,
      skillId: skillId is int? ? skillId : this.skillId,
      skillNameSnapshot: skillNameSnapshot ?? this.skillNameSnapshot,
      previousProficiencyDescription: previousProficiencyDescription is String?
          ? previousProficiencyDescription
          : this.previousProficiencyDescription,
      newProficiencyDescription:
          newProficiencyDescription ?? this.newProficiencyDescription,
      previousVerificationStatus:
          previousVerificationStatus is _i7p2rhcl.SkillVerificationStatus?
          ? previousVerificationStatus
          : this.previousVerificationStatus,
      newVerificationStatus:
          newVerificationStatus ?? this.newVerificationStatus,
      changeNote: changeNote is String? ? changeNote : this.changeNote,
      recordedAt: recordedAt ?? this.recordedAt,
    );
  }
}
