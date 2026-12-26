import 'package:hello_serverpod_client/hello_serverpod_client.dart';

import 'learning_catalog.dart';

/// Pure, testable decision helper for duplicate-free **self-reported** skill
/// updates when completing a Learn roadmap step or Practice activity.
///
/// Integrity rules:
/// - Never creates duplicate skills (matches `skillName` case-insensitively).
/// - Never assigns [SkillVerificationStatus.independentlyEvidenced].
/// - Never downgrades or alters an existing server-verified skill's evidence.
class SkillProgressSyncResult {
  final UserSkill? skill;
  final bool created;
  final bool updated;
  final bool skippedAlreadyVerified;

  const SkillProgressSyncResult({
    this.skill,
    this.created = false,
    this.updated = false,
    this.skippedAlreadyVerified = false,
  });
}

class SkillProgressSync {
  const SkillProgressSync._();

  /// Finds an existing [UserSkill] matching [skillName] (case-insensitive,
  /// trimmed), or `null` if none exists.
  static UserSkill? findExistingSkill(
    List<UserSkill> existingSkills,
    String skillName,
  ) {
    final target = skillName.trim().toLowerCase();
    if (target.isEmpty) return null;
    for (final skill in existingSkills) {
      if (skill.skillName.trim().toLowerCase() == target) {
        return skill;
      }
    }
    return null;
  }

  /// Finds an existing [LearningRoadmap] that already represents [template]
  /// (either linked to [goalId] or matching its title case-insensitively).
  static LearningRoadmap? findExistingRoadmap(
    List<LearningRoadmap> existingRoadmaps,
    LearningPathTemplate template, {
    int? goalId,
  }) {
    final titleLower = template.title.trim().toLowerCase();
    for (final rm in existingRoadmaps) {
      if (rm.title.trim().toLowerCase() == titleLower) {
        return rm;
      }
      if (goalId != null && rm.relatedLearningGoalId == goalId) {
        return rm;
      }
    }
    return null;
  }

  /// Adds or updates a **self-reported** skill without creating duplicates,
  /// using injected [listSkills], [createSkill], and [updateSkill] callbacks
  /// so both Flutter screens and pure Dart tests reuse the exact same logic.
  static Future<SkillProgressSyncResult> upsertSelfReportedSkill({
    required String skillName,
    required String fallbackCategory,
    required String progressNote,
    required SkillEvidenceType evidenceType,
    String? evidenceReference,
    required Future<List<UserSkill>> Function() listSkills,
    required Future<UserSkill> Function({
      required String skillName,
      required String technologyCategory,
      required String proficiencyDescription,
      required SkillVerificationStatus verificationStatus,
      required SkillEvidenceType evidenceType,
      String? evidenceReference,
      String? evidenceDescription,
    })
    createSkill,
    required Future<UserSkill> Function({
      required int id,
      String? proficiencyDescription,
      SkillVerificationStatus? verificationStatus,
      SkillEvidenceType? evidenceType,
      String? evidenceReference,
      String? evidenceDescription,
    })
    updateSkill,
  }) async {
    final cleanedName = skillName.trim();
    if (cleanedName.isEmpty) {
      return const SkillProgressSyncResult();
    }

    final existingList = await listSkills();
    final existing = findExistingSkill(existingList, cleanedName);
    final categoryFromCatalog = SkillBridgeCatalog.categoryForTechnology(
      cleanedName,
    );
    final resolvedCategory = categoryFromCatalog == 'Custom'
        ? (fallbackCategory.trim().isNotEmpty
              ? fallbackCategory.trim()
              : 'Other')
        : categoryFromCatalog;
    final cleanedRef = evidenceReference?.trim();
    final safeRef = (cleanedRef == null || cleanedRef.isEmpty)
        ? null
        : cleanedRef;

    if (existing == null || existing.id == null) {
      final created = await createSkill(
        skillName: cleanedName,
        technologyCategory: resolvedCategory,
        proficiencyDescription: 'Self-reported progress: $progressNote',
        verificationStatus: SkillVerificationStatus.selfReported,
        evidenceType: evidenceType,
        evidenceReference: safeRef,
        evidenceDescription: progressNote,
      );
      return SkillProgressSyncResult(skill: created, created: true);
    }

    // Never touch or downgrade a server-verified skill from client activity.
    if (existing.verificationStatus ==
        SkillVerificationStatus.independentlyEvidenced) {
      return SkillProgressSyncResult(
        skill: existing,
        skippedAlreadyVerified: true,
      );
    }

    final priorDesc = existing.proficiencyDescription.trim();
    final nextDesc = priorDesc.contains(progressNote)
        ? priorDesc
        : (priorDesc.isEmpty
              ? 'Self-reported progress: $progressNote'
              : '$priorDesc\nLatest self-reported update: $progressNote');
    final cappedDesc = nextDesc.length <= 980
        ? nextDesc
        : '${nextDesc.substring(0, 977)}…';

    final priorEv = existing.evidenceDescription?.trim() ?? '';
    final nextEv = priorEv.contains(progressNote)
        ? priorEv
        : (priorEv.isEmpty ? progressNote : '$priorEv\n$progressNote');
    final cappedEv = nextEv.length <= 980
        ? nextEv
        : '${nextEv.substring(0, 977)}…';

    final updated = await updateSkill(
      id: existing.id!,
      proficiencyDescription: cappedDesc,
      verificationStatus: SkillVerificationStatus.selfReported,
      evidenceType: existing.evidenceType == SkillEvidenceType.none
          ? evidenceType
          : existing.evidenceType,
      evidenceReference: safeRef ?? existing.evidenceReference,
      evidenceDescription: cappedEv,
    );
    return SkillProgressSyncResult(skill: updated, updated: true);
  }
}
