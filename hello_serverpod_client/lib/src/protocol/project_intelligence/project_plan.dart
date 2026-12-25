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
import '../project_intelligence/project_plan_status.dart' as _ii84pth9;

abstract class ProjectPlan
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  ProjectPlan._({
    this.id,
    required this.workspaceId,
    required this.authUserId,
    required this.title,
    required this.architectureDescription,
    required this.suggestedTechnologyStack,
    required this.mvpScope,
    required this.dependencies,
    required this.risks,
    required this.validationQuestions,
    _ii84pth9.ProjectPlanStatus? status,
    required this.createdAt,
    required this.updatedAt,
  }) : status = status ?? _ii84pth9.ProjectPlanStatus.draft;

  factory ProjectPlan({
    int? id,
    required int workspaceId,
    required String authUserId,
    required String title,
    required String architectureDescription,
    required List<String> suggestedTechnologyStack,
    required String mvpScope,
    required List<String> dependencies,
    required List<String> risks,
    required List<String> validationQuestions,
    _ii84pth9.ProjectPlanStatus? status,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _ProjectPlanImpl;

  factory ProjectPlan.fromJson(Map<String, dynamic> jsonSerialization) {
    return ProjectPlan(
      id: jsonSerialization['id'] as int?,
      workspaceId: jsonSerialization['workspaceId'] as int,
      authUserId: jsonSerialization['authUserId'] as String,
      title: jsonSerialization['title'] as String,
      architectureDescription:
          jsonSerialization['architectureDescription'] as String,
      suggestedTechnologyStack: _irfvbxxn.Protocol().deserialize<List<String>>(
        jsonSerialization['suggestedTechnologyStack'],
      ),
      mvpScope: jsonSerialization['mvpScope'] as String,
      dependencies: _irfvbxxn.Protocol().deserialize<List<String>>(
        jsonSerialization['dependencies'],
      ),
      risks: _irfvbxxn.Protocol().deserialize<List<String>>(
        jsonSerialization['risks'],
      ),
      validationQuestions: _irfvbxxn.Protocol().deserialize<List<String>>(
        jsonSerialization['validationQuestions'],
      ),
      status: jsonSerialization['status'] == null
          ? null
          : _ii84pth9.ProjectPlanStatus.fromJson(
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

  int workspaceId;

  String authUserId;

  String title;

  String architectureDescription;

  List<String> suggestedTechnologyStack;

  String mvpScope;

  List<String> dependencies;

  List<String> risks;

  List<String> validationQuestions;

  _ii84pth9.ProjectPlanStatus status;

  DateTime createdAt;

  DateTime updatedAt;

  /// Returns a shallow copy of this [ProjectPlan]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  ProjectPlan copyWith({
    int? id,
    int? workspaceId,
    String? authUserId,
    String? title,
    String? architectureDescription,
    List<String>? suggestedTechnologyStack,
    String? mvpScope,
    List<String>? dependencies,
    List<String>? risks,
    List<String>? validationQuestions,
    _ii84pth9.ProjectPlanStatus? status,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ProjectPlan',
      if (id != null) 'id': id,
      'workspaceId': workspaceId,
      'authUserId': authUserId,
      'title': title,
      'architectureDescription': architectureDescription,
      'suggestedTechnologyStack': suggestedTechnologyStack.toJson(),
      'mvpScope': mvpScope,
      'dependencies': dependencies.toJson(),
      'risks': risks.toJson(),
      'validationQuestions': validationQuestions.toJson(),
      'status': status.toJson(),
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'ProjectPlan',
      if (id != null) 'id': id,
      'workspaceId': workspaceId,
      'authUserId': authUserId,
      'title': title,
      'architectureDescription': architectureDescription,
      'suggestedTechnologyStack': suggestedTechnologyStack.toJson(),
      'mvpScope': mvpScope,
      'dependencies': dependencies.toJson(),
      'risks': risks.toJson(),
      'validationQuestions': validationQuestions.toJson(),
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

class _ProjectPlanImpl extends ProjectPlan {
  _ProjectPlanImpl({
    int? id,
    required int workspaceId,
    required String authUserId,
    required String title,
    required String architectureDescription,
    required List<String> suggestedTechnologyStack,
    required String mvpScope,
    required List<String> dependencies,
    required List<String> risks,
    required List<String> validationQuestions,
    _ii84pth9.ProjectPlanStatus? status,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) : super._(
         id: id,
         workspaceId: workspaceId,
         authUserId: authUserId,
         title: title,
         architectureDescription: architectureDescription,
         suggestedTechnologyStack: suggestedTechnologyStack,
         mvpScope: mvpScope,
         dependencies: dependencies,
         risks: risks,
         validationQuestions: validationQuestions,
         status: status,
         createdAt: createdAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [ProjectPlan]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  ProjectPlan copyWith({
    Object? id = _Undefined,
    int? workspaceId,
    String? authUserId,
    String? title,
    String? architectureDescription,
    List<String>? suggestedTechnologyStack,
    String? mvpScope,
    List<String>? dependencies,
    List<String>? risks,
    List<String>? validationQuestions,
    _ii84pth9.ProjectPlanStatus? status,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return ProjectPlan(
      id: id is int? ? id : this.id,
      workspaceId: workspaceId ?? this.workspaceId,
      authUserId: authUserId ?? this.authUserId,
      title: title ?? this.title,
      architectureDescription:
          architectureDescription ?? this.architectureDescription,
      suggestedTechnologyStack:
          suggestedTechnologyStack ??
          this.suggestedTechnologyStack.map((e0) => e0).toList(),
      mvpScope: mvpScope ?? this.mvpScope,
      dependencies: dependencies ?? this.dependencies.map((e0) => e0).toList(),
      risks: risks ?? this.risks.map((e0) => e0).toList(),
      validationQuestions:
          validationQuestions ??
          this.validationQuestions.map((e0) => e0).toList(),
      status: status ?? this.status,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
