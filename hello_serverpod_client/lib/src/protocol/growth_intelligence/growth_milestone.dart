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
import '../growth_intelligence/growth_milestone_status.dart' as _itnuvvgz;

abstract class GrowthMilestone
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  GrowthMilestone._({
    this.id,
    required this.authUserId,
    required this.title,
    required this.description,
    this.targetDate,
    this.achievedAt,
    _itnuvvgz.GrowthMilestoneStatus? status,
    this.relatedLearningGoalId,
    this.relatedRoadmapStepId,
    this.relatedProjectWorkspaceId,
    this.reflectionNote,
    required this.createdAt,
    required this.updatedAt,
  }) : status = status ?? _itnuvvgz.GrowthMilestoneStatus.planned;

  factory GrowthMilestone({
    int? id,
    required String authUserId,
    required String title,
    required String description,
    DateTime? targetDate,
    DateTime? achievedAt,
    _itnuvvgz.GrowthMilestoneStatus? status,
    int? relatedLearningGoalId,
    int? relatedRoadmapStepId,
    int? relatedProjectWorkspaceId,
    String? reflectionNote,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _GrowthMilestoneImpl;

  factory GrowthMilestone.fromJson(Map<String, dynamic> jsonSerialization) {
    return GrowthMilestone(
      id: jsonSerialization['id'] as int?,
      authUserId: jsonSerialization['authUserId'] as String,
      title: jsonSerialization['title'] as String,
      description: jsonSerialization['description'] as String,
      targetDate: jsonSerialization['targetDate'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(
              jsonSerialization['targetDate'],
            ),
      achievedAt: jsonSerialization['achievedAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(
              jsonSerialization['achievedAt'],
            ),
      status: jsonSerialization['status'] == null
          ? null
          : _itnuvvgz.GrowthMilestoneStatus.fromJson(
              (jsonSerialization['status'] as String),
            ),
      relatedLearningGoalId: jsonSerialization['relatedLearningGoalId'] as int?,
      relatedRoadmapStepId: jsonSerialization['relatedRoadmapStepId'] as int?,
      relatedProjectWorkspaceId:
          jsonSerialization['relatedProjectWorkspaceId'] as int?,
      reflectionNote: jsonSerialization['reflectionNote'] as String?,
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

  DateTime? targetDate;

  DateTime? achievedAt;

  _itnuvvgz.GrowthMilestoneStatus status;

  int? relatedLearningGoalId;

  int? relatedRoadmapStepId;

  int? relatedProjectWorkspaceId;

  String? reflectionNote;

  DateTime createdAt;

  DateTime updatedAt;

  /// Returns a shallow copy of this [GrowthMilestone]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  GrowthMilestone copyWith({
    int? id,
    String? authUserId,
    String? title,
    String? description,
    DateTime? targetDate = const _isc.$UndefinedDateTime(),
    DateTime? achievedAt = const _isc.$UndefinedDateTime(),
    _itnuvvgz.GrowthMilestoneStatus? status,
    int? relatedLearningGoalId,
    int? relatedRoadmapStepId,
    int? relatedProjectWorkspaceId,
    String? reflectionNote,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'GrowthMilestone',
      if (id != null) 'id': id,
      'authUserId': authUserId,
      'title': title,
      'description': description,
      if (targetDate != null) 'targetDate': targetDate?.toJson(),
      if (achievedAt != null) 'achievedAt': achievedAt?.toJson(),
      'status': status.toJson(),
      if (relatedLearningGoalId != null)
        'relatedLearningGoalId': relatedLearningGoalId,
      if (relatedRoadmapStepId != null)
        'relatedRoadmapStepId': relatedRoadmapStepId,
      if (relatedProjectWorkspaceId != null)
        'relatedProjectWorkspaceId': relatedProjectWorkspaceId,
      if (reflectionNote != null) 'reflectionNote': reflectionNote,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'GrowthMilestone',
      if (id != null) 'id': id,
      'authUserId': authUserId,
      'title': title,
      'description': description,
      if (targetDate != null) 'targetDate': targetDate?.toJson(),
      if (achievedAt != null) 'achievedAt': achievedAt?.toJson(),
      'status': status.toJson(),
      if (relatedLearningGoalId != null)
        'relatedLearningGoalId': relatedLearningGoalId,
      if (relatedRoadmapStepId != null)
        'relatedRoadmapStepId': relatedRoadmapStepId,
      if (relatedProjectWorkspaceId != null)
        'relatedProjectWorkspaceId': relatedProjectWorkspaceId,
      if (reflectionNote != null) 'reflectionNote': reflectionNote,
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

class _GrowthMilestoneImpl extends GrowthMilestone {
  _GrowthMilestoneImpl({
    int? id,
    required String authUserId,
    required String title,
    required String description,
    DateTime? targetDate,
    DateTime? achievedAt,
    _itnuvvgz.GrowthMilestoneStatus? status,
    int? relatedLearningGoalId,
    int? relatedRoadmapStepId,
    int? relatedProjectWorkspaceId,
    String? reflectionNote,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) : super._(
         id: id,
         authUserId: authUserId,
         title: title,
         description: description,
         targetDate: targetDate,
         achievedAt: achievedAt,
         status: status,
         relatedLearningGoalId: relatedLearningGoalId,
         relatedRoadmapStepId: relatedRoadmapStepId,
         relatedProjectWorkspaceId: relatedProjectWorkspaceId,
         reflectionNote: reflectionNote,
         createdAt: createdAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [GrowthMilestone]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  GrowthMilestone copyWith({
    Object? id = _Undefined,
    String? authUserId,
    String? title,
    String? description,
    DateTime? targetDate = const _isc.$UndefinedDateTime(),
    DateTime? achievedAt = const _isc.$UndefinedDateTime(),
    _itnuvvgz.GrowthMilestoneStatus? status,
    Object? relatedLearningGoalId = _Undefined,
    Object? relatedRoadmapStepId = _Undefined,
    Object? relatedProjectWorkspaceId = _Undefined,
    Object? reflectionNote = _Undefined,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return GrowthMilestone(
      id: id is int? ? id : this.id,
      authUserId: authUserId ?? this.authUserId,
      title: title ?? this.title,
      description: description ?? this.description,
      targetDate: targetDate is _isc.UndefinedSentinel
          ? this.targetDate
          : targetDate,
      achievedAt: achievedAt is _isc.UndefinedSentinel
          ? this.achievedAt
          : achievedAt,
      status: status ?? this.status,
      relatedLearningGoalId: relatedLearningGoalId is int?
          ? relatedLearningGoalId
          : this.relatedLearningGoalId,
      relatedRoadmapStepId: relatedRoadmapStepId is int?
          ? relatedRoadmapStepId
          : this.relatedRoadmapStepId,
      relatedProjectWorkspaceId: relatedProjectWorkspaceId is int?
          ? relatedProjectWorkspaceId
          : this.relatedProjectWorkspaceId,
      reflectionNote: reflectionNote is String?
          ? reflectionNote
          : this.reflectionNote,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
