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
  withServerpod('Given Profile and Skill endpoints', (
    sessionBuilder,
    endpoints,
  ) {
    final userA = UuidValue.fromString('11111111-1111-4111-8111-111111111111');
    final userB = UuidValue.fromString('22222222-2222-4222-8222-222222222222');

    test('rejects unauthenticated access on profile and skills', () async {
      await expectLater(
        () => endpoints.profile.getProfile(sessionBuilder),
        throwsA(isA<ServerpodUnauthenticatedException>()),
      );
      await expectLater(
        () => endpoints.skill.getSkills(sessionBuilder),
        throwsA(isA<ServerpodUnauthenticatedException>()),
      );
    });

    test('creates, retrieves, and updates profile and preferences', () async {
      final sessionA = _authenticated(sessionBuilder, userA);

      final profile = await endpoints.profile.createOrGetProfile(
        sessionA,
        displayName: '  Maya Rao  ',
        areasOfInterest: ['AI', 'ai', 'Systems Engineering'],
        learningPreferences: ['Hands-on builds', 'Official docs'],
        experienceLevel: ExperienceLevel.intermediate,
        preferredTechDomains: ['Edge AI', 'Cloud'],
      );

      expect(profile.authUserId, userA.toString());
      expect(profile.displayName, 'Maya Rao');
      expect(profile.areasOfInterest, ['AI', 'Systems Engineering']);
      expect(profile.experienceLevel, ExperienceLevel.intermediate);

      // Idempotent call returns existing profile without overwriting
      final again = await endpoints.profile.createOrGetProfile(
        sessionA,
        displayName: 'Different Name',
      );
      expect(again.id, profile.id);
      expect(again.displayName, 'Maya Rao');

      final updated = await endpoints.profile.updateProfile(
        sessionA,
        experienceLevel: ExperienceLevel.advanced,
      );
      expect(updated.displayName, 'Maya Rao');
      expect(updated.experienceLevel, ExperienceLevel.advanced);

      final prefs = await endpoints.profile.updatePreferences(
        sessionA,
        importantUpdatesEnabled: true,
        ordinaryUpdatesEnabled: false,
        updateCadence: UpdateCadencePreference.importantOnly,
        guidanceStyle: GuidanceStylePreference.deepTechnical,
        challengeAssumptionsEnabled: true,
      );
      expect(prefs.importantUpdatesEnabled, isTrue);
      expect(prefs.ordinaryUpdatesEnabled, isFalse);
      expect(prefs.updateCadence, UpdateCadencePreference.importantOnly);
      expect(prefs.guidanceStyle, GuidanceStylePreference.deepTechnical);
    });

    test(
      'blocks client self-verification while preserving evidence fields',
      () async {
        final sessionA = _authenticated(sessionBuilder, userA);
        await endpoints.profile.createOrGetProfile(
          sessionA,
          displayName: 'Maya Rao',
        );

        // Client cannot create a skill marked independentlyEvidenced
        await expectLater(
          () => endpoints.skill.addSkill(
            sessionA,
            skillName: 'Rust',
            technologyCategory: 'Systems',
            proficiencyDescription: 'Builds memory-safe CLI tools.',
            verificationStatus: SkillVerificationStatus.independentlyEvidenced,
            evidenceType: SkillEvidenceType.githubRepository,
            evidenceReference: 'https://github.com/example/rust-cli',
          ),
          throwsA(
            isA<SkillBridgeException>()
                .having((e) => e.code, 'code', 'forbidden_verification_status')
                .having((e) => e.field, 'field', 'verificationStatus'),
          ),
        );

        final selfReported = await endpoints.skill.addSkill(
          sessionA,
          skillName: 'Flutter',
          technologyCategory: 'Mobile',
          proficiencyDescription:
              'Comfortable with custom painters and layout.',
        );
        expect(
          selfReported.verificationStatus,
          SkillVerificationStatus.selfReported,
        );

        // Client can attach evidence and move to inProgress, not independentlyEvidenced
        final inProgress = await endpoints.skill.updateSkill(
          sessionA,
          id: selfReported.id!,
          verificationStatus: SkillVerificationStatus.inProgress,
          evidenceType: SkillEvidenceType.githubRepository,
          evidenceReference: 'https://github.com/example/skillbridge',
          evidenceDescription: 'Implemented responsive SkillBridge frontend.',
        );
        expect(
          inProgress.verificationStatus,
          SkillVerificationStatus.inProgress,
        );
        expect(inProgress.evidenceType, SkillEvidenceType.githubRepository);
        expect(
          inProgress.evidenceReference,
          'https://github.com/example/skillbridge',
        );

        // Client cannot promote existing skill to independentlyEvidenced
        await expectLater(
          () => endpoints.skill.updateSkill(
            sessionA,
            id: selfReported.id!,
            verificationStatus: SkillVerificationStatus.independentlyEvidenced,
          ),
          throwsA(
            isA<SkillBridgeException>()
                .having((e) => e.code, 'code', 'forbidden_verification_status')
                .having((e) => e.field, 'field', 'verificationStatus'),
          ),
        );

        // Clearing evidence safely resets to selfReported
        final reset = await endpoints.skill.updateSkill(
          sessionA,
          id: selfReported.id!,
          clearEvidence: true,
        );
        expect(reset.verificationStatus, SkillVerificationStatus.selfReported);
        expect(reset.evidenceType, SkillEvidenceType.none);
        expect(reset.evidenceReference, isNull);

        final removed = await endpoints.skill.removeSkill(
          sessionA,
          selfReported.id!,
        );
        expect(removed.id, selfReported.id);
      },
    );

    test(
      'joins profile context with goals and isolates across users',
      () async {
        final sessionA = _authenticated(sessionBuilder, userA);
        final sessionB = _authenticated(sessionBuilder, userB);

        await endpoints.profile.createOrGetProfile(
          sessionA,
          displayName: 'User A',
          preferredTechDomains: ['AI'],
        );
        await endpoints.profile.createOrGetProfile(
          sessionB,
          displayName: 'User B',
          preferredTechDomains: ['Robotics'],
        );

        final skillA = await endpoints.skill.addSkill(
          sessionA,
          skillName: 'PostgreSQL',
          technologyCategory: 'Database',
          proficiencyDescription: 'Designs indexed relational schemas.',
        );
        final goalA = await endpoints.learningGoal.createGoal(
          sessionA,
          title: 'Build RAG pipeline',
          description: 'Use pgvector with Serverpod 4.2.0.',
          category: 'AI',
        );

        final contextA = await endpoints.profile.getProfileContext(sessionA);
        expect(contextA.profile.displayName, 'User A');
        expect(contextA.skills.map((s) => s.id), [skillA.id]);
        expect(contextA.goals.map((g) => g.id), [goalA.id]);

        final contextB = await endpoints.profile.getProfileContext(sessionB);
        expect(contextB.profile.displayName, 'User B');
        expect(contextB.skills, isEmpty);
        expect(contextB.goals, isEmpty);

        await expectLater(
          () => endpoints.skill.getSkillById(sessionB, skillA.id!),
          throwsA(
            isA<SkillBridgeException>().having(
              (e) => e.code,
              'code',
              'skill_not_found',
            ),
          ),
        );
      },
    );
  });
}
