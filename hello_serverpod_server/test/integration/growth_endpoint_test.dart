import 'package:hello_serverpod_server/src/generated/protocol.dart';
import 'package:serverpod/serverpod.dart';
import 'package:test/test.dart';

import 'test_tools/serverpod_test_tools.dart';

TestSessionBuilder _authenticated(TestSessionBuilder base, UuidValue userId) {
  return base.copyWith(
    authentication: AuthenticationOverride.authenticationInfo(
      userId.toString(),
      <Scope>{},
    ),
  );
}

void main() {
  withServerpod('Given Growth endpoint', (sessionBuilder, endpoints) {
    final userA = UuidValue.fromString('11111111-1111-4111-8111-111111111111');
    final userB = UuidValue.fromString('22222222-2222-4222-8222-222222222222');

    test('rejects unauthenticated access', () async {
      await expectLater(
        () => endpoints.growth.getGrowthSummary(sessionBuilder),
        throwsA(isA<ServerpodUnauthenticatedException>()),
      );
    });

    test(
      'preserves server-derived skill history even after skill removal',
      () async {
        final sessionA = _authenticated(sessionBuilder, userA);
        await endpoints.profile.createOrGetProfile(
          sessionA,
          displayName: 'Maya Rao',
        );

        final skill = await endpoints.skill.addSkill(
          sessionA,
          skillName: 'Rust',
          technologyCategory: 'Systems',
          proficiencyDescription: 'Learning ownership and borrowing.',
        );

        final firstSnap = await endpoints.growth.recordSkillHistorySnapshot(
          sessionA,
          skill.id!,
          changeNote: 'Initial baseline',
        );
        expect(firstSnap.previousProficiencyDescription, isNull);
        expect(
          firstSnap.newProficiencyDescription,
          'Learning ownership and borrowing.',
        );
        expect(
          firstSnap.newVerificationStatus,
          SkillVerificationStatus.selfReported,
        );

        await endpoints.skill.updateSkill(
          sessionA,
          id: skill.id!,
          proficiencyDescription: 'Writes safe CLI tools and parsers.',
          verificationStatus: SkillVerificationStatus.inProgress,
        );

        final secondSnap = await endpoints.growth.recordSkillHistorySnapshot(
          sessionA,
          skill.id!,
        );
        expect(
          secondSnap.previousProficiencyDescription,
          'Learning ownership and borrowing.',
        );
        expect(
          secondSnap.newProficiencyDescription,
          'Writes safe CLI tools and parsers.',
        );
        expect(
          secondSnap.previousVerificationStatus,
          SkillVerificationStatus.selfReported,
        );
        expect(
          secondSnap.newVerificationStatus,
          SkillVerificationStatus.inProgress,
        );

        // Removing the skill must preserve history via onDelete=SetNull.
        await endpoints.skill.removeSkill(sessionA, skill.id!);
        final historyAfterDelete = await endpoints.growth.getSkillHistory(
          sessionA,
        );
        expect(historyAfterDelete.length, 2);
        expect(historyAfterDelete.every((h) => h.skillId == null), isTrue);
        expect(
          historyAfterDelete.every((h) => h.skillNameSnapshot == 'Rust'),
          isTrue,
        );
      },
    );

    test(
      'blocks client self-verification, appends audit trail, and isolates users',
      () async {
        final sessionA = _authenticated(sessionBuilder, userA);
        final sessionB = _authenticated(sessionBuilder, userB);

        final goalB = await endpoints.learningGoal.createGoal(
          sessionB,
          title: 'Private Goal B',
          description: 'Owned by user B.',
          category: 'AI',
        );

        // Cross-user link rejected.
        await expectLater(
          () => endpoints.growth.submitEvidence(
            sessionA,
            title: 'Invalid Link',
            description: 'Links to foreign goal.',
            evidenceType: SkillEvidenceType.projectDocumentation,
            relatedLearningGoalId: goalB.id,
          ),
          throwsA(
            isA<SkillBridgeException>().having(
              (e) => e.code,
              'code',
              'goal_not_found',
            ),
          ),
        );

        // Client cannot self-assign independentlyEvidenced.
        await expectLater(
          () => endpoints.growth.submitEvidence(
            sessionA,
            title: 'Self Claim',
            description: 'Trying to self-verify.',
            evidenceType: SkillEvidenceType.githubRepository,
            evidenceReference: 'https://github.com/example/repo',
            verificationStatus: SkillVerificationStatus.independentlyEvidenced,
          ),
          throwsA(
            isA<SkillBridgeException>().having(
              (e) => e.code,
              'code',
              'forbidden_verification_status',
            ),
          ),
        );

        final evidence = await endpoints.growth.submitEvidence(
          sessionA,
          title: 'SkillBridge Repo',
          description: 'Initial docs.',
          evidenceType: SkillEvidenceType.githubRepository,
          evidenceReference: 'https://github.com/example/skillbridge',
        );
        expect(
          evidence.verificationStatus,
          SkillVerificationStatus.selfReported,
        );

        await endpoints.growth.updateEvidence(
          sessionA,
          evidenceId: evidence.id!,
          userFeedbackNote: 'Reviewed architecture clarity.',
        );
        final trail = await endpoints.growth.getEvidenceAuditTrail(
          sessionA,
          evidence.id!,
        );
        expect(trail.length, 2);
        expect(
          trail.any((a) => a.eventType == GrowthEvidenceEventType.submitted),
          isTrue,
        );
        expect(
          trail.any(
            (a) => a.eventType == GrowthEvidenceEventType.reviewAttached,
          ),
          isTrue,
        );

        // User B cannot read User A's audit trail.
        await expectLater(
          () => endpoints.growth.getEvidenceAuditTrail(sessionB, evidence.id!),
          throwsA(
            isA<SkillBridgeException>().having(
              (e) => e.code,
              'code',
              'evidence_not_found',
            ),
          ),
        );
      },
    );
  });
}
