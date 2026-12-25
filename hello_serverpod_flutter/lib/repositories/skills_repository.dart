import 'package:hello_serverpod_client/hello_serverpod_client.dart';

import '../core/api_error.dart';

/// Thin repository wrapping authenticated `client.skill` operations.
///
/// Mirrors server-side security rules: ordinary client requests may never
/// assign [SkillVerificationStatus.independentlyEvidenced].
class SkillsRepository {
  final Client _client;

  SkillsRepository({required this._client});

  Future<List<UserSkill>> getSkills({
    String? technologyCategory,
    SkillVerificationStatus? verificationStatus,
  }) async {
    try {
      return await _client.skill.getSkills(
        technologyCategory: technologyCategory,
        verificationStatus: verificationStatus,
      );
    } catch (e) {
      throw ApiError.from(e);
    }
  }

  Future<UserSkill> getSkillById(int id) async {
    try {
      return await _client.skill.getSkillById(id);
    } catch (e) {
      throw ApiError.from(e);
    }
  }

  Future<UserSkill> addSkill({
    required String skillName,
    required String technologyCategory,
    required String proficiencyDescription,
    SkillVerificationStatus? verificationStatus,
    SkillEvidenceType? evidenceType,
    String? evidenceReference,
    String? evidenceDescription,
  }) async {
    _rejectClientIndependentVerification(verificationStatus);
    try {
      return await _client.skill.addSkill(
        skillName: skillName.trim(),
        technologyCategory: technologyCategory.trim(),
        proficiencyDescription: proficiencyDescription.trim(),
        verificationStatus: verificationStatus,
        evidenceType: evidenceType,
        evidenceReference: _emptyToNull(evidenceReference),
        evidenceDescription: _emptyToNull(evidenceDescription),
      );
    } catch (e) {
      throw ApiError.from(e);
    }
  }

  Future<UserSkill> updateSkill({
    required int id,
    String? skillName,
    String? technologyCategory,
    String? proficiencyDescription,
    SkillVerificationStatus? verificationStatus,
    SkillEvidenceType? evidenceType,
    String? evidenceReference,
    String? evidenceDescription,
    bool? clearEvidence,
  }) async {
    _rejectClientIndependentVerification(verificationStatus);
    try {
      return await _client.skill.updateSkill(
        id: id,
        skillName: skillName?.trim(),
        technologyCategory: technologyCategory?.trim(),
        proficiencyDescription: proficiencyDescription?.trim(),
        verificationStatus: verificationStatus,
        evidenceType: evidenceType,
        evidenceReference: _emptyToNull(evidenceReference),
        evidenceDescription: _emptyToNull(evidenceDescription),
        clearEvidence: clearEvidence,
      );
    } catch (e) {
      throw ApiError.from(e);
    }
  }

  Future<UserSkill> removeSkill(int id) async {
    try {
      return await _client.skill.removeSkill(id);
    } catch (e) {
      throw ApiError.from(e);
    }
  }

  void _rejectClientIndependentVerification(SkillVerificationStatus? status) {
    if (status == SkillVerificationStatus.independentlyEvidenced) {
      throw const ApiError(
        kind: ApiErrorKind.unauthorized,
        code: 'forbidden_verification_status',
        message:
            'Independently evidenced status is reserved for trusted server-side verification.',
      );
    }
  }

  String? _emptyToNull(String? value) {
    final trimmed = value?.trim();
    if (trimmed == null || trimmed.isEmpty) return null;
    return trimmed;
  }
}
