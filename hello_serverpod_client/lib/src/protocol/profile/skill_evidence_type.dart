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

enum SkillEvidenceType implements _isc.SerializableModel {
  none,
  projectDocumentation,
  githubRepository,
  pullRequest,
  completedExercise,
  certification,
  demoArtifact,
  other;

  static SkillEvidenceType fromJson(String name) {
    switch (name) {
      case 'none':
        return SkillEvidenceType.none;
      case 'projectDocumentation':
        return SkillEvidenceType.projectDocumentation;
      case 'githubRepository':
        return SkillEvidenceType.githubRepository;
      case 'pullRequest':
        return SkillEvidenceType.pullRequest;
      case 'completedExercise':
        return SkillEvidenceType.completedExercise;
      case 'certification':
        return SkillEvidenceType.certification;
      case 'demoArtifact':
        return SkillEvidenceType.demoArtifact;
      case 'other':
        return SkillEvidenceType.other;
      default:
        throw ArgumentError(
          'Value "$name" cannot be converted to "SkillEvidenceType"',
        );
    }
  }

  @override
  String toJson() => name;

  @override
  String toString() => name;
}
