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
  withServerpod('Given Guidance endpoint', (sessionBuilder, endpoints) {
    final userA = UuidValue.fromString('11111111-1111-4111-8111-111111111111');
    final userB = UuidValue.fromString('22222222-2222-4222-8222-222222222222');

    test('rejects unauthenticated requests', () async {
      await expectLater(
        () => endpoints.guidance.getRecommendations(sessionBuilder),
        throwsA(isA<ServerpodUnauthenticatedException>()),
      );
      await expectLater(
        () => endpoints.guidance.generateRecommendations(sessionBuilder),
        throwsA(isA<ServerpodUnauthenticatedException>()),
      );
    });

    test(
      'handles missing profile and missing goals without fabricating data',
      () async {
        final sessionA = _authenticated(sessionBuilder, userA);

        final generated = await endpoints.guidance.generateRecommendations(
          sessionA,
        );
        expect(generated.length, 2);
        expect(
          generated.any(
            (r) =>
                r.recommendationType == RecommendationType.generalGuidance &&
                r.relatedTechnologyUpdateId == null &&
                r.relatedLearningGoalId == null,
          ),
          isTrue,
        );
        expect(
          generated.any(
            (r) =>
                r.recommendationType == RecommendationType.reviewGoal &&
                r.relatedTechnologyUpdateId == null,
          ),
          isTrue,
        );
      },
    );

    test(
      'links actual goals, skill gaps, and technology updates without inventing references',
      () async {
        final sessionA = _authenticated(sessionBuilder, userA);
        final sessionB = _authenticated(sessionBuilder, userB);

        await endpoints.profile.createOrGetProfile(
          sessionA,
          displayName: 'Maya Rao',
          areasOfInterest: ['AI'],
          preferredTechDomains: ['artificial intelligence'],
        );
        final goal = await endpoints.learningGoal.createGoal(
          sessionA,
          title: 'Build Edge AI runtime',
          description: 'Understand quantization and memory trade-offs.',
          category: 'Artificial Intelligence',
        );
        final update = await endpoints.technologyUpdate.createTechnologyUpdate(
          sessionA,
          title: 'Open Quantization Notes',
          summary: 'Practical guide for Int4 calibration.',
          content: 'Full benchmark notes.',
          sourceName: 'Official Docs',
          sourceUrl: 'https://example.com/docs/quantization',
          technologyDomain: TechnologyDomain.artificialIntelligence,
          tags: ['quantization', 'artificial intelligence'],
        );

        // User B creates an unrelated update that must never leak into User A's guidance.
        await endpoints.technologyUpdate.createTechnologyUpdate(
          sessionB,
          title: 'Private User B Update',
          summary: 'Must not appear for User A.',
          content: 'Private notes.',
          sourceName: 'Private Blog',
          sourceUrl: 'https://example.com/private/b',
          technologyDomain: TechnologyDomain.artificialIntelligence,
          tags: ['ai'],
        );

        final generated = await endpoints.guidance.generateRecommendations(
          sessionA,
        );

        expect(
          generated.any(
            (r) =>
                r.recommendationType == RecommendationType.learnSkill &&
                r.relatedLearningGoalId == goal.id,
          ),
          isTrue,
        );
        expect(
          generated.any(
            (r) =>
                r.recommendationType == RecommendationType.exploreTechnology &&
                r.relatedTechnologyUpdateId == update.id &&
                r.explanation.contains('Official Docs'),
          ),
          isTrue,
        );
        expect(
          generated.any((r) => r.title.contains('Private User B Update')),
          isFalse,
        );

        // Verify User A's goal remains untouched.
        final unchangedGoal = await endpoints.learningGoal.getGoalById(
          sessionA,
          goal.id!,
        );
        expect(unchangedGoal.title, 'Build Edge AI runtime');
        expect(unchangedGoal.status, GoalStatus.active);
      },
    );

    test(
      'enforces valid status transitions, preserves history, and avoids recreating dismissed rules',
      () async {
        final sessionA = _authenticated(sessionBuilder, userA);

        final initial = await endpoints.guidance.generateRecommendations(
          sessionA,
        );
        final first = initial.first;

        // Direct suggested -> completed jump must be rejected.
        await expectLater(
          () => endpoints.guidance.updateRecommendationStatus(
            sessionA,
            first.id!,
            RecommendationStatus.completed,
          ),
          throwsA(
            isA<SkillBridgeException>().having(
              (e) => e.code,
              'code',
              'invalid_status_transition',
            ),
          ),
        );

        // Valid transition: suggested -> accepted -> completed.
        final accepted = await endpoints.guidance.updateRecommendationStatus(
          sessionA,
          first.id!,
          RecommendationStatus.accepted,
        );
        expect(accepted.status, RecommendationStatus.accepted);

        final completed = await endpoints.guidance.updateRecommendationStatus(
          sessionA,
          first.id!,
          RecommendationStatus.completed,
        );
        expect(completed.status, RecommendationStatus.completed);

        // Dismiss the second recommendation.
        final second = initial[1];
        final dismissed = await endpoints.guidance.dismissRecommendation(
          sessionA,
          second.id!,
        );
        expect(dismissed.status, RecommendationStatus.dismissed);

        // Refreshing with unchanged data must NOT recreate dismissed or completed rows.
        final refreshed = await endpoints.guidance.refreshRecommendations(
          sessionA,
        );
        expect(refreshed.length, initial.length);
        expect(
          refreshed.firstWhere((r) => r.id == first.id).status,
          RecommendationStatus.completed,
        );
        expect(
          refreshed.firstWhere((r) => r.id == second.id).status,
          RecommendationStatus.dismissed,
        );

        // Meaningful data change (creating profile) generates fresh relevant guidance.
        await endpoints.profile.createOrGetProfile(
          sessionA,
          displayName: 'Maya',
          preferredTechDomains: ['Cybersecurity'],
        );
        final afterChange = await endpoints.guidance.refreshRecommendations(
          sessionA,
        );
        expect(afterChange.length, greaterThan(initial.length));
      },
    );

    test('enforces strict user isolation', () async {
      final sessionA = _authenticated(sessionBuilder, userA);
      final sessionB = _authenticated(sessionBuilder, userB);

      final createdForA = await endpoints.guidance.generateRecommendations(
        sessionA,
      );
      final target = createdForA.first;

      await expectLater(
        () => endpoints.guidance.getRecommendationById(sessionB, target.id!),
        throwsA(
          isA<SkillBridgeException>().having(
            (e) => e.code,
            'code',
            'recommendation_not_found',
          ),
        ),
      );
      await expectLater(
        () => endpoints.guidance.dismissRecommendation(sessionB, target.id!),
        throwsA(
          isA<SkillBridgeException>().having(
            (e) => e.code,
            'code',
            'recommendation_not_found',
          ),
        ),
      );
    });
  });
}
