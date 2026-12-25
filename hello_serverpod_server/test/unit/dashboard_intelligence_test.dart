import 'dart:convert';

import 'package:hello_serverpod_server/src/ai/ai_request_guard.dart';
import 'package:hello_serverpod_server/src/ai/gemini_config.dart';
import 'package:hello_serverpod_server/src/ai/gemini_http_client.dart';
import 'package:hello_serverpod_server/src/dashboard/dashboard_service.dart';
import 'package:hello_serverpod_server/src/dashboard/gemini_dashboard_insight_provider.dart';
import 'package:hello_serverpod_server/src/generated/protocol.dart';
import 'package:test/test.dart';

class _MockTransport implements GeminiHttpTransport {
  final Future<GeminiHttpResponse> Function(String body) handler;
  String? lastBody;

  _MockTransport(this.handler);

  @override
  Future<GeminiHttpResponse> postJson({
    required Uri uri,
    required Map<String, String> headers,
    required String body,
    required Duration timeout,
    required int maxResponseBytes,
  }) {
    lastBody = body;
    return handler(body);
  }
}

String _wrap(Map<String, dynamic> inner) => jsonEncode({
  'candidates': [
    {
      'content': {
        'parts': [
          {'text': jsonEncode(inner)},
        ],
      },
      'finishReason': 'STOP',
    },
  ],
});

void main() {
  final now = DateTime.utc(2026, 12, 24, 12, 0);

  group('DashboardService.computeMissingDataNotes', () {
    test('reports empty categories honestly and flags self-reported skills', () {
      final notes = DashboardService.computeMissingDataNotes(
        hasProfile: false,
        goalsCount: 0,
        skillsCount: 1,
        evidencedSkillsCount: 0,
        techUpdatesCount: 0,
        upcomingOppsCount: 0,
        roadmapsCount: 0,
        projectsCount: 0,
      );
      expect(notes, contains('Learner profile has not been completed yet.'));
      expect(notes, contains('No learning goals recorded yet.'));
      expect(
        notes,
        contains(
          'All recorded skills are currently self-reported (not independently evidenced).',
        ),
      );
      expect(notes, contains('No technology updates synced yet.'));
      expect(notes, contains('No upcoming opportunities tracked yet.'));
      expect(notes, contains('No learning roadmaps created yet.'));
      expect(notes, contains('No project workspaces created yet.'));
    });

    test(
      'omits missing-skill note when independently evidenced skills exist',
      () {
        final notes = DashboardService.computeMissingDataNotes(
          hasProfile: true,
          goalsCount: 1,
          skillsCount: 2,
          evidencedSkillsCount: 1,
          techUpdatesCount: 5,
          upcomingOppsCount: 3,
          roadmapsCount: 1,
          projectsCount: 1,
        );
        expect(notes, isEmpty);
      },
    );
  });

  group('GeminiDashboardInsightProvider', () {
    DashboardContext sampleContext() => DashboardContext(
      generatedAt: now,
      profile: LearnerProfile(
        id: 1,
        authUserId: 'secret-uid-123',
        displayName: 'Private Name Should Not Be Sent',
        areasOfInterest: const ['Flutter'],
        learningPreferences: const ['hands-on'],
        preferredTechDomains: const ['Software Development'],
        experienceLevel: ExperienceLevel.intermediate,
        createdAt: now,
        updatedAt: now,
      ),
      goals: const [],
      skills: [
        UserSkill(
          id: 1,
          profileId: 1,
          authUserId: 'secret-uid-123',
          skillName: 'Flutter UI',
          technologyCategory: 'Mobile',
          proficiencyDescription: 'Builds layouts',
          evidenceType: SkillEvidenceType.none,
          verificationStatus: SkillVerificationStatus.selfReported,
          createdAt: now,
          updatedAt: now,
        ),
      ],
      evidencedSkillsCount: 0,
      selfReportedSkillsCount: 1,
      recentTechnologyUpdates: const [],
      upcomingOpportunities: const [],
      activeRoadmaps: const [],
      incompleteRoadmapStepsCount: 0,
      projects: const [],
      activeMilestones: const [],
      pendingEvidenceCount: 0,
      unreadNotificationsCount: 2,
      missingDataNotes: const ['No learning goals recorded yet.'],
    );

    test(
      'strips PII (authUserId, displayName) and computes deterministic hash',
      () async {
        final transport = _MockTransport(
          (_) async => GeminiHttpResponse(
            statusCode: 200,
            body: _wrap({
              'currentDirection': 'Focusing on Flutter foundations.',
              'recommendedNextAction': 'Create one concrete learning goal.',
              'technologyToExplore': 'No technology updates synced yet.',
              'relevantOpportunities': 'No upcoming opportunities tracked yet.',
              'skillGaps': 'Flutter UI is self-reported only.',
              'roadmapPriority': 'Create a draft roadmap after setting a goal.',
              'projectSuggestion': 'Start a small project workspace.',
              'upcomingDeadlines': 'No deadlines recorded.',
              'factsSummary': '1 self-reported skill recorded; 0 goals.',
              'unknownsSummary': 'No evidenced skills or deadlines yet.',
            }),
          ),
        );
        const cfg = GeminiConfig(
          apiKey: 'fake-test-key',
          model: 'gemini-2.5-flash',
        );
        final provider = GeminiDashboardInsightProvider(
          client: GeminiJsonClient(config: cfg, transport: transport),
        );
        final draft = await provider.generate(sampleContext());
        expect(draft.provenance, 'gemini:gemini-2.5-flash');
        expect(draft.contentHash, hasLength(8));
        expect(transport.lastBody, isNot(contains('secret-uid-123')));
        expect(
          transport.lastBody,
          isNot(contains('Private Name Should Not Be Sent')),
        );

        final hash2 = GeminiDashboardInsightProvider.computeContentHash(
          providerId: draft.provenance,
          currentDirection: draft.currentDirection,
          recommendedNextAction: draft.recommendedNextAction,
          contextFingerprint: jsonEncode(
            GeminiDashboardInsightProvider.buildSanitizedPromptPayload(
              sampleContext(),
            ),
          ),
        );
        expect(hash2, draft.contentHash);
      },
    );

    test('rejects incomplete Gemini JSON response', () async {
      final transport = _MockTransport(
        (_) async => GeminiHttpResponse(
          statusCode: 200,
          body: _wrap({'currentDirection': 'Only one field'}),
        ),
      );
      const cfg = GeminiConfig(
        apiKey: 'fake-test-key',
        model: 'gemini-2.5-flash',
      );
      final provider = GeminiDashboardInsightProvider(
        client: GeminiJsonClient(config: cfg, transport: transport),
      );
      await expectLater(
        () => provider.generate(sampleContext()),
        throwsA(
          isA<SkillBridgeException>().having(
            (e) => e.code,
            'code',
            'ai_invalid_response',
          ),
        ),
      );
    });

    test(
      'throws ai_not_configured when key is absent (no silent fallback)',
      () async {
        const cfg = GeminiConfig(apiKey: null);
        final provider = GeminiDashboardInsightProvider(
          client: GeminiJsonClient(config: cfg),
        );
        await expectLater(
          () => provider.generate(sampleContext()),
          throwsA(
            isA<SkillBridgeException>().having(
              (e) => e.code,
              'code',
              'ai_not_configured',
            ),
          ),
        );
      },
    );

    test('enforces dashboard refresh cooldown via AiRequestGuard', () async {
      final guard = AiRequestGuard(cooldown: const Duration(seconds: 20));
      await guard.run(
        authUserId: 'u1',
        featureKey: 'dashboard_ai',
        action: () async => 'ok',
      );
      await expectLater(
        () => guard.run(
          authUserId: 'u1',
          featureKey: 'dashboard_ai',
          action: () async => 'again',
        ),
        throwsA(
          isA<SkillBridgeException>().having(
            (e) => e.code,
            'code',
            'ai_cooldown_active',
          ),
        ),
      );
    });
  });
}
