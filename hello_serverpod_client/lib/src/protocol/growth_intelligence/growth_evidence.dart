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
import '../profile/skill_evidence_type.dart' as _imjhsfbh;
import '../profile/skill_verification_status.dart' as _i7p2rhcl;

abstract class GrowthEvidence
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  GrowthEvidence._({
    this.id,
    required this.authUserId,
    required this.title,
    required this.description,
    required this.evidenceType,
    this.evidenceReference,
    _i7p2rhcl.SkillVerificationStatus? verificationStatus,
    this.userFeedbackNote,
    this.relatedSkillId,
    this.relatedLearningGoalId,
    this.relatedRoadmapStepId,
    this.relatedProjectWorkspaceId,
    this.relatedMilestoneId,
    required this.submittedAt,
    required this.updatedAt,
  }) : verificationStatus =
           verificationStatus ?? _i7p2rhcl.SkillVerificationStatus.selfReported;

  factory GrowthEvidence({
    int? id,
    required String authUserId,
    required String title,
    required String description,
    required _imjhsfbh.SkillEvidenceType evidenceType,
    String? evidenceReference,
    _i7p2rhcl.SkillVerificationStatus? verificationStatus,
    String? userFeedbackNote,
    int? relatedSkillId,
    int? relatedLearningGoalId,
    int? relatedRoadmapStepId,
    int? relatedProjectWorkspaceId,
    int? relatedMilestoneId,
    required DateTime submittedAt,
    required DateTime updatedAt,
  }) = _GrowthEvidenceImpl;

  factory GrowthEvidence.fromJson(Map<String, dynamic> jsonSerialization) {
    return GrowthEvidence(
      id: jsonSerialization['id'] as int?,
      authUserId: jsonSerialization['authUserId'] as String,
      title: jsonSerialization['title'] as String,
      description: jsonSerialization['description'] as String,
      evidenceType: _imjhsfbh.SkillEvidenceType.fromJson(
        (jsonSerialization['evidenceType'] as String),
      ),
      evidenceReference: jsonSerialization['evidenceReference'] as String?,
      verificationStatus: jsonSerialization['verificationStatus'] == null
          ? null
          : _i7p2rhcl.SkillVerificationStatus.fromJson(
              (jsonSerialization['verificationStatus'] as String),
            ),
      userFeedbackNote: jsonSerialization['userFeedbackNote'] as String?,
      relatedSkillId: jsonSerialization['relatedSkillId'] as int?,
      relatedLearningGoalId: jsonSerialization['relatedLearningGoalId'] as int?,
      relatedRoadmapStepId: jsonSerialization['relatedRoadmapStepId'] as int?,
      relatedProjectWorkspaceId:
          jsonSerialization['relatedProjectWorkspaceId'] as int?,
      relatedMilestoneId: jsonSerialization['relatedMilestoneId'] as int?,
      submittedAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['submittedAt'],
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

  _imjhsfbh.SkillEvidenceType evidenceType;

  String? evidenceReference;

  _i7p2rhcl.SkillVerificationStatus verificationStatus;

  String? userFeedbackNote;

  int? relatedSkillId;

  int? relatedLearningGoalId;

  int? relatedRoadmapStepId;

  int? relatedProjectWorkspaceId;

  int? relatedMilestoneId;

  DateTime submittedAt;

  DateTime updatedAt;

  /// Returns a shallow copy of this [GrowthEvidence]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  GrowthEvidence copyWith({
    int? id,
    String? authUserId,
    String? title,
    String? description,
    _imjhsfbh.SkillEvidenceType? evidenceType,
    String? evidenceReference,
    _i7p2rhcl.SkillVerificationStatus? verificationStatus,
    String? userFeedbackNote,
    int? relatedSkillId,
    int? relatedLearningGoalId,
    int? relatedRoadmapStepId,
    int? relatedProjectWorkspaceId,
    int? relatedMilestoneId,
    DateTime? submittedAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'GrowthEvidence',
      if (id != null) 'id': id,
      'authUserId': authUserId,
      'title': title,
      'description': description,
      'evidenceType': evidenceType.toJson(),
      if (evidenceReference != null) 'evidenceReference': evidenceReference,
      'verificationStatus': verificationStatus.toJson(),
      if (userFeedbackNote != null) 'userFeedbackNote': userFeedbackNote,
      if (relatedSkillId != null) 'relatedSkillId': relatedSkillId,
      if (relatedLearningGoalId != null)
        'relatedLearningGoalId': relatedLearningGoalId,
      if (relatedRoadmapStepId != null)
        'relatedRoadmapStepId': relatedRoadmapStepId,
      if (relatedProjectWorkspaceId != null)
        'relatedProjectWorkspaceId': relatedProjectWorkspaceId,
      if (relatedMilestoneId != null) 'relatedMilestoneId': relatedMilestoneId,
      'submittedAt': submittedAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'GrowthEvidence',
      if (id != null) 'id': id,
      'authUserId': authUserId,
      'title': title,
      'description': description,
      'evidenceType': evidenceType.toJson(),
      if (evidenceReference != null) 'evidenceReference': evidenceReference,
      'verificationStatus': verificationStatus.toJson(),
      if (userFeedbackNote != null) 'userFeedbackNote': userFeedbackNote,
      if (relatedSkillId != null) 'relatedSkillId': relatedSkillId,
      if (relatedLearningGoalId != null)
        'relatedLearningGoalId': relatedLearningGoalId,
      if (relatedRoadmapStepId != null)
        'relatedRoadmapStepId': relatedRoadmapStepId,
      if (relatedProjectWorkspaceId != null)
        'relatedProjectWorkspaceId': relatedProjectWorkspaceId,
      if (relatedMilestoneId != null) 'relatedMilestoneId': relatedMilestoneId,
      'submittedAt': submittedAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _GrowthEvidenceImpl extends GrowthEvidence {
  _GrowthEvidenceImpl({
    int? id,
    required String authUserId,
    required String title,
    required String description,
    required _imjhsfbh.SkillEvidenceType evidenceType,
    String? evidenceReference,
    _i7p2rhcl.SkillVerificationStatus? verificationStatus,
    String? userFeedbackNote,
    int? relatedSkillId,
    int? relatedLearningGoalId,
    int? relatedRoadmapStepId,
    int? relatedProjectWorkspaceId,
    int? relatedMilestoneId,
    required DateTime submittedAt,
    required DateTime updatedAt,
  }) : super._(
         id: id,
         authUserId: authUserId,
         title: title,
         description: description,
         evidenceType: evidenceType,
         evidenceReference: evidenceReference,
         verificationStatus: verificationStatus,
         userFeedbackNote: userFeedbackNote,
         relatedSkillId: relatedSkillId,
         relatedLearningGoalId: relatedLearningGoalId,
         relatedRoadmapStepId: relatedRoadmapStepId,
         relatedProjectWorkspaceId: relatedProjectWorkspaceId,
         relatedMilestoneId: relatedMilestoneId,
         submittedAt: submittedAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [GrowthEvidence]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  GrowthEvidence copyWith({
    Object? id = _Undefined,
    String? authUserId,
    String? title,
    String? description,
    _imjhsfbh.SkillEvidenceType? evidenceType,
    Object? evidenceReference = _Undefined,
    _i7p2rhcl.SkillVerificationStatus? verificationStatus,
    Object? userFeedbackNote = _Undefined,
    Object? relatedSkillId = _Undefined,
    Object? relatedLearningGoalId = _Undefined,
    Object? relatedRoadmapStepId = _Undefined,
    Object? relatedProjectWorkspaceId = _Undefined,
    Object? relatedMilestoneId = _Undefined,
    DateTime? submittedAt,
    DateTime? updatedAt,
  }) {
    return GrowthEvidence(
      id: id is int? ? id : this.id,
      authUserId: authUserId ?? this.authUserId,
      title: title ?? this.title,
      description: description ?? this.description,
      evidenceType: evidenceType ?? this.evidenceType,
      evidenceReference: evidenceReference is String?
          ? evidenceReference
          : this.evidenceReference,
      verificationStatus: verificationStatus ?? this.verificationStatus,
      userFeedbackNote: userFeedbackNote is String?
          ? userFeedbackNote
          : this.userFeedbackNote,
      relatedSkillId: relatedSkillId is int?
          ? relatedSkillId
          : this.relatedSkillId,
      relatedLearningGoalId: relatedLearningGoalId is int?
          ? relatedLearningGoalId
          : this.relatedLearningGoalId,
      relatedRoadmapStepId: relatedRoadmapStepId is int?
          ? relatedRoadmapStepId
          : this.relatedRoadmapStepId,
      relatedProjectWorkspaceId: relatedProjectWorkspaceId is int?
          ? relatedProjectWorkspaceId
          : this.relatedProjectWorkspaceId,
      relatedMilestoneId: relatedMilestoneId is int?
          ? relatedMilestoneId
          : this.relatedMilestoneId,
      submittedAt: submittedAt ?? this.submittedAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
