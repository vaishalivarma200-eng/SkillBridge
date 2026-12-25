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
import '../roadmap/learning_roadmap.dart' as _ik7hvxd8;
import '../roadmap/learning_roadmap_step.dart' as _iaft2u7m;
import '../roadmap/roadmap_step_history.dart' as _ie9vfoe2;

abstract class RoadmapDetail
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  RoadmapDetail._({
    required this.roadmap,
    required this.steps,
    required this.history,
  });

  factory RoadmapDetail({
    required _ik7hvxd8.LearningRoadmap roadmap,
    required List<_iaft2u7m.LearningRoadmapStep> steps,
    required List<_ie9vfoe2.RoadmapStepHistory> history,
  }) = _RoadmapDetailImpl;

  factory RoadmapDetail.fromJson(Map<String, dynamic> jsonSerialization) {
    return RoadmapDetail(
      roadmap: _irfvbxxn.Protocol().deserialize<_ik7hvxd8.LearningRoadmap>(
        jsonSerialization['roadmap'],
      ),
      steps: _irfvbxxn.Protocol()
          .deserialize<List<_iaft2u7m.LearningRoadmapStep>>(
            jsonSerialization['steps'],
          ),
      history: _irfvbxxn.Protocol()
          .deserialize<List<_ie9vfoe2.RoadmapStepHistory>>(
            jsonSerialization['history'],
          ),
    );
  }

  _ik7hvxd8.LearningRoadmap roadmap;

  List<_iaft2u7m.LearningRoadmapStep> steps;

  List<_ie9vfoe2.RoadmapStepHistory> history;

  /// Returns a shallow copy of this [RoadmapDetail]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  RoadmapDetail copyWith({
    _ik7hvxd8.LearningRoadmap? roadmap,
    List<_iaft2u7m.LearningRoadmapStep>? steps,
    List<_ie9vfoe2.RoadmapStepHistory>? history,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'RoadmapDetail',
      'roadmap': roadmap.toJson(),
      'steps': steps.toJson(valueToJson: (v) => v.toJson()),
      'history': history.toJson(valueToJson: (v) => v.toJson()),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'RoadmapDetail',
      'roadmap': roadmap.toJsonForProtocol(),
      'steps': steps.toJson(valueToJson: (v) => v.toJsonForProtocol()),
      'history': history.toJson(valueToJson: (v) => v.toJsonForProtocol()),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _RoadmapDetailImpl extends RoadmapDetail {
  _RoadmapDetailImpl({
    required _ik7hvxd8.LearningRoadmap roadmap,
    required List<_iaft2u7m.LearningRoadmapStep> steps,
    required List<_ie9vfoe2.RoadmapStepHistory> history,
  }) : super._(
         roadmap: roadmap,
         steps: steps,
         history: history,
       );

  /// Returns a shallow copy of this [RoadmapDetail]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  RoadmapDetail copyWith({
    _ik7hvxd8.LearningRoadmap? roadmap,
    List<_iaft2u7m.LearningRoadmapStep>? steps,
    List<_ie9vfoe2.RoadmapStepHistory>? history,
  }) {
    return RoadmapDetail(
      roadmap: roadmap ?? this.roadmap.copyWith(),
      steps: steps ?? this.steps.map((e0) => e0.copyWith()).toList(),
      history: history ?? this.history.map((e0) => e0.copyWith()).toList(),
    );
  }
}
