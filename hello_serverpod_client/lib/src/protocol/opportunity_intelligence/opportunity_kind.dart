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

enum OpportunityKind implements _isc.SerializableModel {
  hackathon,
  internship,
  openSourceProgram,
  conference,
  fellowship,
  grant,
  workshop,
  other;

  static OpportunityKind fromJson(String name) {
    switch (name) {
      case 'hackathon':
        return OpportunityKind.hackathon;
      case 'internship':
        return OpportunityKind.internship;
      case 'openSourceProgram':
        return OpportunityKind.openSourceProgram;
      case 'conference':
        return OpportunityKind.conference;
      case 'fellowship':
        return OpportunityKind.fellowship;
      case 'grant':
        return OpportunityKind.grant;
      case 'workshop':
        return OpportunityKind.workshop;
      case 'other':
        return OpportunityKind.other;
      default:
        throw ArgumentError(
          'Value "$name" cannot be converted to "OpportunityKind"',
        );
    }
  }

  @override
  String toJson() => name;

  @override
  String toString() => name;
}
