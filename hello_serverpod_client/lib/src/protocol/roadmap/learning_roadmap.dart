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
import '../roadmap/roadmap_status.dart' as _i0og1rcz;

abstract class LearningRoadmap
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  LearningRoadmap._({
    this.id,
    required this.authUserId,
    required this.title,
    required this.description,
    this.relatedLearningGoalId,
    _i0og1rcz.RoadmapStatus? status,
    required this.createdAt,
    required this.updatedAt,
  }) : status = status ?? _i0og1rcz.RoadmapStatus.draft;

  factory LearningRoadmap({
    int? id,
    required String authUserId,
    required String title,
    required String description,
    int? relatedLearningGoalId,
    _i0og1rcz.RoadmapStatus? status,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _LearningRoadmapImpl;

  factory LearningRoadmap.fromJson(Map<String, dynamic> jsonSerialization) {
    return LearningRoadmap(
      id: jsonSerialization['id'] as int?,
      authUserId: jsonSerialization['authUserId'] as String,
      title: jsonSerialization['title'] as String,
      description: jsonSerialization['description'] as String,
      relatedLearningGoalId: jsonSerialization['relatedLearningGoalId'] as int?,
      status: jsonSerialization['status'] == null
          ? null
          : _i0og1rcz.RoadmapStatus.fromJson(
              (jsonSerialization['status'] as String),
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

  String title;

  String description;

  int? relatedLearningGoalId;

  _i0og1rcz.RoadmapStatus status;

  DateTime createdAt;

  DateTime updatedAt;

  /// Returns a shallow copy of this [LearningRoadmap]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  LearningRoadmap copyWith({
    int? id,
    String? authUserId,
    String? title,
    String? description,
    int? relatedLearningGoalId,
    _i0og1rcz.RoadmapStatus? status,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'LearningRoadmap',
      if (id != null) 'id': id,
      'authUserId': authUserId,
      'title': title,
      'description': description,
      if (relatedLearningGoalId != null)
        'relatedLearningGoalId': relatedLearningGoalId,
      'status': status.toJson(),
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'LearningRoadmap',
      if (id != null) 'id': id,
      'authUserId': authUserId,
      'title': title,
      'description': description,
      if (relatedLearningGoalId != null)
        'relatedLearningGoalId': relatedLearningGoalId,
      'status': status.toJson(),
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

class _LearningRoadmapImpl extends LearningRoadmap {
  _LearningRoadmapImpl({
    int? id,
    required String authUserId,
    required String title,
    required String description,
    int? relatedLearningGoalId,
    _i0og1rcz.RoadmapStatus? status,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) : super._(
         id: id,
         authUserId: authUserId,
         title: title,
         description: description,
         relatedLearningGoalId: relatedLearningGoalId,
         status: status,
         createdAt: createdAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [LearningRoadmap]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  LearningRoadmap copyWith({
    Object? id = _Undefined,
    String? authUserId,
    String? title,
    String? description,
    Object? relatedLearningGoalId = _Undefined,
    _i0og1rcz.RoadmapStatus? status,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return LearningRoadmap(
      id: id is int? ? id : this.id,
      authUserId: authUserId ?? this.authUserId,
      title: title ?? this.title,
      description: description ?? this.description,
      relatedLearningGoalId: relatedLearningGoalId is int?
          ? relatedLearningGoalId
          : this.relatedLearningGoalId,
      status: status ?? this.status,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
