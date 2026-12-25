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
import '../project_intelligence/project_analysis_type.dart' as _ij1sacjg;

abstract class ProjectAnalysis
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  ProjectAnalysis._({
    this.id,
    required this.workspaceId,
    required this.authUserId,
    required this.analysisType,
    required this.findings,
    required this.assumptions,
    required this.limitations,
    required this.evidenceReferences,
    required this.createdAt,
    required this.updatedAt,
  });

  factory ProjectAnalysis({
    int? id,
    required int workspaceId,
    required String authUserId,
    required _ij1sacjg.ProjectAnalysisType analysisType,
    required String findings,
    required String assumptions,
    required String limitations,
    required List<String> evidenceReferences,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _ProjectAnalysisImpl;

  factory ProjectAnalysis.fromJson(Map<String, dynamic> jsonSerialization) {
    return ProjectAnalysis(
      id: jsonSerialization['id'] as int?,
      workspaceId: jsonSerialization['workspaceId'] as int,
      authUserId: jsonSerialization['authUserId'] as String,
      analysisType: _ij1sacjg.ProjectAnalysisType.fromJson(
        (jsonSerialization['analysisType'] as String),
      ),
      findings: jsonSerialization['findings'] as String,
      assumptions: jsonSerialization['assumptions'] as String,
      limitations: jsonSerialization['limitations'] as String,
      evidenceReferences: _irfvbxxn.Protocol().deserialize<List<String>>(
        jsonSerialization['evidenceReferences'],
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

  int workspaceId;

  String authUserId;

  _ij1sacjg.ProjectAnalysisType analysisType;

  String findings;

  String assumptions;

  String limitations;

  List<String> evidenceReferences;

  DateTime createdAt;

  DateTime updatedAt;

  /// Returns a shallow copy of this [ProjectAnalysis]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  ProjectAnalysis copyWith({
    int? id,
    int? workspaceId,
    String? authUserId,
    _ij1sacjg.ProjectAnalysisType? analysisType,
    String? findings,
    String? assumptions,
    String? limitations,
    List<String>? evidenceReferences,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ProjectAnalysis',
      if (id != null) 'id': id,
      'workspaceId': workspaceId,
      'authUserId': authUserId,
      'analysisType': analysisType.toJson(),
      'findings': findings,
      'assumptions': assumptions,
      'limitations': limitations,
      'evidenceReferences': evidenceReferences.toJson(),
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'ProjectAnalysis',
      if (id != null) 'id': id,
      'workspaceId': workspaceId,
      'authUserId': authUserId,
      'analysisType': analysisType.toJson(),
      'findings': findings,
      'assumptions': assumptions,
      'limitations': limitations,
      'evidenceReferences': evidenceReferences.toJson(),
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

class _ProjectAnalysisImpl extends ProjectAnalysis {
  _ProjectAnalysisImpl({
    int? id,
    required int workspaceId,
    required String authUserId,
    required _ij1sacjg.ProjectAnalysisType analysisType,
    required String findings,
    required String assumptions,
    required String limitations,
    required List<String> evidenceReferences,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) : super._(
         id: id,
         workspaceId: workspaceId,
         authUserId: authUserId,
         analysisType: analysisType,
         findings: findings,
         assumptions: assumptions,
         limitations: limitations,
         evidenceReferences: evidenceReferences,
         createdAt: createdAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [ProjectAnalysis]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  ProjectAnalysis copyWith({
    Object? id = _Undefined,
    int? workspaceId,
    String? authUserId,
    _ij1sacjg.ProjectAnalysisType? analysisType,
    String? findings,
    String? assumptions,
    String? limitations,
    List<String>? evidenceReferences,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return ProjectAnalysis(
      id: id is int? ? id : this.id,
      workspaceId: workspaceId ?? this.workspaceId,
      authUserId: authUserId ?? this.authUserId,
      analysisType: analysisType ?? this.analysisType,
      findings: findings ?? this.findings,
      assumptions: assumptions ?? this.assumptions,
      limitations: limitations ?? this.limitations,
      evidenceReferences:
          evidenceReferences ??
          this.evidenceReferences.map((e0) => e0).toList(),
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
