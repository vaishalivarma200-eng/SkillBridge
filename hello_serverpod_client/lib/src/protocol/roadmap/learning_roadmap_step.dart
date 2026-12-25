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

abstract class LearningRoadmapStep
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  LearningRoadmapStep._({
    this.id,
    required this.roadmapId,
    required this.authUserId,
    required this.title,
    required this.description,
    required this.learningObjective,
    this.rationale,
    required this.stepOrder,
    _i6a1pvxp.RoadmapStepStatus? status,
    this.relatedSkillName,
    this.estimatedDuration,
    this.completionEvidence,
    this.completedAt,
    required this.createdAt,
    required this.updatedAt,
  }) : status = status ?? _i6a1pvxp.RoadmapStepStatus.pending;

  factory LearningRoadmapStep({
    int? id,
    required int roadmapId,
    required String authUserId,
    required String title,
    required String description,
    required String learningObjective,
    String? rationale,
    required int stepOrder,
    _i6a1pvxp.RoadmapStepStatus? status,
    String? relatedSkillName,
    String? estimatedDuration,
    String? completionEvidence,
    DateTime? completedAt,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _LearningRoadmapStepImpl;

  factory LearningRoadmapStep.fromJson(Map<String, dynamic> jsonSerialization) {
    return LearningRoadmapStep(
      id: jsonSerialization['id'] as int?,
      roadmapId: jsonSerialization['roadmapId'] as int,
      authUserId: jsonSerialization['authUserId'] as String,
      title: jsonSerialization['title'] as String,
      description: jsonSerialization['description'] as String,
      learningObjective: jsonSerialization['learningObjective'] as String,
      rationale: jsonSerialization['rationale'] as String?,
      stepOrder: jsonSerialization['stepOrder'] as int,
      status: jsonSerialization['status'] == null
          ? null
          : _i6a1pvxp.RoadmapStepStatus.fromJson(
              (jsonSerialization['status'] as String),
            ),
      relatedSkillName: jsonSerialization['relatedSkillName'] as String?,
      estimatedDuration: jsonSerialization['estimatedDuration'] as String?,
      completionEvidence: jsonSerialization['completionEvidence'] as String?,
      completedAt: jsonSerialization['completedAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(
              jsonSerialization['completedAt'],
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

  int roadmapId;

  String authUserId;

  String title;

  String description;

  String learningObjective;

  String? rationale;

  int stepOrder;

  _i6a1pvxp.RoadmapStepStatus status;

  String? relatedSkillName;

  String? estimatedDuration;

  String? completionEvidence;

  DateTime? completedAt;

  DateTime createdAt;

  DateTime updatedAt;

  /// Returns a shallow copy of this [LearningRoadmapStep]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  LearningRoadmapStep copyWith({
    int? id,
    int? roadmapId,
    String? authUserId,
    String? title,
    String? description,
    String? learningObjective,
    String? rationale,
    int? stepOrder,
    _i6a1pvxp.RoadmapStepStatus? status,
    String? relatedSkillName,
    String? estimatedDuration,
    String? completionEvidence,
    DateTime? completedAt = const _isc.$UndefinedDateTime(),
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'LearningRoadmapStep',
      if (id != null) 'id': id,
      'roadmapId': roadmapId,
      'authUserId': authUserId,
      'title': title,
      'description': description,
      'learningObjective': learningObjective,
      if (rationale != null) 'rationale': rationale,
      'stepOrder': stepOrder,
      'status': status.toJson(),
      if (relatedSkillName != null) 'relatedSkillName': relatedSkillName,
      if (estimatedDuration != null) 'estimatedDuration': estimatedDuration,
      if (completionEvidence != null) 'completionEvidence': completionEvidence,
      if (completedAt != null) 'completedAt': completedAt?.toJson(),
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'LearningRoadmapStep',
      if (id != null) 'id': id,
      'roadmapId': roadmapId,
      'authUserId': authUserId,
      'title': title,
      'description': description,
      'learningObjective': learningObjective,
      if (rationale != null) 'rationale': rationale,
      'stepOrder': stepOrder,
      'status': status.toJson(),
      if (relatedSkillName != null) 'relatedSkillName': relatedSkillName,
      if (estimatedDuration != null) 'estimatedDuration': estimatedDuration,
      if (completionEvidence != null) 'completionEvidence': completionEvidence,
      if (completedAt != null) 'completedAt': completedAt?.toJson(),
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

class _LearningRoadmapStepImpl extends LearningRoadmapStep {
  _LearningRoadmapStepImpl({
    int? id,
    required int roadmapId,
    required String authUserId,
    required String title,
    required String description,
    required String learningObjective,
    String? rationale,
    required int stepOrder,
    _i6a1pvxp.RoadmapStepStatus? status,
    String? relatedSkillName,
    String? estimatedDuration,
    String? completionEvidence,
    DateTime? completedAt,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) : super._(
         id: id,
         roadmapId: roadmapId,
         authUserId: authUserId,
         title: title,
         description: description,
         learningObjective: learningObjective,
         rationale: rationale,
         stepOrder: stepOrder,
         status: status,
         relatedSkillName: relatedSkillName,
         estimatedDuration: estimatedDuration,
         completionEvidence: completionEvidence,
         completedAt: completedAt,
         createdAt: createdAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [LearningRoadmapStep]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  LearningRoadmapStep copyWith({
    Object? id = _Undefined,
    int? roadmapId,
    String? authUserId,
    String? title,
    String? description,
    String? learningObjective,
    Object? rationale = _Undefined,
    int? stepOrder,
    _i6a1pvxp.RoadmapStepStatus? status,
    Object? relatedSkillName = _Undefined,
    Object? estimatedDuration = _Undefined,
    Object? completionEvidence = _Undefined,
    DateTime? completedAt = const _isc.$UndefinedDateTime(),
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return LearningRoadmapStep(
      id: id is int? ? id : this.id,
      roadmapId: roadmapId ?? this.roadmapId,
      authUserId: authUserId ?? this.authUserId,
      title: title ?? this.title,
      description: description ?? this.description,
      learningObjective: learningObjective ?? this.learningObjective,
      rationale: rationale is String? ? rationale : this.rationale,
      stepOrder: stepOrder ?? this.stepOrder,
      status: status ?? this.status,
      relatedSkillName: relatedSkillName is String?
          ? relatedSkillName
          : this.relatedSkillName,
      estimatedDuration: estimatedDuration is String?
          ? estimatedDuration
          : this.estimatedDuration,
      completionEvidence: completionEvidence is String?
          ? completionEvidence
          : this.completionEvidence,
      completedAt: completedAt is _isc.UndefinedSentinel
          ? this.completedAt
          : completedAt,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
