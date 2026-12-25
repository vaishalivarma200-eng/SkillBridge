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
import '../growth_intelligence/growth_evidence.dart' as _i6ybk7vy;
import '../growth_intelligence/growth_milestone.dart' as _i1vnuxr5;
import '../growth_intelligence/skill_history_entry.dart' as _io3rny0h;

abstract class GrowthSummary
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  GrowthSummary._({
    required this.milestones,
    required this.evidence,
    required this.skillHistory,
    required this.gapObservations,
    required this.suggestedImprovements,
    required this.missingInformationNotes,
  });

  factory GrowthSummary({
    required List<_i1vnuxr5.GrowthMilestone> milestones,
    required List<_i6ybk7vy.GrowthEvidence> evidence,
    required List<_io3rny0h.SkillHistoryEntry> skillHistory,
    required List<String> gapObservations,
    required List<String> suggestedImprovements,
    required List<String> missingInformationNotes,
  }) = _GrowthSummaryImpl;

  factory GrowthSummary.fromJson(Map<String, dynamic> jsonSerialization) {
    return GrowthSummary(
      milestones: _irfvbxxn.Protocol()
          .deserialize<List<_i1vnuxr5.GrowthMilestone>>(
            jsonSerialization['milestones'],
          ),
      evidence: _irfvbxxn.Protocol()
          .deserialize<List<_i6ybk7vy.GrowthEvidence>>(
            jsonSerialization['evidence'],
          ),
      skillHistory: _irfvbxxn.Protocol()
          .deserialize<List<_io3rny0h.SkillHistoryEntry>>(
            jsonSerialization['skillHistory'],
          ),
      gapObservations: _irfvbxxn.Protocol().deserialize<List<String>>(
        jsonSerialization['gapObservations'],
      ),
      suggestedImprovements: _irfvbxxn.Protocol().deserialize<List<String>>(
        jsonSerialization['suggestedImprovements'],
      ),
      missingInformationNotes: _irfvbxxn.Protocol().deserialize<List<String>>(
        jsonSerialization['missingInformationNotes'],
      ),
    );
  }

  List<_i1vnuxr5.GrowthMilestone> milestones;

  List<_i6ybk7vy.GrowthEvidence> evidence;

  List<_io3rny0h.SkillHistoryEntry> skillHistory;

  List<String> gapObservations;

  List<String> suggestedImprovements;

  List<String> missingInformationNotes;

  /// Returns a shallow copy of this [GrowthSummary]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  GrowthSummary copyWith({
    List<_i1vnuxr5.GrowthMilestone>? milestones,
    List<_i6ybk7vy.GrowthEvidence>? evidence,
    List<_io3rny0h.SkillHistoryEntry>? skillHistory,
    List<String>? gapObservations,
    List<String>? suggestedImprovements,
    List<String>? missingInformationNotes,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'GrowthSummary',
      'milestones': milestones.toJson(valueToJson: (v) => v.toJson()),
      'evidence': evidence.toJson(valueToJson: (v) => v.toJson()),
      'skillHistory': skillHistory.toJson(valueToJson: (v) => v.toJson()),
      'gapObservations': gapObservations.toJson(),
      'suggestedImprovements': suggestedImprovements.toJson(),
      'missingInformationNotes': missingInformationNotes.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'GrowthSummary',
      'milestones': milestones.toJson(
        valueToJson: (v) => v.toJsonForProtocol(),
      ),
      'evidence': evidence.toJson(valueToJson: (v) => v.toJsonForProtocol()),
      'skillHistory': skillHistory.toJson(
        valueToJson: (v) => v.toJsonForProtocol(),
      ),
      'gapObservations': gapObservations.toJson(),
      'suggestedImprovements': suggestedImprovements.toJson(),
      'missingInformationNotes': missingInformationNotes.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _GrowthSummaryImpl extends GrowthSummary {
  _GrowthSummaryImpl({
    required List<_i1vnuxr5.GrowthMilestone> milestones,
    required List<_i6ybk7vy.GrowthEvidence> evidence,
    required List<_io3rny0h.SkillHistoryEntry> skillHistory,
    required List<String> gapObservations,
    required List<String> suggestedImprovements,
    required List<String> missingInformationNotes,
  }) : super._(
         milestones: milestones,
         evidence: evidence,
         skillHistory: skillHistory,
         gapObservations: gapObservations,
         suggestedImprovements: suggestedImprovements,
         missingInformationNotes: missingInformationNotes,
       );

  /// Returns a shallow copy of this [GrowthSummary]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  GrowthSummary copyWith({
    List<_i1vnuxr5.GrowthMilestone>? milestones,
    List<_i6ybk7vy.GrowthEvidence>? evidence,
    List<_io3rny0h.SkillHistoryEntry>? skillHistory,
    List<String>? gapObservations,
    List<String>? suggestedImprovements,
    List<String>? missingInformationNotes,
  }) {
    return GrowthSummary(
      milestones:
          milestones ?? this.milestones.map((e0) => e0.copyWith()).toList(),
      evidence: evidence ?? this.evidence.map((e0) => e0.copyWith()).toList(),
      skillHistory:
          skillHistory ?? this.skillHistory.map((e0) => e0.copyWith()).toList(),
      gapObservations:
          gapObservations ?? this.gapObservations.map((e0) => e0).toList(),
      suggestedImprovements:
          suggestedImprovements ??
          this.suggestedImprovements.map((e0) => e0).toList(),
      missingInformationNotes:
          missingInformationNotes ??
          this.missingInformationNotes.map((e0) => e0).toList(),
    );
  }
}
