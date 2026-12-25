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
  withServerpod('Given LearningGoal endpoint', (sessionBuilder, endpoints) {
    final userA = UuidValue.fromString('11111111-1111-4111-8111-111111111111');
    final userB = UuidValue.fromString('22222222-2222-4222-8222-222222222222');

    test('rejects unauthenticated requests', () async {
      await expectLater(
        () => endpoints.learningGoal.getAllGoals(sessionBuilder),
        throwsA(isA<ServerpodUnauthenticatedException>()),
      );
    });

    test('creates, retrieves, and lists goals with trimmed fields', () async {
      final sessionA = _authenticated(sessionBuilder, userA);
      final target = DateTime.utc(2027, 3, 15);
      final created = await endpoints.learningGoal.createGoal(
        sessionA,
        title: '  Master Serverpod 4  ',
        description: '  Build proactive backend modules and tests.  ',
        category: '  Backend  ',
        targetDate: target,
      );

      expect(created.id, isNotNull);
      expect(created.authUserId, userA.toString());
      expect(created.title, 'Master Serverpod 4');
      expect(created.description, 'Build proactive backend modules and tests.');
      expect(created.category, 'Backend');
      expect(created.targetDate, target);
      expect(created.status, GoalStatus.active);

      final fetched = await endpoints.learningGoal.getGoalById(
        sessionA,
        created.id!,
      );
      expect(fetched.title, created.title);

      final all = await endpoints.learningGoal.getAllGoals(sessionA);
      expect(all.any((g) => g.id == created.id), isTrue);
    });

    test('enforces cross-user goal isolation', () async {
      final sessionA = _authenticated(sessionBuilder, userA);
      final sessionB = _authenticated(sessionBuilder, userB);

      final createdByA = await endpoints.learningGoal.createGoal(
        sessionA,
        title: 'Private AI goal',
        description: 'Owned strictly by user A.',
        category: 'AI',
      );

      final listForB = await endpoints.learningGoal.getAllGoals(sessionB);
      expect(listForB.any((g) => g.id == createdByA.id), isFalse);

      await expectLater(
        () => endpoints.learningGoal.getGoalById(sessionB, createdByA.id!),
        throwsA(
          isA<SkillBridgeException>().having(
            (e) => e.code,
            'code',
            'goal_not_found',
          ),
        ),
      );
      await expectLater(
        () => endpoints.learningGoal.deleteGoal(sessionB, createdByA.id!),
        throwsA(
          isA<SkillBridgeException>().having(
            (e) => e.code,
            'code',
            'goal_not_found',
          ),
        ),
      );
    });

    test('filters goals by status and category', () async {
      final sessionA = _authenticated(sessionBuilder, userA);
      final active = await endpoints.learningGoal.createGoal(
        sessionA,
        title: 'Edge AI study',
        description: 'Read quantization benchmarks.',
        category: 'AI',
        status: GoalStatus.active,
      );
      await endpoints.learningGoal.createGoal(
        sessionA,
        title: 'Archive old notes',
        description: 'Clean up obsolete bookmarks.',
        category: 'Productivity',
        status: GoalStatus.archived,
      );

      final filtered = await endpoints.learningGoal.getAllGoals(
        sessionA,
        status: GoalStatus.active,
        category: 'AI',
      );
      expect(filtered.map((g) => g.id), [active.id]);
    });

    test('preserves existing fields during partial update', () async {
      final sessionA = _authenticated(sessionBuilder, userA);
      final target = DateTime.utc(2027, 6, 1);
      final created = await endpoints.learningGoal.createGoal(
        sessionA,
        title: 'Learn Rust',
        description: 'Build a zero-copy parser.',
        category: 'Systems',
        targetDate: target,
      );

      final updated = await endpoints.learningGoal.updateGoal(
        sessionA,
        id: created.id!,
        title: 'Learn Rust for Edge AI',
      );

      expect(updated.title, 'Learn Rust for Edge AI');
      expect(updated.description, 'Build a zero-copy parser.');
      expect(updated.category, 'Systems');
      expect(updated.targetDate, target);
      expect(updated.status, GoalStatus.active);
      expect(
        updated.updatedAt.isAfter(created.createdAt) ||
            updated.updatedAt.isAtSameMomentAs(created.createdAt),
        isTrue,
      );

      final cleared = await endpoints.learningGoal.updateGoal(
        sessionA,
        id: created.id!,
        clearTargetDate: true,
      );
      expect(cleared.targetDate, isNull);
    });

    test('updates status and deletes existing goal', () async {
      final sessionA = _authenticated(sessionBuilder, userA);
      final created = await endpoints.learningGoal.createGoal(
        sessionA,
        title: 'Security fundamentals',
        description: 'Review OWASP API top 10.',
        category: 'Cybersecurity',
      );

      final completed = await endpoints.learningGoal.updateGoalStatus(
        sessionA,
        created.id!,
        GoalStatus.completed,
      );
      expect(completed.status, GoalStatus.completed);

      final deleted = await endpoints.learningGoal.deleteGoal(
        sessionA,
        created.id!,
      );
      expect(deleted.id, created.id);

      await expectLater(
        () => endpoints.learningGoal.getGoalById(sessionA, created.id!),
        throwsA(
          isA<SkillBridgeException>().having(
            (e) => e.code,
            'code',
            'goal_not_found',
          ),
        ),
      );
    });

    test('rejects invalid input and invalid IDs safely', () async {
      final sessionA = _authenticated(sessionBuilder, userA);
      await expectLater(
        () => endpoints.learningGoal.createGoal(
          sessionA,
          title: '   ',
          description: 'Valid description',
          category: 'AI',
        ),
        throwsA(
          isA<SkillBridgeException>()
              .having((e) => e.code, 'code', 'validation_error')
              .having((e) => e.field, 'field', 'title'),
        ),
      );

      await expectLater(
        () => endpoints.learningGoal.getGoalById(sessionA, 0),
        throwsA(
          isA<SkillBridgeException>().having(
            (e) => e.code,
            'code',
            'invalid_goal_id',
          ),
        ),
      );
    });
  });
}
