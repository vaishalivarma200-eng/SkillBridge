import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hello_serverpod/core/lesson_curriculum.dart';
import 'package:hello_serverpod/core/resource_resolver.dart';
import 'package:hello_serverpod/screens/roadmap_step_screen.dart';
import 'package:hello_serverpod_client/hello_serverpod_client.dart';

void main() {
  group('ResourceResolver', () {
    test('returns verified topic-specific URLs without bare homepages', () {
      const bareHomepages = {
        'https://www.geeksforgeeks.org/',
        'https://developer.mozilla.org/',
        'https://www.freecodecamp.org/',
      };

      final dart = ResourceResolver.resolve(
        technology: 'Dart',
        topic: 'Dart fundamentals & null safety',
      );
      expect(dart.any((r) => r.url == 'https://dart.dev/language'), isTrue);
      expect(dart.any((r) => r.url == 'https://dart.dev/null-safety'), isTrue);
      expect(dart.every((r) => !bareHomepages.contains(r.url)), isTrue);

      final flutter = ResourceResolver.resolve(
        technology: 'Flutter',
        topic: 'Responsive Flutter layouts',
      );
      expect(
        flutter.any((r) => r.url == 'https://docs.flutter.dev/learn'),
        isTrue,
      );
      expect(
        flutter.any((r) => r.url == 'https://docs.flutter.dev/ui/layout'),
        isTrue,
      );

      final js = ResourceResolver.resolve(
        technology: 'JavaScript',
        topic: 'Functions and loops',
      );
      expect(
        js.any(
          (r) =>
              r.url ==
              'https://developer.mozilla.org/en-US/docs/Web/JavaScript/Guide',
        ),
        isTrue,
      );
      expect(
        js.any(
          (r) =>
              r.url ==
              'https://www.freecodecamp.org/learn/javascript-algorithms-and-data-structures-v8/',
        ),
        isTrue,
      );

      final react = ResourceResolver.resolve(
        technology: 'React',
        topic: 'Component state',
      );
      expect(react.any((r) => r.url == 'https://react.dev/learn'), isTrue);

      final python = ResourceResolver.resolve(
        technology: 'Python',
        topic: 'Working with JSON',
      );
      expect(
        python.any((r) => r.url == 'https://docs.python.org/3/tutorial/'),
        isTrue,
      );
      expect(
        python.any(
          (r) => r.url == 'https://docs.python.org/3/library/json.html',
        ),
        isTrue,
      );
    });

    test('labels provider search fallbacks honestly as search results', () {
      final resolved = ResourceResolver.resolve(
        technology: 'Kubernetes',
        topic: 'Pod scheduling basics',
      );
      final gfg = resolved.firstWhere((r) => r.provider == 'GeeksforGeeks');
      expect(gfg.isSearchLink, isTrue);
      expect(gfg.badgeLabel, equals('Search results'));
      expect(gfg.url, contains('?s='));
      expect(gfg.url, contains('Kubernetes'));
    });
  });

  group('LessonCurriculum & StepStudyProgress', () {
    test(
      'Dart Fundamentals includes all 7 ordered concepts and progressive exercises',
      () {
        final now = DateTime.now().toUtc();
        final step = LearningRoadmapStep(
          id: 101,
          roadmapId: 1,
          authUserId: 'u1',
          title: 'Dart fundamentals & null safety',
          description: 'Learn Dart basics.',
          learningObjective: 'Write typed null-safe Dart programs.',
          relatedSkillName: 'Dart',
          stepOrder: 0,
          status: RoadmapStepStatus.pending,
          createdAt: now,
          updatedAt: now,
        );

        final plan = LessonCurriculum.forStep(
          step: step,
          roadmapTitle: 'Flutter & Dart App Builder',
        );
        expect(plan.concepts.length, equals(7));
        expect(
          plan.concepts.map((c) => c.title).toList(),
          equals([
            '1. Introduction to Dart',
            '2. Variables and data types',
            '3. Operators and expressions',
            '4. Conditions and loops',
            '5. Functions',
            '6. Lists and maps',
            '7. Classes and objects',
          ]),
        );
        for (final c in plan.concepts) {
          expect(c.explanation, isNotEmpty);
          expect(c.keyPoints, isNotEmpty);
          expect(c.exampleCode, isNotEmpty);
          expect(c.realWorldUseCase, isNotEmpty);
          expect(c.checkpointQuestion, isNotEmpty);
          expect(c.checkpointAnswer, isNotEmpty);
        }
        expect(
          plan.exercises.map((e) => e.stage).toList(),
          equals([
            PracticeStage.understand,
            PracticeStage.tryIt,
            PracticeStage.apply,
            PracticeStage.buildSmall,
          ]),
        );
      },
    );

    test('round-trips study progress inside step history notes', () {
      const progress = StepStudyProgress(
        completedConcepts: {'dart_1_intro', 'dart_2_vars'},
        openedResources: {'https://dart.dev/language'},
        completedExercises: {'dart_ex_1_understand'},
        reflections: {'dart_ex_1_understand': 'Null safety prevents crashes.'},
        notes: 'Reviewed variables and final.',
      );
      final encoded = progress.encode();
      final now = DateTime.now().toUtc();
      final history = [
        RoadmapStepHistory(
          roadmapId: 1,
          stepId: 7,
          authUserId: 'u1',
          newStatus: RoadmapStepStatus.inProgress,
          note: encoded,
          changedAt: now,
        ),
      ];
      final restored = StepStudyProgress.decodeLatest(history, 7);
      expect(
        restored.completedConcepts,
        equals({'dart_1_intro', 'dart_2_vars'}),
      );
      expect(restored.openedResources, equals({'https://dart.dev/language'}));
      expect(restored.completedExercises, equals({'dart_ex_1_understand'}));
      expect(restored.notes, equals('Reviewed variables and final.'));
      expect(
        restored.reflections['dart_ex_1_understand'],
        equals('Null safety prevents crashes.'),
      );
    });
  });

  testWidgets(
    'RoadmapStepScreen renders cleanly on mobile (320px) and desktop (1100px)',
    (tester) async {
      final now = DateTime.now().toUtc();
      final step = LearningRoadmapStep(
        id: 1,
        roadmapId: 1,
        authUserId: 'preview',
        title: 'Dart fundamentals & null safety',
        description: 'Learn typed functions, classes, and null safety.',
        learningObjective: 'Write clean null-safe Dart programs.',
        relatedSkillName: 'Dart',
        stepOrder: 0,
        status: RoadmapStepStatus.pending,
        createdAt: now,
        updatedAt: now,
      );

      for (final size in [const Size(320, 800), const Size(1100, 800)]) {
        tester.view.physicalSize = size;
        tester.view.devicePixelRatio = 1.0;

        await tester.pumpWidget(
          MaterialApp(
            home: RoadmapStepScreen(
              roadmapId: null,
              roadmapTitle: 'Flutter & Dart App Builder',
              step: step,
              stepIndex: 0,
              totalSteps: 3,
              isPreview: true,
            ),
          ),
        );
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull);
        expect(find.text('Dart fundamentals & null safety'), findsOneWidget);

        // Switch to Lesson tab and confirm concepts render without overflow.
        await tester.tap(find.text('Lesson').first);
        await tester.pumpAndSettle();
        expect(find.text('1. Introduction to Dart'), findsOneWidget);
        expect(tester.takeException(), isNull);
      }

      addTearDown(tester.view.reset);
    },
  );
}
