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
import '../growth_intelligence/growth_evidence_event_type.dart' as _ioqo5go5;
import '../profile/skill_verification_status.dart' as _i7p2rhcl;

abstract class GrowthEvidenceAudit
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  GrowthEvidenceAudit._({
    this.id,
    required this.authUserId,
    required this.evidenceId,
    required this.eventType,
    this.previousStatus,
    required this.newStatus,
    this.note,
    this.referenceSnapshot,
    required this.recordedAt,
  });

  factory GrowthEvidenceAudit({
    int? id,
    required String authUserId,
    required int evidenceId,
    required _ioqo5go5.GrowthEvidenceEventType eventType,
    _i7p2rhcl.SkillVerificationStatus? previousStatus,
    required _i7p2rhcl.SkillVerificationStatus newStatus,
    String? note,
    String? referenceSnapshot,
    required DateTime recordedAt,
  }) = _GrowthEvidenceAuditImpl;

  factory GrowthEvidenceAudit.fromJson(Map<String, dynamic> jsonSerialization) {
    return GrowthEvidenceAudit(
      id: jsonSerialization['id'] as int?,
      authUserId: jsonSerialization['authUserId'] as String,
      evidenceId: jsonSerialization['evidenceId'] as int,
      eventType: _ioqo5go5.GrowthEvidenceEventType.fromJson(
        (jsonSerialization['eventType'] as String),
      ),
      previousStatus: jsonSerialization['previousStatus'] == null
          ? null
          : _i7p2rhcl.SkillVerificationStatus.fromJson(
              (jsonSerialization['previousStatus'] as String),
            ),
      newStatus: _i7p2rhcl.SkillVerificationStatus.fromJson(
        (jsonSerialization['newStatus'] as String),
      ),
      note: jsonSerialization['note'] as String?,
      referenceSnapshot: jsonSerialization['referenceSnapshot'] as String?,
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

  int evidenceId;

  _ioqo5go5.GrowthEvidenceEventType eventType;

  _i7p2rhcl.SkillVerificationStatus? previousStatus;

  _i7p2rhcl.SkillVerificationStatus newStatus;

  String? note;

  String? referenceSnapshot;

  DateTime recordedAt;

  /// Returns a shallow copy of this [GrowthEvidenceAudit]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  GrowthEvidenceAudit copyWith({
    int? id,
    String? authUserId,
    int? evidenceId,
    _ioqo5go5.GrowthEvidenceEventType? eventType,
    _i7p2rhcl.SkillVerificationStatus? previousStatus,
    _i7p2rhcl.SkillVerificationStatus? newStatus,
    String? note,
    String? referenceSnapshot,
    DateTime? recordedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'GrowthEvidenceAudit',
      if (id != null) 'id': id,
      'authUserId': authUserId,
      'evidenceId': evidenceId,
      'eventType': eventType.toJson(),
      if (previousStatus != null) 'previousStatus': previousStatus?.toJson(),
      'newStatus': newStatus.toJson(),
      if (note != null) 'note': note,
      if (referenceSnapshot != null) 'referenceSnapshot': referenceSnapshot,
      'recordedAt': recordedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'GrowthEvidenceAudit',
      if (id != null) 'id': id,
      'authUserId': authUserId,
      'evidenceId': evidenceId,
      'eventType': eventType.toJson(),
      if (previousStatus != null) 'previousStatus': previousStatus?.toJson(),
      'newStatus': newStatus.toJson(),
      if (note != null) 'note': note,
      if (referenceSnapshot != null) 'referenceSnapshot': referenceSnapshot,
      'recordedAt': recordedAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _GrowthEvidenceAuditImpl extends GrowthEvidenceAudit {
  _GrowthEvidenceAuditImpl({
    int? id,
    required String authUserId,
    required int evidenceId,
    required _ioqo5go5.GrowthEvidenceEventType eventType,
    _i7p2rhcl.SkillVerificationStatus? previousStatus,
    required _i7p2rhcl.SkillVerificationStatus newStatus,
    String? note,
    String? referenceSnapshot,
    required DateTime recordedAt,
  }) : super._(
         id: id,
         authUserId: authUserId,
         evidenceId: evidenceId,
         eventType: eventType,
         previousStatus: previousStatus,
         newStatus: newStatus,
         note: note,
         referenceSnapshot: referenceSnapshot,
         recordedAt: recordedAt,
       );

  /// Returns a shallow copy of this [GrowthEvidenceAudit]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  GrowthEvidenceAudit copyWith({
    Object? id = _Undefined,
    String? authUserId,
    int? evidenceId,
    _ioqo5go5.GrowthEvidenceEventType? eventType,
    Object? previousStatus = _Undefined,
    _i7p2rhcl.SkillVerificationStatus? newStatus,
    Object? note = _Undefined,
    Object? referenceSnapshot = _Undefined,
    DateTime? recordedAt,
  }) {
    return GrowthEvidenceAudit(
      id: id is int? ? id : this.id,
      authUserId: authUserId ?? this.authUserId,
      evidenceId: evidenceId ?? this.evidenceId,
      eventType: eventType ?? this.eventType,
      previousStatus: previousStatus is _i7p2rhcl.SkillVerificationStatus?
          ? previousStatus
          : this.previousStatus,
      newStatus: newStatus ?? this.newStatus,
      note: note is String? ? note : this.note,
      referenceSnapshot: referenceSnapshot is String?
          ? referenceSnapshot
          : this.referenceSnapshot,
      recordedAt: recordedAt ?? this.recordedAt,
    );
  }
}
