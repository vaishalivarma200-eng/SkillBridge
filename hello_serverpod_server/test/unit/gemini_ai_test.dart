import 'dart:async';
import 'dart:convert';

import 'package:hello_serverpod_server/src/ai/ai_request_guard.dart';
import 'package:hello_serverpod_server/src/ai/gemini_config.dart';
import 'package:hello_serverpod_server/src/ai/gemini_http_client.dart';
import 'package:hello_serverpod_server/src/generated/protocol.dart';
import 'package:hello_serverpod_server/src/guidance/gemini_guidance_provider.dart';
import 'package:hello_serverpod_server/src/guidance/guidance_reasoning_provider.dart';
import 'package:hello_serverpod_server/src/project_intelligence/gemini_project_analysis_provider.dart';
import 'package:hello_serverpod_server/src/project_intelligence/project_analysis_provider.dart';
import 'package:hello_serverpod_server/src/roadmap/gemini_roadmap_planner.dart';
import 'package:hello_serverpod_server/src/roadmap/roadmap_planner.dart';
import 'package:test/test.dart';

class _MockTransport implements GeminiHttpTransport {
  final Future<GeminiHttpResponse> Function(
    Uri uri,
    Map<String, String> headers,
    String body,
    int attempt,
  )
  handler;

  int callCount = 0;
  Uri? lastUri;
  Map<String, String>? lastHeaders;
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
    callCount += 1;
    lastUri = uri;
    lastHeaders = Map<String, String>.from(headers);
    lastBody = body;
    return handler(uri, headers, body, callCount);
  }
}

String _envelope(Map<String, dynamic> innerJson) => jsonEncode({
  'candidates': [
    {
      'content': {
        'parts': [
          {'text': jsonEncode(innerJson)},
        ],
      },
      'finishReason': 'STOP',
    },
  ],
});

void main() {
  const testSecret = 'test-fake-key-do-not-leak-999';
  const baseConfig = GeminiConfig(
    apiKey: testSecret,
    model: 'gemini-2.5-flash',
    maxRetries: 1,
    retryDelay: Duration(milliseconds: 5),
  );

  group('GeminiConfig', () {
    test('treats empty and placeholder keys as unconfigured', () {
      const empty = GeminiConfig(apiKey: '   ');
      const placeholder = GeminiConfig(apiKey: 'REPLACE_WITH_GEMINI_API_KEY');
      expect(empty.isConfigured, isFalse);
      expect(placeholder.isConfigured, isFalse);
      expect(
        () => empty.requireApiKey(),
        throwsA(
          isA<SkillBridgeException>().having(
            (e) => e.code,
            'code',
            'ai_not_configured',
          ),
        ),
      );
      expect(placeholder.toAiStatus().configured, isFalse);
      expect(baseConfig.toAiStatus().configured, isTrue);
      expect(baseConfig.toAiStatus().message, isNot(contains(testSecret)));
    });
  });

  group('GeminiJsonClient', () {
    test('passes API key in header only and never in request URL', () async {
      final transport = _MockTransport(
        (_, _, _, _) async => GeminiHttpResponse(
          statusCode: 200,
          body: _envelope({'ok': true}),
        ),
      );
      final client = GeminiJsonClient(config: baseConfig, transport: transport);
      final result = await client.generateJson(
        systemInstruction: 'sys',
        userPrompt: 'usr',
        responseSchema: const {'type': 'OBJECT'},
      );
      expect(result['ok'], isTrue);
      expect(transport.lastUri.toString(), isNot(contains(testSecret)));
      expect(transport.lastUri.toString(), isNot(contains('key=')));
      expect(transport.lastHeaders?['x-goog-api-key'], testSecret);
    });

    test(
      'maps 401/403 to ai_auth_error without retrying or leaking key',
      () async {
        final transport = _MockTransport(
          (_, _, _, _) async => const GeminiHttpResponse(
            statusCode: 403,
            body: '{"error":"bad key test-fake-key-do-not-leak-999"}',
          ),
        );
        final client = GeminiJsonClient(
          config: baseConfig,
          transport: transport,
        );
        await expectLater(
          () => client.generateJson(
            systemInstruction: 'sys',
            userPrompt: 'usr',
            responseSchema: const {'type': 'OBJECT'},
          ),
          throwsA(
            isA<SkillBridgeException>()
                .having((e) => e.code, 'code', 'ai_auth_error')
                .having(
                  (e) => e.message,
                  'message',
                  isNot(contains(testSecret)),
                ),
          ),
        );
        expect(transport.callCount, 1);
      },
    );

    test('retries once on 503 then succeeds', () async {
      final transport = _MockTransport((_, _, _, attempt) async {
        if (attempt == 1) {
          return const GeminiHttpResponse(statusCode: 503, body: 'unavailable');
        }
        return GeminiHttpResponse(
          statusCode: 200,
          body: _envelope({'recovered': true}),
        );
      });
      final client = GeminiJsonClient(config: baseConfig, transport: transport);
      final res = await client.generateJson(
        systemInstruction: 's',
        userPrompt: 'u',
        responseSchema: const {'type': 'OBJECT'},
      );
      expect(res['recovered'], isTrue);
      expect(transport.callCount, 2);
    });

    test('bounds 429 retry and throws ai_rate_limited', () async {
      final transport = _MockTransport(
        (_, _, _, _) async =>
            const GeminiHttpResponse(statusCode: 429, body: 'rate limit'),
      );
      final client = GeminiJsonClient(config: baseConfig, transport: transport);
      await expectLater(
        () => client.generateJson(
          systemInstruction: 's',
          userPrompt: 'u',
          responseSchema: const {'type': 'OBJECT'},
        ),
        throwsA(
          isA<SkillBridgeException>().having(
            (e) => e.code,
            'code',
            'ai_rate_limited',
          ),
        ),
      );
      expect(transport.callCount, 2);
    });

    test('handles timeout with bounded retry', () async {
      final transport = _MockTransport(
        (_, _, _, _) => Future<GeminiHttpResponse>.error(
          TimeoutException('mock timeout'),
        ),
      );
      final client = GeminiJsonClient(config: baseConfig, transport: transport);
      await expectLater(
        () => client.generateJson(
          systemInstruction: 's',
          userPrompt: 'u',
          responseSchema: const {'type': 'OBJECT'},
        ),
        throwsA(
          isA<SkillBridgeException>().having(
            (e) => e.code,
            'code',
            'ai_timeout',
          ),
        ),
      );
      expect(transport.callCount, 2);
    });

    test('rejects invalid JSON payload cleanly', () async {
      final transport = _MockTransport(
        (_, _, _, _) async => const GeminiHttpResponse(
          statusCode: 200,
          body: '{"candidates":[{"content":{"parts":[{"text":"not-json"}]}}]}',
        ),
      );
      final client = GeminiJsonClient(config: baseConfig, transport: transport);
      await expectLater(
        () => client.generateJson(
          systemInstruction: 's',
          userPrompt: 'u',
          responseSchema: const {'type': 'OBJECT'},
        ),
        throwsA(
          isA<SkillBridgeException>().having(
            (e) => e.code,
            'code',
            'ai_invalid_response',
          ),
        ),
      );
    });

    test('enforces prompt size limit before making network call', () async {
      final transport = _MockTransport(
        (_, _, _, _) async =>
            const GeminiHttpResponse(statusCode: 200, body: '{}'),
      );
      const tightConfig = GeminiConfig(
        apiKey: testSecret,
        maxPromptChars: 20,
      );
      final client = GeminiJsonClient(
        config: tightConfig,
        transport: transport,
      );
      await expectLater(
        () => client.generateJson(
          systemInstruction: 'system instruction long',
          userPrompt: 'user prompt too long',
          responseSchema: const {'type': 'OBJECT'},
        ),
        throwsA(
          isA<SkillBridgeException>().having(
            (e) => e.code,
            'code',
            'ai_prompt_too_large',
          ),
        ),
      );
      expect(transport.callCount, 0);
    });
  });

  group('Gemini providers & guard', () {
    final now = DateTime.utc(2026, 12, 24, 12, 0);

    test(
      'GeminiGuidanceProvider omits auth IDs and drops hallucinated record IDs',
      () async {
        final transport = _MockTransport(
          (_, _, _, _) async => GeminiHttpResponse(
            statusCode: 200,
            body: _envelope({
              'recommendations': [
                {
                  'title': 'Practice Serverpod integration tests',
                  'explanation':
                      'Your Flutter UI skill is selfReported and your goal targets Dart backend mastery.',
                  'recommendationType': 'learnSkill',
                  'suggestedAction':
                      'Build one authenticated endpoint test suite.',
                  'priority': 'important',
                  'relatedLearningGoalId': 42,
                  'relatedTechnologyUpdateId': 9999,
                },
              ],
            }),
          ),
        );
        final provider = GeminiGuidanceProvider(
          client: GeminiJsonClient(config: baseConfig, transport: transport),
        );
        final drafts = await provider.generate(
          GuidanceInputContext(
            authUserId: 'secret-user-uuid-xyz',
            nowUtc: now,
            profile: null,
            preferences: null,
            skills: [
              UserSkill(
                id: 1,
                profileId: 1,
                authUserId: 'secret-user-uuid-xyz',
                skillName: 'Flutter UI',
                technologyCategory: 'Mobile',
                proficiencyDescription: 'Builds layouts',
                evidenceType: SkillEvidenceType.none,
                verificationStatus: SkillVerificationStatus.selfReported,
                createdAt: now,
                updatedAt: now,
              ),
            ],
            goals: [
              LearningGoal(
                id: 42,
                authUserId: 'secret-user-uuid-xyz',
                title: 'Master Serverpod',
                description: 'Backend APIs',
                category: 'Backend',
                status: GoalStatus.active,
                createdAt: now,
                updatedAt: now,
              ),
            ],
            technologyUpdates: const [],
          ),
        );

        expect(drafts, hasLength(1));
        expect(drafts.first.relatedLearningGoalId, 42);
        expect(drafts.first.relatedTechnologyUpdateId, isNull);
        expect(drafts.first.ruleId, startsWith('gemini:gemini-2.5-flash:'));
        expect(
          drafts.first.buildDedupKey('u'),
          contains('|gemini:gemini-2.5-flash:'),
        );
        expect(transport.lastBody, isNot(contains('secret-user-uuid-xyz')));
      },
    );

    test(
      'GeminiProjectAnalysisProvider separates sections and stamps provenance',
      () async {
        final transport = _MockTransport(
          (_, _, _, _) async => GeminiHttpResponse(
            statusCode: 200,
            body: _envelope({
              'facts': ['Workspace targets solo learners.'],
              'assumptions': ['Learners have internet connectivity.'],
              'suggestions': ['Start with a modular monolith.'],
              'unknowns': ['Monthly hosting budget is unspecified.'],
            }),
          ),
        );
        final provider = GeminiProjectAnalysisProvider(
          client: GeminiJsonClient(config: baseConfig, transport: transport),
          analysisType: ProjectAnalysisType.architectureTradeoffs,
        );
        final ws = ProjectWorkspace(
          id: 5,
          authUserId: 'u1',
          title: 'SkillBridge MVP',
          problemStatement: 'Keep learning aligned with tech shifts',
          targetUsers: 'Solo learners',
          currentAlternatives: 'Manual notes',
          proposedApproach: 'Serverpod + Flutter',
          projectStage: ProjectStage.planning,
          createdAt: now,
          updatedAt: now,
        );
        final draft = await provider.analyze(
          ProjectAnalysisContext(
            authUserId: 'u1',
            workspace: ws,
            profile: null,
            skills: const [],
            relatedGoal: null,
          ),
        );
        expect(draft.facts, hasLength(1));
        expect(draft.assumptions, hasLength(1));
        expect(draft.suggestions, hasLength(1));
        expect(draft.unknowns, hasLength(1));
        expect(
          draft.evidenceReferences,
          contains('provider:gemini:gemini-2.5-flash'),
        );
      },
    );

    test('GeminiRoadmapPlanner returns validated ordered steps', () async {
      final transport = _MockTransport(
        (_, _, _, _) async => GeminiHttpResponse(
          statusCode: 200,
          body: _envelope({
            'steps': [
              {
                'title': 'Set up local Serverpod schema',
                'description': 'Model goals and verify migration.',
                'learningObjective':
                    'Complete criterion: migration applies cleanly.',
                'rationale': 'Prerequisite for typed endpoints.',
                'relatedSkillName': 'Serverpod',
                'estimatedDuration': '2 hours',
              },
            ],
          }),
        ),
      );
      final planner = GeminiRoadmapPlanner(
        client: GeminiJsonClient(config: baseConfig, transport: transport),
      );
      final steps = await planner.buildDraftSequence(
        RoadmapPlanningContext(
          authUserId: 'u1',
          goal: LearningGoal(
            id: 7,
            authUserId: 'u1',
            title: 'Build Backend',
            description: 'Serverpod APIs',
            category: 'Backend',
            status: GoalStatus.active,
            createdAt: now,
            updatedAt: now,
          ),
          profile: null,
          preferences: null,
          skills: const [],
          recommendations: const [],
        ),
      );
      expect(planner.plannerId, 'gemini:gemini-2.5-flash');
      expect(steps, hasLength(1));
      expect(steps.first.estimatedDuration, '2 hours');
    });

    test('AiRequestGuard enforces cooldown and prevents duplicates', () async {
      final guard = AiRequestGuard(cooldown: const Duration(seconds: 30));
      final value = await guard.run(
        authUserId: 'u1',
        featureKey: 'guidance_ai',
        action: () async => 'ok',
      );
      expect(value, 'ok');
      await expectLater(
        () => guard.run(
          authUserId: 'u1',
          featureKey: 'guidance_ai',
          action: () async => 'second',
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
