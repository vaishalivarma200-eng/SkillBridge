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
import '../roadmap/roadmap_step_status.dart' as _i6a1pvxp;

abstract class RoadmapStepHistory
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  RoadmapStepHistory._({
    this.id,
    required this.roadmapId,
    required this.stepId,
    required this.authUserId,
    this.previousStatus,
    required this.newStatus,
    this.note,
    this.evidenceSnapshot,
    required this.changedAt,
  });

  factory RoadmapStepHistory({
    int? id,
    required int roadmapId,
    required int stepId,
    required String authUserId,
    _i6a1pvxp.RoadmapStepStatus? previousStatus,
    required _i6a1pvxp.RoadmapStepStatus newStatus,
    String? note,
    String? evidenceSnapshot,
    required DateTime changedAt,
  }) = _RoadmapStepHistoryImpl;

  factory RoadmapStepHistory.fromJson(Map<String, dynamic> jsonSerialization) {
    return RoadmapStepHistory(
      id: jsonSerialization['id'] as int?,
      roadmapId: jsonSerialization['roadmapId'] as int,
      stepId: jsonSerialization['stepId'] as int,
      authUserId: jsonSerialization['authUserId'] as String,
      previousStatus: jsonSerialization['previousStatus'] == null
          ? null
          : _i6a1pvxp.RoadmapStepStatus.fromJson(
              (jsonSerialization['previousStatus'] as String),
            ),
      newStatus: _i6a1pvxp.RoadmapStepStatus.fromJson(
        (jsonSerialization['newStatus'] as String),
      ),
      note: jsonSerialization['note'] as String?,
      evidenceSnapshot: jsonSerialization['evidenceSnapshot'] as String?,
      changedAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['changedAt'],
      ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int roadmapId;

  int stepId;

  String authUserId;

  _i6a1pvxp.RoadmapStepStatus? previousStatus;

  _i6a1pvxp.RoadmapStepStatus newStatus;

  String? note;

  String? evidenceSnapshot;

  DateTime changedAt;

  /// Returns a shallow copy of this [RoadmapStepHistory]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  RoadmapStepHistory copyWith({
    int? id,
    int? roadmapId,
    int? stepId,
    String? authUserId,
    _i6a1pvxp.RoadmapStepStatus? previousStatus,
    _i6a1pvxp.RoadmapStepStatus? newStatus,
    String? note,
    String? evidenceSnapshot,
    DateTime? changedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'RoadmapStepHistory',
      if (id != null) 'id': id,
      'roadmapId': roadmapId,
      'stepId': stepId,
      'authUserId': authUserId,
      if (previousStatus != null) 'previousStatus': previousStatus?.toJson(),
      'newStatus': newStatus.toJson(),
      if (note != null) 'note': note,
      if (evidenceSnapshot != null) 'evidenceSnapshot': evidenceSnapshot,
      'changedAt': changedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'RoadmapStepHistory',
      if (id != null) 'id': id,
      'roadmapId': roadmapId,
      'stepId': stepId,
      'authUserId': authUserId,
      if (previousStatus != null) 'previousStatus': previousStatus?.toJson(),
      'newStatus': newStatus.toJson(),
      if (note != null) 'note': note,
      if (evidenceSnapshot != null) 'evidenceSnapshot': evidenceSnapshot,
      'changedAt': changedAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _RoadmapStepHistoryImpl extends RoadmapStepHistory {
  _RoadmapStepHistoryImpl({
    int? id,
    required int roadmapId,
    required int stepId,
    required String authUserId,
    _i6a1pvxp.RoadmapStepStatus? previousStatus,
    required _i6a1pvxp.RoadmapStepStatus newStatus,
    String? note,
    String? evidenceSnapshot,
    required DateTime changedAt,
  }) : super._(
         id: id,
         roadmapId: roadmapId,
         stepId: stepId,
         authUserId: authUserId,
         previousStatus: previousStatus,
         newStatus: newStatus,
         note: note,
         evidenceSnapshot: evidenceSnapshot,
         changedAt: changedAt,
       );

  /// Returns a shallow copy of this [RoadmapStepHistory]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  RoadmapStepHistory copyWith({
    Object? id = _Undefined,
    int? roadmapId,
    int? stepId,
    String? authUserId,
    Object? previousStatus = _Undefined,
    _i6a1pvxp.RoadmapStepStatus? newStatus,
    Object? note = _Undefined,
    Object? evidenceSnapshot = _Undefined,
    DateTime? changedAt,
  }) {
    return RoadmapStepHistory(
      id: id is int? ? id : this.id,
      roadmapId: roadmapId ?? this.roadmapId,
      stepId: stepId ?? this.stepId,
      authUserId: authUserId ?? this.authUserId,
      previousStatus: previousStatus is _i6a1pvxp.RoadmapStepStatus?
          ? previousStatus
          : this.previousStatus,
      newStatus: newStatus ?? this.newStatus,
      note: note is String? ? note : this.note,
      evidenceSnapshot: evidenceSnapshot is String?
          ? evidenceSnapshot
          : this.evidenceSnapshot,
      changedAt: changedAt ?? this.changedAt,
    );
  }
}
