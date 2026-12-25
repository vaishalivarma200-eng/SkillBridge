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

abstract class RoadmapStepResource
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  RoadmapStepResource._({
    this.id,
    required this.roadmapId,
    required this.stepId,
    required this.resourceId,
    required this.authUserId,
    required this.attachedAt,
  });

  factory RoadmapStepResource({
    int? id,
    required int roadmapId,
    required int stepId,
    required int resourceId,
    required String authUserId,
    required DateTime attachedAt,
  }) = _RoadmapStepResourceImpl;

  factory RoadmapStepResource.fromJson(Map<String, dynamic> jsonSerialization) {
    return RoadmapStepResource(
      id: jsonSerialization['id'] as int?,
      roadmapId: jsonSerialization['roadmapId'] as int,
      stepId: jsonSerialization['stepId'] as int,
      resourceId: jsonSerialization['resourceId'] as int,
      authUserId: jsonSerialization['authUserId'] as String,
      attachedAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['attachedAt'],
      ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int roadmapId;

  int stepId;

  int resourceId;

  String authUserId;

  DateTime attachedAt;

  /// Returns a shallow copy of this [RoadmapStepResource]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  RoadmapStepResource copyWith({
    int? id,
    int? roadmapId,
    int? stepId,
    int? resourceId,
    String? authUserId,
    DateTime? attachedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'RoadmapStepResource',
      if (id != null) 'id': id,
      'roadmapId': roadmapId,
      'stepId': stepId,
      'resourceId': resourceId,
      'authUserId': authUserId,
      'attachedAt': attachedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'RoadmapStepResource',
      if (id != null) 'id': id,
      'roadmapId': roadmapId,
      'stepId': stepId,
      'resourceId': resourceId,
      'authUserId': authUserId,
      'attachedAt': attachedAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _RoadmapStepResourceImpl extends RoadmapStepResource {
  _RoadmapStepResourceImpl({
    int? id,
    required int roadmapId,
    required int stepId,
    required int resourceId,
    required String authUserId,
    required DateTime attachedAt,
  }) : super._(
         id: id,
         roadmapId: roadmapId,
         stepId: stepId,
         resourceId: resourceId,
         authUserId: authUserId,
         attachedAt: attachedAt,
       );

  /// Returns a shallow copy of this [RoadmapStepResource]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  RoadmapStepResource copyWith({
    Object? id = _Undefined,
    int? roadmapId,
    int? stepId,
    int? resourceId,
    String? authUserId,
    DateTime? attachedAt,
  }) {
    return RoadmapStepResource(
      id: id is int? ? id : this.id,
      roadmapId: roadmapId ?? this.roadmapId,
      stepId: stepId ?? this.stepId,
      resourceId: resourceId ?? this.resourceId,
      authUserId: authUserId ?? this.authUserId,
      attachedAt: attachedAt ?? this.attachedAt,
    );
  }
}
