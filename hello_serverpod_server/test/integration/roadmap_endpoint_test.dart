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
  withServerpod('Given Roadmap endpoint', (sessionBuilder, endpoints) {
    final userA = UuidValue.fromString('11111111-1111-4111-8111-111111111111');
    final userB = UuidValue.fromString('22222222-2222-4222-8222-222222222222');

    test('rejects unauthenticated requests', () async {
      await expectLater(
        () => endpoints.roadmap.getRoadmaps(sessionBuilder),
        throwsA(isA<ServerpodUnauthenticatedException>()),
      );
    });

    test(
      'enforces ownership on roadmaps, goals, and step reordering',
      () async {
        final sessionA = _authenticated(sessionBuilder, userA);
        final sessionB = _authenticated(sessionBuilder, userB);

        final goalB = await endpoints.learningGoal.createGoal(
          sessionB,
          title: 'Private Goal B',
          description: 'Owned by user B.',
          category: 'Robotics',
        );

        // User A cannot link a roadmap to User B's goal.
        await expectLater(
          () => endpoints.roadmap.createRoadmap(
            sessionA,
            title: 'Invalid link roadmap',
            description: 'Must fail.',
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

        final roadmapA = await endpoints.roadmap.createRoadmap(
          sessionA,
          title: 'Systems Roadmap',
          description: 'Step-by-step systems learning.',
        );
        final step1 = await endpoints.roadmap.addRoadmapStep(
          sessionA,
          roadmapId: roadmapA.id!,
          title: 'Step 1',
          description: 'Memory model',
          learningObjective: 'Understand ownership',
          rationale: 'Foundation first',
        );
        final step2 = await endpoints.roadmap.addRoadmapStep(
          sessionA,
          roadmapId: roadmapA.id!,
          title: 'Step 2',
          description: 'Concurrency',
          learningObjective: 'Handle worker pools',
        );

        // Duplicate or missing step IDs in reorder must be rejected.
        await expectLater(
          () => endpoints.roadmap.reorderRoadmapSteps(
            sessionA,
            roadmapId: roadmapA.id!,
            orderedStepIds: [step1.id!, step1.id!],
          ),
          throwsA(
            isA<SkillBridgeException>().having(
              (e) => e.code,
              'code',
              'validation_error',
            ),
          ),
        );
        await expectLater(
          () => endpoints.roadmap.reorderRoadmapSteps(
            sessionA,
            roadmapId: roadmapA.id!,
            orderedStepIds: [step1.id!],
          ),
          throwsA(
            isA<SkillBridgeException>().having(
              (e) => e.code,
              'code',
              'invalid_step_reorder',
            ),
          ),
        );

        // Valid permutation succeeds.
        final reordered = await endpoints.roadmap.reorderRoadmapSteps(
          sessionA,
          roadmapId: roadmapA.id!,
          orderedStepIds: [step2.id!, step1.id!],
        );
        expect(reordered.map((s) => s.id), [step2.id, step1.id]);
        expect(reordered.first.stepOrder, 0);

        // User B cannot access or mutate User A's roadmap.
        await expectLater(
          () => endpoints.roadmap.getRoadmapById(sessionB, roadmapA.id!),
          throwsA(
            isA<SkillBridgeException>().having(
              (e) => e.code,
              'code',
              'roadmap_not_found',
            ),
          ),
        );
      },
    );

    test(
      'preserves completion history and blocks client resource verification',
      () async {
        final sessionA = _authenticated(sessionBuilder, userA);

        final roadmap = await endpoints.roadmap.createRoadmap(
          sessionA,
          title: 'Edge AI Trail',
          description: 'Practical study plan.',
          status: RoadmapStatus.active,
        );
        final step = await endpoints.roadmap.addRoadmapStep(
          sessionA,
          roadmapId: roadmap.id!,
          title: 'Profile KV-cache',
          description: 'Trace Int4 memory usage.',
          learningObjective: 'Identify allocation bottleneck.',
        );

        // Client cannot attach a resource self-marked verified.
        await expectLater(
          () => endpoints.roadmap.attachResourceToStep(
            sessionA,
            stepId: step.id!,
            title: 'Official Docs',
            description: 'Profiling documentation.',
            resourceUrl: 'https://example.com/docs/profiling',
            resourceType: ResourceType.officialDocumentation,
            technologyDomain: TechnologyDomain.artificialIntelligence,
            sourceName: 'Official Docs',
            verificationStatus: EvidenceStatus.verified,
          ),
          throwsA(
            isA<SkillBridgeException>().having(
              (e) => e.code,
              'code',
              'forbidden_evidence_status',
            ),
          ),
        );

        final resource = await endpoints.roadmap.attachResourceToStep(
          sessionA,
          stepId: step.id!,
          title: 'Official Docs',
          description: 'Profiling documentation.',
          resourceUrl: 'https://example.com/docs/profiling?utm_source=web',
          resourceType: ResourceType.officialDocumentation,
          technologyDomain: TechnologyDomain.artificialIntelligence,
          sourceName: 'Official Docs',
        );
        expect(resource.verificationStatus, EvidenceStatus.sourceProvided);
        expect(
          resource.normalizedResourceUrl,
          'https://example.com/docs/profiling',
        );

        final attached = await endpoints.roadmap.getRoadmapResources(
          sessionA,
          roadmapId: roadmap.id!,
          stepId: step.id,
        );
        expect(attached.map((r) => r.id), [resource.id]);

        // Completing a step stores user-provided evidence and appends immutable history.
        final completed = await endpoints.roadmap.completeRoadmapStep(
          sessionA,
          stepId: step.id!,
          completionEvidence: 'Published local benchmark notes.',
        );
        expect(completed.status, RoadmapStepStatus.completed);
        expect(completed.completedAt, isNotNull);

        final detail = await endpoints.roadmap.getRoadmapById(
          sessionA,
          roadmap.id!,
        );
        expect(detail.history.length, greaterThanOrEqualTo(2));
        expect(
          detail.history.any(
            (h) =>
                h.newStatus == RoadmapStepStatus.completed &&
                h.evidenceSnapshot == 'Published local benchmark notes.',
          ),
          isTrue,
        );
      },
    );

    test(
      'suggested draft roadmap never modifies existing active roadmap',
      () async {
        final sessionA = _authenticated(sessionBuilder, userA);

        final goal = await endpoints.learningGoal.createGoal(
          sessionA,
          title: 'Learn Cloud Architecture',
          description: 'Design resilient services.',
          category: 'Cloud Computing',
        );
        final active = await endpoints.roadmap.createRoadmap(
          sessionA,
          title: 'Active Cloud Plan',
          description: 'User-curated active plan.',
          relatedLearningGoalId: goal.id,
          status: RoadmapStatus.active,
        );

        final draft = await endpoints.roadmap.createSuggestedDraftRoadmap(
          sessionA,
          relatedLearningGoalId: goal.id!,
        );
        expect(draft.roadmap.status, RoadmapStatus.draft);
        expect(draft.roadmap.id, isNot(active.id));
        expect(draft.steps, isNotEmpty);

        // Existing active roadmap remains completely untouched.
        final reloadedActive = await endpoints.roadmap.getRoadmapById(
          sessionA,
          active.id!,
        );
        expect(reloadedActive.roadmap.status, RoadmapStatus.active);
        expect(reloadedActive.roadmap.title, 'Active Cloud Plan');
      },
    );
  });
}
