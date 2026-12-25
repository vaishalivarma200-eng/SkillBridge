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

enum GrowthEvidenceEventType implements _isc.SerializableModel {
  submitted,
  referenceUpdated,
  statusChanged,
  reviewAttached,
  archived;

  static GrowthEvidenceEventType fromJson(String name) {
    switch (name) {
      case 'submitted':
        return GrowthEvidenceEventType.submitted;
      case 'referenceUpdated':
        return GrowthEvidenceEventType.referenceUpdated;
      case 'statusChanged':
        return GrowthEvidenceEventType.statusChanged;
      case 'reviewAttached':
        return GrowthEvidenceEventType.reviewAttached;
      case 'archived':
        return GrowthEvidenceEventType.archived;
      default:
        throw ArgumentError(
          'Value "$name" cannot be converted to "GrowthEvidenceEventType"',
        );
    }
  }

  @override
  String toJson() => name;

  @override
  String toString() => name;
}
