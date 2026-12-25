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

enum OpportunityStatus implements _isc.SerializableModel {
  discovered,
  saved,
  evaluating,
  preparing,
  applied,
  withdrawn,
  accepted,
  declined,
  expired,
  dismissed;

  static OpportunityStatus fromJson(String name) {
    switch (name) {
      case 'discovered':
        return OpportunityStatus.discovered;
      case 'saved':
        return OpportunityStatus.saved;
      case 'evaluating':
        return OpportunityStatus.evaluating;
      case 'preparing':
        return OpportunityStatus.preparing;
      case 'applied':
        return OpportunityStatus.applied;
      case 'withdrawn':
        return OpportunityStatus.withdrawn;
      case 'accepted':
        return OpportunityStatus.accepted;
      case 'declined':
        return OpportunityStatus.declined;
      case 'expired':
        return OpportunityStatus.expired;
      case 'dismissed':
        return OpportunityStatus.dismissed;
      default:
        throw ArgumentError(
          'Value "$name" cannot be converted to "OpportunityStatus"',
        );
    }
  }

  @override
  String toJson() => name;

  @override
  String toString() => name;
}
