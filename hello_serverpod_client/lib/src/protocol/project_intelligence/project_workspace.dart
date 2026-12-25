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
import '../project_intelligence/project_stage.dart' as _ijrv8vtd;

abstract class ProjectWorkspace
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  ProjectWorkspace._({
    this.id,
    required this.authUserId,
    required this.title,
    required this.problemStatement,
    required this.targetUsers,
    required this.currentAlternatives,
    required this.proposedApproach,
    _ijrv8vtd.ProjectStage? projectStage,
    this.relatedIdeaId,
    this.relatedLearningGoalId,
    required this.createdAt,
    required this.updatedAt,
  }) : projectStage = projectStage ?? _ijrv8vtd.ProjectStage.exploration;

  factory ProjectWorkspace({
    int? id,
    required String authUserId,
    required String title,
    required String problemStatement,
    required String targetUsers,
    required String currentAlternatives,
    required String proposedApproach,
    _ijrv8vtd.ProjectStage? projectStage,
    int? relatedIdeaId,
    int? relatedLearningGoalId,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _ProjectWorkspaceImpl;

  factory ProjectWorkspace.fromJson(Map<String, dynamic> jsonSerialization) {
    return ProjectWorkspace(
      id: jsonSerialization['id'] as int?,
      authUserId: jsonSerialization['authUserId'] as String,
      title: jsonSerialization['title'] as String,
      problemStatement: jsonSerialization['problemStatement'] as String,
      targetUsers: jsonSerialization['targetUsers'] as String,
      currentAlternatives: jsonSerialization['currentAlternatives'] as String,
      proposedApproach: jsonSerialization['proposedApproach'] as String,
      projectStage: jsonSerialization['projectStage'] == null
          ? null
          : _ijrv8vtd.ProjectStage.fromJson(
              (jsonSerialization['projectStage'] as String),
            ),
      relatedIdeaId: jsonSerialization['relatedIdeaId'] as int?,
      relatedLearningGoalId: jsonSerialization['relatedLearningGoalId'] as int?,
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

  String problemStatement;

  String targetUsers;

  String currentAlternatives;

  String proposedApproach;

  _ijrv8vtd.ProjectStage projectStage;

  int? relatedIdeaId;

  int? relatedLearningGoalId;

  DateTime createdAt;

  DateTime updatedAt;

  /// Returns a shallow copy of this [ProjectWorkspace]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  ProjectWorkspace copyWith({
    int? id,
    String? authUserId,
    String? title,
    String? problemStatement,
    String? targetUsers,
    String? currentAlternatives,
    String? proposedApproach,
    _ijrv8vtd.ProjectStage? projectStage,
    int? relatedIdeaId,
    int? relatedLearningGoalId,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ProjectWorkspace',
      if (id != null) 'id': id,
      'authUserId': authUserId,
      'title': title,
      'problemStatement': problemStatement,
      'targetUsers': targetUsers,
      'currentAlternatives': currentAlternatives,
      'proposedApproach': proposedApproach,
      'projectStage': projectStage.toJson(),
      if (relatedIdeaId != null) 'relatedIdeaId': relatedIdeaId,
      if (relatedLearningGoalId != null)
        'relatedLearningGoalId': relatedLearningGoalId,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'ProjectWorkspace',
      if (id != null) 'id': id,
      'authUserId': authUserId,
      'title': title,
      'problemStatement': problemStatement,
      'targetUsers': targetUsers,
      'currentAlternatives': currentAlternatives,
      'proposedApproach': proposedApproach,
      'projectStage': projectStage.toJson(),
      if (relatedIdeaId != null) 'relatedIdeaId': relatedIdeaId,
      if (relatedLearningGoalId != null)
        'relatedLearningGoalId': relatedLearningGoalId,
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

class _ProjectWorkspaceImpl extends ProjectWorkspace {
  _ProjectWorkspaceImpl({
    int? id,
    required String authUserId,
    required String title,
    required String problemStatement,
    required String targetUsers,
    required String currentAlternatives,
    required String proposedApproach,
    _ijrv8vtd.ProjectStage? projectStage,
    int? relatedIdeaId,
    int? relatedLearningGoalId,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) : super._(
         id: id,
         authUserId: authUserId,
         title: title,
         problemStatement: problemStatement,
         targetUsers: targetUsers,
         currentAlternatives: currentAlternatives,
         proposedApproach: proposedApproach,
         projectStage: projectStage,
         relatedIdeaId: relatedIdeaId,
         relatedLearningGoalId: relatedLearningGoalId,
         createdAt: createdAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [ProjectWorkspace]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  ProjectWorkspace copyWith({
    Object? id = _Undefined,
    String? authUserId,
    String? title,
    String? problemStatement,
    String? targetUsers,
    String? currentAlternatives,
    String? proposedApproach,
    _ijrv8vtd.ProjectStage? projectStage,
    Object? relatedIdeaId = _Undefined,
    Object? relatedLearningGoalId = _Undefined,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return ProjectWorkspace(
      id: id is int? ? id : this.id,
      authUserId: authUserId ?? this.authUserId,
      title: title ?? this.title,
      problemStatement: problemStatement ?? this.problemStatement,
      targetUsers: targetUsers ?? this.targetUsers,
      currentAlternatives: currentAlternatives ?? this.currentAlternatives,
      proposedApproach: proposedApproach ?? this.proposedApproach,
      projectStage: projectStage ?? this.projectStage,
      relatedIdeaId: relatedIdeaId is int? ? relatedIdeaId : this.relatedIdeaId,
      relatedLearningGoalId: relatedLearningGoalId is int?
          ? relatedLearningGoalId
          : this.relatedLearningGoalId,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
