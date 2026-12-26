import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hello_serverpod/core/learning_catalog.dart';
import 'package:hello_serverpod/widgets/technology_discovery_picker.dart';
import 'package:hello_serverpod_client/hello_serverpod_client.dart';

void main() {
  group('SkillBridgeCatalog', () {
    test('includes all 8 broad domains and all 8 technology categories', () {
      expect(SkillBridgeCatalog.broadDomains.length, equals(8));
      expect(
        SkillBridgeCatalog.categories.map((c) => c.label).toList(),
        equals([
          'Programming',
          'Frontend',
          'Backend',
          'AI / ML',
          'Cloud / DevOps',
          'Database',
          'Security',
          'Data',
        ]),
      );
      expect(
        SkillBridgeCatalog.categoryForTechnology('Flutter'),
        equals('Frontend'),
      );
      expect(
        SkillBridgeCatalog.categoryForTechnology('PostgreSQL'),
        equals('Database'),
      );
      expect(
        SkillBridgeCatalog.categoryForTechnology('Custom Framework X'),
        equals('Custom'),
      );
    });

    test(
      'recommends paths strictly from real interests and live fetched updates',
      () {
        final now = DateTime.now().toUtc();
        final profile = LearnerProfile(
          authUserId: 'u1',
          displayName: 'Test',
          areasOfInterest: ['Python', 'Generative AI'],
          learningPreferences: const [],
          experienceLevel: ExperienceLevel.beginner,
          preferredTechDomains: ['Artificial Intelligence'],
          createdAt: now,
          updatedAt: now,
        );
        final updates = [
          TechnologyUpdate(
            authUserId: 'u1',
            title: 'New open LLM tooling release for Python apps',
            summary: 'Practical updates for Generative AI workflows.',
            content: 'Detailed content',
            sourceName: 'Official Blog',
            sourceUrl: 'https://example.com/llm',
            normalizedSourceUrl: 'https://example.com/llm',
            discoveredAt: now,
            technologyDomain: TechnologyDomain.artificialIntelligence,
            tags: const ['python', 'llm'],
            evidenceStatus: EvidenceStatus.sourceProvided,
            createdAt: now,
            updatedAt: now,
          ),
        ];

        final recs = SkillBridgeCatalog.recommendLearningPaths(
          profile: profile,
          updates: updates,
        );
        expect(recs.first.template.id, equals('ai_python_foundations'));
        expect(recs.first.matchedLiveUpdateCount, equals(1));
        expect(
          recs.first.whySuggested,
          contains('1 of your fetched technology update'),
        );
        expect(
          recs.first.whySuggested,
          isNot(equals(recs.last.whySuggested)),
        );
      },
    );

    test('builds honest 6-question guidance without fabricated trends', () {
      final answers = SkillBridgeCatalog.buildSixQuestionGuidance();
      expect(answers.whatToLearnNext, isNotEmpty);
      expect(answers.whyLearnIt, isNotEmpty);
      expect(answers.missingSkill, contains('not yet listed in your Skills'));
      expect(answers.relevantTrend, contains('No tech updates fetched yet'));
      expect(answers.whatToPracticeNow, isNotEmpty);
      expect(answers.whatToBuildNext, isNotEmpty);
    });

    test(
      'every path includes topic-specific resources (no bare homepages), checkpoints, and suggested study effort',
      () {
        const bareHomepages = {
          'https://www.geeksforgeeks.org/',
          'https://developer.mozilla.org/',
          'https://www.freecodecamp.org/',
        };
        for (final path in SkillBridgeCatalog.learningPaths) {
          final resources = SkillBridgeCatalog.resourcesForPath(path);
          expect(resources.length, greaterThanOrEqualTo(3));
          for (final res in resources) {
            expect(
              bareHomepages.contains(res.url),
              isFalse,
              reason: 'Bare homepage found for ${path.id}: ${res.url}',
            );
            expect(res.url, startsWith('https://'));
          }
          expect(path.whoShouldLearn, isNotEmpty);
          expect(path.officialDocsUrl, startsWith('https://'));
          for (final topic in path.topics) {
            expect(topic.checkpointTask, isNotEmpty);
            expect(topic.estimatedDuration, startsWith('Suggested:'));
          }
        }
      },
    );
  });

  testWidgets(
    'TechnologyDiscoveryPicker searches, selects, and fits 320px width cleanly',
    (tester) async {
      tester.view.physicalSize = const Size(320, 900);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.reset);

      final domains = <String>{};
      final techs = <String, String>{};

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: StatefulBuilder(
                builder: (context, setState) {
                  return TechnologyDiscoveryPicker(
                    selectedDomains: domains,
                    selectedTechFamiliarity: techs,
                    onToggleDomain: (d) => setState(() {
                      if (!domains.add(d)) domains.remove(d);
                    }),
                    onSetTech: (t, f) => setState(() => techs[t] = f),
                    onRemoveTech: (t) => setState(() => techs.remove(t)),
                  );
                },
              ),
            ),
          ),
        ),
      );

      expect(tester.takeException(), isNull);
      expect(find.text('1. Broad technology domains'), findsOneWidget);
      expect(
        find.text('2. Specific technologies & familiarity'),
        findsOneWidget,
      );

      await tester.enterText(
        find.byType(TextField).first,
        'Flutter',
      );
      await tester.pump();
      final flutterChip = find.widgetWithText(FilterChip, 'Flutter');
      expect(flutterChip, findsOneWidget);

      await tester.ensureVisible(flutterChip);
      await tester.pumpAndSettle();
      await tester.tap(flutterChip);
      await tester.pump();
      expect(techs['Flutter'], equals('Beginner'));
      expect(tester.takeException(), isNull);
    },
  );
}
