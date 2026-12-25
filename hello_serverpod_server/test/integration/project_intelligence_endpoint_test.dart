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
  withServerpod('Given ProjectIntelligence endpoint', (
    sessionBuilder,
    endpoints,
  ) {
    final userA = UuidValue.fromString('11111111-1111-4111-8111-111111111111');
    final userB = UuidValue.fromString('22222222-2222-4222-8222-222222222222');

    test('rejects unauthenticated requests', () async {
      await expectLater(
        () => endpoints.projectIntelligence.getWorkspaces(sessionBuilder),
        throwsA(isA<ServerpodUnauthenticatedException>()),
      );
    });

    test(
      'enforces ownership across workspaces, analyses, plans, and goals',
      () async {
        final sessionA = _authenticated(sessionBuilder, userA);
        final sessionB = _authenticated(sessionBuilder, userB);

        final goalA = await endpoints.learningGoal.createGoal(
          sessionA,
          title: 'Build Local AI Tool',
          description: 'Ship a calm local-first assistant.',
          category: 'AI',
        );
        final wsA = await endpoints.projectIntelligence.createWorkspace(
          sessionA,
          title: 'FieldNotes Vault',
          problemStatement: 'Scattered technical notes lose source context.',
          targetUsers: 'Independent engineers and researchers',
          currentAlternatives: 'Plain markdown grep or cloud-only note apps',
          proposedApproach: 'Offline indexing with explicit source citations',
          relatedLearningGoalId: goalA.id,
        );

        // User B cannot view, link, or mutate User A's workspace or goal.
        await expectLater(
          () =>
              endpoints.projectIntelligence.getWorkspaceById(sessionB, wsA.id!),
          throwsA(
            isA<SkillBridgeException>().having(
              (e) => e.code,
              'code',
              'workspace_not_found',
            ),
          ),
        );
        await expectLater(
          () => endpoints.projectIntelligence.linkProjectToLearningGoal(
            sessionB,
            wsA.id!,
            goalA.id!,
          ),
          throwsA(
            isA<SkillBridgeException>().having(
              (e) => e.code,
              'code',
              'workspace_not_found',
            ),
          ),
        );

        // Invalid evidence URL scheme rejected cleanly.
        await expectLater(
          () => endpoints.projectIntelligence.addProjectAnalysis(
            sessionA,
            workspaceId: wsA.id!,
            analysisType: ProjectAnalysisType.feasibilityReview,
            findings: 'Local SQLite fits single-user note scale.',
            assumptions: 'Most vaults stay under 50k markdown files.',
            limitations: 'Not benchmarked on mobile storage yet.',
            evidenceReferences: ['ftp://invalid.example.com/notes'],
          ),
          throwsA(
            isA<SkillBridgeException>()
                .having((e) => e.code, 'code', 'validation_error')
                .having((e) => e.field, 'field', 'evidenceReferences'),
          ),
        );

        final analysis = await endpoints.projectIntelligence.addProjectAnalysis(
          sessionA,
          workspaceId: wsA.id!,
          analysisType: ProjectAnalysisType.feasibilityReview,
          findings: 'Local SQLite fits single-user note scale.',
          assumptions: 'Most vaults stay under 50k markdown files.',
          limitations: 'Not benchmarked on mobile storage yet.',
          evidenceReferences: ['https://example.com/sqlite-fts-docs'],
        );
        expect(analysis.workspaceId, wsA.id);

        final deleted = await endpoints.projectIntelligence.deleteWorkspace(
          sessionA,
          wsA.id!,
        );
        expect(deleted.id, wsA.id);
      },
    );

    test(
      'creates draft roadmap from project plan without modifying active roadmap',
      () async {
        final sessionA = _authenticated(sessionBuilder, userA);

        final goal = await endpoints.learningGoal.createGoal(
          sessionA,
          title: 'Master Local RAG',
          description: 'Understand retrieval grounding.',
          category: 'AI',
        );
        final activeRoadmap = await endpoints.roadmap.createRoadmap(
          sessionA,
          title: 'Existing Active Roadmap',
          description: 'Must stay untouched.',
          relatedLearningGoalId: goal.id,
          status: RoadmapStatus.active,
        );

        final ws = await endpoints.projectIntelligence.createWorkspace(
          sessionA,
          title: 'Citation Engine',
          problemStatement: 'Prevent unsupported claims in research summaries.',
          targetUsers: 'Students and analysts',
          currentAlternatives: 'Manual citation cross-checking',
          proposedApproach: 'Require verbatim excerpts before synthesis',
          relatedLearningGoalId: goal.id,
        );
        final plan = await endpoints.projectIntelligence.createProjectPlan(
          sessionA,
          workspaceId: ws.id!,
          title: 'Citation Engine MVP',
          architectureDescription: 'Serverpod backend + PostgreSQL storage.',
          suggestedTechnologyStack: ['Dart', 'Serverpod 4.2.0', 'PostgreSQL'],
          mvpScope: 'Store documents and verify exact passage quotes.',
          dependencies: ['Local PostgreSQL database'],
          risks: ['Long documents may require chunk tuning'],
          validationQuestions: ['Do users find excerpt links trustworthy?'],
        );

        final draft = await endpoints.projectIntelligence
            .createRoadmapDraftFromProjectPlan(
              sessionA,
              projectPlanId: plan.id!,
            );

        expect(draft.roadmap.status, RoadmapStatus.draft);
        expect(draft.roadmap.id, isNot(activeRoadmap.id));
        expect(draft.steps.length, 4);
        expect(draft.history.length, 4);

        final reloadedActive = await endpoints.roadmap.getRoadmapById(
          sessionA,
          activeRoadmap.id!,
        );
        expect(reloadedActive.roadmap.status, RoadmapStatus.active);
        expect(reloadedActive.roadmap.title, 'Existing Active Roadmap');
      },
    );
  });
}
