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
import 'package:hello_serverpod_server/src/generated/protocol.dart'
    as _ihk6okpt;
import 'package:serverpod/serverpod.dart' as _is;
import '../opportunity_intelligence/opportunity_item.dart' as _if5v9xip;

abstract class OpportunityAssessment
    implements _is.SerializableModel, _is.ProtocolSerialization {
  OpportunityAssessment._({
    required this.opportunity,
    required this.alignmentReasons,
    required this.matchedSkills,
    required this.evidencedMatches,
    required this.selfReportedMatches,
    required this.missingRequiredSkills,
    required this.missingEligibilityChecks,
    required this.unmetEligibilityNotes,
    required this.deadlineNote,
    required this.uncertaintyNote,
  });

  factory OpportunityAssessment({
    required _if5v9xip.OpportunityItem opportunity,
    required List<String> alignmentReasons,
    required List<String> matchedSkills,
    required List<String> evidencedMatches,
    required List<String> selfReportedMatches,
    required List<String> missingRequiredSkills,
    required List<String> missingEligibilityChecks,
    required List<String> unmetEligibilityNotes,
    required String deadlineNote,
    required String uncertaintyNote,
  }) = _OpportunityAssessmentImpl;

  factory OpportunityAssessment.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return OpportunityAssessment(
      opportunity: _ihk6okpt.Protocol().deserialize<_if5v9xip.OpportunityItem>(
        jsonSerialization['opportunity'],
      ),
      alignmentReasons: _ihk6okpt.Protocol().deserialize<List<String>>(
        jsonSerialization['alignmentReasons'],
      ),
      matchedSkills: _ihk6okpt.Protocol().deserialize<List<String>>(
        jsonSerialization['matchedSkills'],
      ),
      evidencedMatches: _ihk6okpt.Protocol().deserialize<List<String>>(
        jsonSerialization['evidencedMatches'],
      ),
      selfReportedMatches: _ihk6okpt.Protocol().deserialize<List<String>>(
        jsonSerialization['selfReportedMatches'],
      ),
      missingRequiredSkills: _ihk6okpt.Protocol().deserialize<List<String>>(
        jsonSerialization['missingRequiredSkills'],
      ),
      missingEligibilityChecks: _ihk6okpt.Protocol().deserialize<List<String>>(
        jsonSerialization['missingEligibilityChecks'],
      ),
      unmetEligibilityNotes: _ihk6okpt.Protocol().deserialize<List<String>>(
        jsonSerialization['unmetEligibilityNotes'],
      ),
      deadlineNote: jsonSerialization['deadlineNote'] as String,
      uncertaintyNote: jsonSerialization['uncertaintyNote'] as String,
    );
  }

  _if5v9xip.OpportunityItem opportunity;

  List<String> alignmentReasons;

  List<String> matchedSkills;

  List<String> evidencedMatches;

  List<String> selfReportedMatches;

  List<String> missingRequiredSkills;

  List<String> missingEligibilityChecks;

  List<String> unmetEligibilityNotes;

  String deadlineNote;

  String uncertaintyNote;

  /// Returns a shallow copy of this [OpportunityAssessment]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  OpportunityAssessment copyWith({
    _if5v9xip.OpportunityItem? opportunity,
    List<String>? alignmentReasons,
    List<String>? matchedSkills,
    List<String>? evidencedMatches,
    List<String>? selfReportedMatches,
    List<String>? missingRequiredSkills,
    List<String>? missingEligibilityChecks,
    List<String>? unmetEligibilityNotes,
    String? deadlineNote,
    String? uncertaintyNote,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'OpportunityAssessment',
      'opportunity': opportunity.toJson(),
      'alignmentReasons': alignmentReasons.toJson(),
      'matchedSkills': matchedSkills.toJson(),
      'evidencedMatches': evidencedMatches.toJson(),
      'selfReportedMatches': selfReportedMatches.toJson(),
      'missingRequiredSkills': missingRequiredSkills.toJson(),
      'missingEligibilityChecks': missingEligibilityChecks.toJson(),
      'unmetEligibilityNotes': unmetEligibilityNotes.toJson(),
      'deadlineNote': deadlineNote,
      'uncertaintyNote': uncertaintyNote,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'OpportunityAssessment',
      'opportunity': opportunity.toJsonForProtocol(),
      'alignmentReasons': alignmentReasons.toJson(),
      'matchedSkills': matchedSkills.toJson(),
      'evidencedMatches': evidencedMatches.toJson(),
      'selfReportedMatches': selfReportedMatches.toJson(),
      'missingRequiredSkills': missingRequiredSkills.toJson(),
      'missingEligibilityChecks': missingEligibilityChecks.toJson(),
      'unmetEligibilityNotes': unmetEligibilityNotes.toJson(),
      'deadlineNote': deadlineNote,
      'uncertaintyNote': uncertaintyNote,
    };
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _OpportunityAssessmentImpl extends OpportunityAssessment {
  _OpportunityAssessmentImpl({
    required _if5v9xip.OpportunityItem opportunity,
    required List<String> alignmentReasons,
    required List<String> matchedSkills,
    required List<String> evidencedMatches,
    required List<String> selfReportedMatches,
    required List<String> missingRequiredSkills,
    required List<String> missingEligibilityChecks,
    required List<String> unmetEligibilityNotes,
    required String deadlineNote,
    required String uncertaintyNote,
  }) : super._(
         opportunity: opportunity,
         alignmentReasons: alignmentReasons,
         matchedSkills: matchedSkills,
         evidencedMatches: evidencedMatches,
         selfReportedMatches: selfReportedMatches,
         missingRequiredSkills: missingRequiredSkills,
         missingEligibilityChecks: missingEligibilityChecks,
         unmetEligibilityNotes: unmetEligibilityNotes,
         deadlineNote: deadlineNote,
         uncertaintyNote: uncertaintyNote,
       );

  /// Returns a shallow copy of this [OpportunityAssessment]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  OpportunityAssessment copyWith({
    _if5v9xip.OpportunityItem? opportunity,
    List<String>? alignmentReasons,
    List<String>? matchedSkills,
    List<String>? evidencedMatches,
    List<String>? selfReportedMatches,
    List<String>? missingRequiredSkills,
    List<String>? missingEligibilityChecks,
    List<String>? unmetEligibilityNotes,
    String? deadlineNote,
    String? uncertaintyNote,
  }) {
    return OpportunityAssessment(
      opportunity: opportunity ?? this.opportunity.copyWith(),
      alignmentReasons:
          alignmentReasons ?? this.alignmentReasons.map((e0) => e0).toList(),
      matchedSkills:
          matchedSkills ?? this.matchedSkills.map((e0) => e0).toList(),
      evidencedMatches:
          evidencedMatches ?? this.evidencedMatches.map((e0) => e0).toList(),
      selfReportedMatches:
          selfReportedMatches ??
          this.selfReportedMatches.map((e0) => e0).toList(),
      missingRequiredSkills:
          missingRequiredSkills ??
          this.missingRequiredSkills.map((e0) => e0).toList(),
      missingEligibilityChecks:
          missingEligibilityChecks ??
          this.missingEligibilityChecks.map((e0) => e0).toList(),
      unmetEligibilityNotes:
          unmetEligibilityNotes ??
          this.unmetEligibilityNotes.map((e0) => e0).toList(),
      deadlineNote: deadlineNote ?? this.deadlineNote,
      uncertaintyNote: uncertaintyNote ?? this.uncertaintyNote,
    );
  }
}
