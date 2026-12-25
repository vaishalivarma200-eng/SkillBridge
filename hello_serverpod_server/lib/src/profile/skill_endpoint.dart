import 'package:serverpod/serverpod.dart';

import '../dashboard/dashboard_service.dart';
import '../generated/protocol.dart';
import '../shared/skillbridge_auth.dart';

/// Secure endpoint for managing qualitative [UserSkill] records and their
/// evidence distinction (`selfReported` vs `independentlyEvidenced`).
///
/// Ordinary client requests may set [SkillVerificationStatus.selfReported] or
/// [SkillVerificationStatus.inProgress], but cannot self-assign
/// [SkillVerificationStatus.independentlyEvidenced]. That status is reserved
/// for a future trusted server-side verification workflow.
///
/// No numerical skill scores or rankings are stored or exposed.
class SkillEndpoint extends Endpoint {
  static const int _maxSkillNameLength = 100;
  static const int _maxCategoryLength = 80;
  static const int _maxDescriptionLength = 1000;
  static const int _maxReferenceLength = 500;

  @override
  bool get requireLogin => true;

  /// Adds a new skill scoped strictly to the authenticated user's profile.
  ///
  /// Defaults [verificationStatus] to [SkillVerificationStatus.selfReported].
  /// Rejects [SkillVerificationStatus.independentlyEvidenced] from client input.
  Future<UserSkill> addSkill(
    Session session, {
    required String skillName,
    required String technologyCategory,
    required String proficiencyDescription,
    SkillVerificationStatus? verificationStatus,
    SkillEvidenceType? evidenceType,
    String? evidenceReference,
    String? evidenceDescription,
  }) async {
    final profile = await SkillBridgeAuth.requireOwnedProfile(session);
    final status = verificationStatus ?? SkillVerificationStatus.selfReported;
    _rejectClientSelfVerification(status);

    final evType = evidenceType ?? SkillEvidenceType.none;
    final cleanedRef = _cleanOptional(
      evidenceReference,
      field: 'evidenceReference',
      maxLength: _maxReferenceLength,
    );
    final cleanedEvDesc = _cleanOptional(
      evidenceDescription,
      field: 'evidenceDescription',
      maxLength: _maxDescriptionLength,
    );

    final now = DateTime.now().toUtc();
    final created = await UserSkill.db.insertRow(
      session,
      UserSkill(
        profileId: profile.id!,
        authUserId: profile.authUserId,
        skillName: SkillBridgeAuth.requireText(
          skillName,
          field: 'skillName',
          maxLength: _maxSkillNameLength,
        ),
        technologyCategory: SkillBridgeAuth.requireText(
          technologyCategory,
          field: 'technologyCategory',
          maxLength: _maxCategoryLength,
        ),
        proficiencyDescription: SkillBridgeAuth.requireText(
          proficiencyDescription,
          field: 'proficiencyDescription',
          maxLength: _maxDescriptionLength,
        ),
        verificationStatus: status,
        evidenceType: evType,
        evidenceReference: cleanedRef,
        evidenceDescription: cleanedEvDesc,
        createdAt: now,
        updatedAt: now,
      ),
    );

    session.log(
      'Added UserSkill #${created.id} (${created.verificationStatus.name})',
      level: LogLevel.info,
    );
    DashboardService.invalidateUser(profile.authUserId);
    return created;
  }

  /// Lists all skills belonging to the authenticated user, with optional filters.
  Future<List<UserSkill>> getSkills(
    Session session, {
    String? technologyCategory,
    SkillVerificationStatus? verificationStatus,
  }) async {
    final authUserId = SkillBridgeAuth.requireAuthUserId(session);
    final cleanedCategory = technologyCategory?.trim();

    return UserSkill.db.find(
      session,
      where: (t) {
        Expression<dynamic> filter = t.authUserId.equals(authUserId);
        if (cleanedCategory != null && cleanedCategory.isNotEmpty) {
          filter = filter & t.technologyCategory.equals(cleanedCategory);
        }
        if (verificationStatus != null) {
          filter = filter & t.verificationStatus.equals(verificationStatus);
        }
        return filter;
      },
      orderBy: (t) => t.updatedAt.desc(),
    );
  }

  /// Fetches a single skill owned by the authenticated user.
  Future<UserSkill> getSkillById(Session session, int id) {
    return _requireOwnedSkill(session, id);
  }

  /// Updates an existing skill or its evidence while preserving omitted fields.
  ///
  /// Client requests cannot assign [SkillVerificationStatus.independentlyEvidenced].
  /// If evidence fields are modified or cleared on a skill that was previously
  /// verified by the server, its status is reset to
  /// [SkillVerificationStatus.selfReported] (or the requested allowed status)
  /// until re-verified server-side.
  Future<UserSkill> updateSkill(
    Session session, {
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
    final existing = await _requireOwnedSkill(session, id);

    if (verificationStatus != null) {
      _rejectClientSelfVerification(verificationStatus);
    }

    if (skillName != null) {
      existing.skillName = SkillBridgeAuth.requireText(
        skillName,
        field: 'skillName',
        maxLength: _maxSkillNameLength,
      );
    }
    if (technologyCategory != null) {
      existing.technologyCategory = SkillBridgeAuth.requireText(
        technologyCategory,
        field: 'technologyCategory',
        maxLength: _maxCategoryLength,
      );
    }
    if (proficiencyDescription != null) {
      existing.proficiencyDescription = SkillBridgeAuth.requireText(
        proficiencyDescription,
        field: 'proficiencyDescription',
        maxLength: _maxDescriptionLength,
      );
    }

    if (clearEvidence == true) {
      existing.evidenceType = SkillEvidenceType.none;
      existing.evidenceReference = null;
      existing.evidenceDescription = null;
      existing.verificationStatus = SkillVerificationStatus.selfReported;
    } else {
      final evidenceChanged =
          evidenceType != null ||
          evidenceReference != null ||
          evidenceDescription != null;

      if (evidenceType != null) {
        existing.evidenceType = evidenceType;
      }
      if (evidenceReference != null) {
        existing.evidenceReference = _cleanOptional(
          evidenceReference,
          field: 'evidenceReference',
          maxLength: _maxReferenceLength,
        );
      }
      if (evidenceDescription != null) {
        existing.evidenceDescription = _cleanOptional(
          evidenceDescription,
          field: 'evidenceDescription',
          maxLength: _maxDescriptionLength,
        );
      }

      if (verificationStatus != null) {
        existing.verificationStatus = verificationStatus;
      } else if (evidenceChanged &&
          existing.verificationStatus ==
              SkillVerificationStatus.independentlyEvidenced) {
        // Any client edit to previously verified evidence invalidates the
        // server-issued verification until re-checked server-side.
        existing.verificationStatus = SkillVerificationStatus.selfReported;
      }
    }

    existing.updatedAt = DateTime.now().toUtc();
    final updated = await UserSkill.db.updateRow(session, existing);
    session.log('Updated UserSkill #${updated.id}', level: LogLevel.info);
    DashboardService.invalidateUser(updated.authUserId);
    return updated;
  }

  /// Removes a skill owned by the authenticated user.
  Future<UserSkill> removeSkill(Session session, int id) async {
    final existing = await _requireOwnedSkill(session, id);
    final deleted = await UserSkill.db.deleteRow(session, existing);
    session.log('Removed UserSkill #${deleted.id}', level: LogLevel.info);
    DashboardService.invalidateUser(deleted.authUserId);
    return deleted;
  }

  Future<UserSkill> _requireOwnedSkill(Session session, int id) async {
    final authUserId = SkillBridgeAuth.requireAuthUserId(session);
    if (id <= 0) {
      throw SkillBridgeException(
        code: 'invalid_skill_id',
        message: 'Skill ID must be a positive integer.',
        field: 'id',
        retryable: false,
      );
    }

    final skill = await UserSkill.db.findFirstRow(
      session,
      where: (t) => t.id.equals(id) & t.authUserId.equals(authUserId),
    );
    if (skill == null) {
      throw SkillBridgeException(
        code: 'skill_not_found',
        message: 'No skill found for ID $id.',
        field: 'id',
        retryable: false,
      );
    }
    return skill;
  }

  String? _cleanOptional(
    String? value, {
    required String field,
    required int maxLength,
  }) {
    if (value == null) return null;
    final cleaned = value.trim();
    if (cleaned.isEmpty) return null;
    if (cleaned.length > maxLength) {
      throw SkillBridgeException(
        code: 'validation_error',
        message: 'The $field field must be $maxLength characters or fewer.',
        field: field,
        retryable: false,
      );
    }
    return cleaned;
  }

  void _rejectClientSelfVerification(SkillVerificationStatus status) {
    if (status == SkillVerificationStatus.independentlyEvidenced) {
      throw SkillBridgeException(
        code: 'forbidden_verification_status',
        message:
            'The independentlyEvidenced status can only be assigned by a trusted server-side verification workflow.',
        field: 'verificationStatus',
        retryable: false,
      );
    }
  }
}
