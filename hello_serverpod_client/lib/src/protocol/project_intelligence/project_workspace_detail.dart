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
import '../project_intelligence/project_analysis.dart' as _i8k62wqj;
import '../project_intelligence/project_plan.dart' as _i6iah854;
import '../project_intelligence/project_workspace.dart' as _io7s3smg;

abstract class ProjectWorkspaceDetail
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  ProjectWorkspaceDetail._({
    required this.workspace,
    required this.analyses,
    required this.plans,
  });

  factory ProjectWorkspaceDetail({
    required _io7s3smg.ProjectWorkspace workspace,
    required List<_i8k62wqj.ProjectAnalysis> analyses,
    required List<_i6iah854.ProjectPlan> plans,
  }) = _ProjectWorkspaceDetailImpl;

  factory ProjectWorkspaceDetail.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return ProjectWorkspaceDetail(
      workspace: _irfvbxxn.Protocol().deserialize<_io7s3smg.ProjectWorkspace>(
        jsonSerialization['workspace'],
      ),
      analyses: _irfvbxxn.Protocol()
          .deserialize<List<_i8k62wqj.ProjectAnalysis>>(
            jsonSerialization['analyses'],
          ),
      plans: _irfvbxxn.Protocol().deserialize<List<_i6iah854.ProjectPlan>>(
        jsonSerialization['plans'],
      ),
    );
  }

  _io7s3smg.ProjectWorkspace workspace;

  List<_i8k62wqj.ProjectAnalysis> analyses;

  List<_i6iah854.ProjectPlan> plans;

  /// Returns a shallow copy of this [ProjectWorkspaceDetail]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  ProjectWorkspaceDetail copyWith({
    _io7s3smg.ProjectWorkspace? workspace,
    List<_i8k62wqj.ProjectAnalysis>? analyses,
    List<_i6iah854.ProjectPlan>? plans,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ProjectWorkspaceDetail',
      'workspace': workspace.toJson(),
      'analyses': analyses.toJson(valueToJson: (v) => v.toJson()),
      'plans': plans.toJson(valueToJson: (v) => v.toJson()),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'ProjectWorkspaceDetail',
      'workspace': workspace.toJsonForProtocol(),
      'analyses': analyses.toJson(valueToJson: (v) => v.toJsonForProtocol()),
      'plans': plans.toJson(valueToJson: (v) => v.toJsonForProtocol()),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _ProjectWorkspaceDetailImpl extends ProjectWorkspaceDetail {
  _ProjectWorkspaceDetailImpl({
    required _io7s3smg.ProjectWorkspace workspace,
    required List<_i8k62wqj.ProjectAnalysis> analyses,
    required List<_i6iah854.ProjectPlan> plans,
  }) : super._(
         workspace: workspace,
         analyses: analyses,
         plans: plans,
       );

  /// Returns a shallow copy of this [ProjectWorkspaceDetail]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  ProjectWorkspaceDetail copyWith({
    _io7s3smg.ProjectWorkspace? workspace,
    List<_i8k62wqj.ProjectAnalysis>? analyses,
    List<_i6iah854.ProjectPlan>? plans,
  }) {
    return ProjectWorkspaceDetail(
      workspace: workspace ?? this.workspace.copyWith(),
      analyses: analyses ?? this.analyses.map((e0) => e0.copyWith()).toList(),
      plans: plans ?? this.plans.map((e0) => e0.copyWith()).toList(),
    );
  }
}
