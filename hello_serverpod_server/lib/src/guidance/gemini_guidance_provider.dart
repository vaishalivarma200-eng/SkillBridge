import 'dart:convert';

import '../ai/gemini_http_client.dart';
import '../generated/protocol.dart';
import 'guidance_reasoning_provider.dart';

/// Real Gemini-backed implementation of [GuidanceReasoningProvider].
///
/// Consumes only the caller's actual SkillBridge records (no PII such as
/// emails or auth IDs), enforces strict JSON schema parsing, validates all
/// referenced record IDs against the supplied context, and tags every draft's
/// `ruleId` with `gemini:<model>:` so the client can honestly distinguish AI
/// output from deterministic rule-based recommendations.
class GeminiGuidanceProvider implements GuidanceReasoningProvider {
  final GeminiJsonClient client;
  final List<ProjectWorkspace> projects;

  const GeminiGuidanceProvider({
    required this.client,
    this.projects = const [],
  });

  @override
  String get providerId => 'gemini:${client.config.model}';

  static const int _maxRecommendations = 5;
  static const int _maxTitleLength = 180;
  static const int _maxExplanationLength = 1900;
  static const int _maxActionLength = 950;

  static const String _systemInstruction = '''
You are SkillBridge's personalised technology growth advisor.
Your job is to generate practical, explainable learning recommendations strictly from the caller's JSON context.

STRICT INTEGRITY RULES:
1. Do NOT invent achievements, skills, certifications, URLs, courses, prices, rankings, or numerical scores.
2. Clearly distinguish SELF-REPORTED skills (`selfReported` / `inProgress`) from INDEPENDENTLY EVIDENCED skills (`independentlyEvidenced`).
3. Clearly distinguish `sourceProvided` / `unverified` technology updates from `verified` updates. Never claim unverified updates are verified facts.
4. Explain WHY each recommendation matters to this learner's actual goals, skill gaps, projects, or saved technology updates.
5. Only set `relatedLearningGoalId` or `relatedTechnologyUpdateId` to exact integer IDs present in the supplied context; otherwise omit or set null.
6. Include concrete practical exercises where useful. Return 2 to 5 concise, high-value recommendations.
''';

  static const Map<String, dynamic> _responseSchema = <String, dynamic>{
    'type': 'OBJECT',
    'properties': <String, dynamic>{
      'recommendations': <String, dynamic>{
        'type': 'ARRAY',
        'items': <String, dynamic>{
          'type': 'OBJECT',
          'properties': <String, dynamic>{
            'title': <String, dynamic>{'type': 'STRING'},
            'explanation': <String, dynamic>{'type': 'STRING'},
            'recommendationType': <String, dynamic>{
              'type': 'STRING',
              'enum': <String>[
                'learnSkill',
                'exploreTechnology',
                'improveProject',
                'pursueOpportunity',
                'reviewGoal',
                'generalGuidance',
              ],
            },
            'suggestedAction': <String, dynamic>{'type': 'STRING'},
            'priority': <String, dynamic>{
              'type': 'STRING',
              'enum': <String>['low', 'normal', 'important'],
            },
            'relatedLearningGoalId': <String, dynamic>{
              'type': 'INTEGER',
              'nullable': true,
            },
            'relatedTechnologyUpdateId': <String, dynamic>{
              'type': 'INTEGER',
              'nullable': true,
            },
          },
          'required': <String>[
            'title',
            'explanation',
            'recommendationType',
            'suggestedAction',
            'priority',
          ],
        },
      },
    },
    'required': <String>['recommendations'],
  };

  @override
  Future<List<RecommendationDraft>> generate(
    GuidanceInputContext context,
  ) async {
    final validGoalIds = context.goals
        .map((g) => g.id)
        .whereType<int>()
        .toSet();
    final validUpdateIds = context.technologyUpdates
        .map((u) => u.id)
        .whereType<int>()
        .toSet();

    final promptPayload = <String, dynamic>{
      'asOfDate': context.nowUtc.toIso8601String().split('T').first,
      'profile': context.profile == null
          ? null
          : <String, dynamic>{
              'experienceLevel': context.profile!.experienceLevel.name,
              'areasOfInterest': _capList(context.profile!.areasOfInterest, 10),
              'preferredTechDomains': _capList(
                context.profile!.preferredTechDomains,
                10,
              ),
            },
      'preferences': context.preferences == null
          ? null
          : <String, dynamic>{
              'guidanceStyle': context.preferences!.guidanceStyle.name,
              'updateCadence': context.preferences!.updateCadence.name,
            },
      'skills': context.skills
          .take(20)
          .map(
            (s) => <String, dynamic>{
              'name': _cap(s.skillName, 80),
              'category': _cap(s.technologyCategory, 60),
              'proficiencyDescription': _cap(s.proficiencyDescription, 200),
              'verificationStatus': s.verificationStatus.name,
              'evidenceType': s.evidenceType.name,
            },
          )
          .toList(),
      'goals': context.goals
          .take(15)
          .map(
            (g) => <String, dynamic>{
              'id': g.id,
              'title': _cap(g.title, 120),
              'description': _cap(g.description, 240),
              'category': _cap(g.category, 60),
              'status': g.status.name,
              'targetDate': g.targetDate?.toIso8601String().split('T').first,
            },
          )
          .toList(),
      'technologyUpdates': context.technologyUpdates
          .take(10)
          .map(
            (u) => <String, dynamic>{
              'id': u.id,
              'title': _cap(u.title, 120),
              'summary': _cap(u.summary, 240),
              'domain': u.technologyDomain.name,
              'evidenceStatus': u.evidenceStatus.name,
              'sourceName': _cap(u.sourceName, 80),
            },
          )
          .toList(),
      'projects': projects
          .take(6)
          .map(
            (p) => <String, dynamic>{
              'title': _cap(p.title, 100),
              'stage': p.projectStage.name,
              'problemStatement': _cap(p.problemStatement, 200),
              'proposedApproach': _cap(p.proposedApproach, 200),
            },
          )
          .toList(),
    };

    final userPrompt =
        'Analyse the learner context JSON below and produce personalised, grounded recommendations:\n${jsonEncode(promptPayload)}';

    final json = await client.generateJson(
      systemInstruction: _systemInstruction,
      userPrompt: userPrompt,
      responseSchema: _responseSchema,
      temperature: 0.3,
    );

    final rawList = json['recommendations'];
    if (rawList is! List || rawList.isEmpty) {
      throw SkillBridgeException(
        code: 'ai_invalid_response',
        message: 'Gemini did not return any valid recommendations.',
        retryable: true,
      );
    }

    final drafts = <RecommendationDraft>[];
    final stateStamp = context.nowUtc.toIso8601String().substring(0, 16);

    for (final rawItem in rawList.take(_maxRecommendations)) {
      if (rawItem is! Map<String, dynamic>) continue;

      final title = _requiredString(rawItem['title'], _maxTitleLength);
      final explanation = _requiredString(
        rawItem['explanation'],
        _maxExplanationLength,
      );
      final action = _requiredString(
        rawItem['suggestedAction'],
        _maxActionLength,
      );
      if (title == null || explanation == null || action == null) continue;

      final type = _parseRecommendationType(rawItem['recommendationType']);
      final priority = _parsePriority(rawItem['priority']);

      final rawGoalId = rawItem['relatedLearningGoalId'];
      final goalId = rawGoalId is int && validGoalIds.contains(rawGoalId)
          ? rawGoalId
          : null;

      final rawUpdateId = rawItem['relatedTechnologyUpdateId'];
      final updateId =
          rawUpdateId is int && validUpdateIds.contains(rawUpdateId)
          ? rawUpdateId
          : null;

      final slug = _slug(title);
      drafts.add(
        RecommendationDraft(
          ruleId: 'gemini:${client.config.model}:$slug',
          title: title,
          explanation: explanation,
          recommendationType: type,
          relatedLearningGoalId: goalId,
          relatedTechnologyUpdateId: updateId,
          suggestedAction: action,
          priority: priority,
          stateFingerprint: 'ai_$stateStamp',
        ),
      );
    }

    if (drafts.isEmpty) {
      throw SkillBridgeException(
        code: 'ai_invalid_response',
        message:
            'Gemini recommendations failed validation checks and were discarded.',
        retryable: true,
      );
    }

    return drafts;
  }

  RecommendationType _parseRecommendationType(Object? raw) {
    if (raw is String) {
      for (final value in RecommendationType.values) {
        if (value.name == raw) return value;
      }
    }
    return RecommendationType.generalGuidance;
  }

  RecommendationPriority _parsePriority(Object? raw) {
    if (raw is String) {
      for (final value in RecommendationPriority.values) {
        if (value.name == raw) return value;
      }
    }
    return RecommendationPriority.normal;
  }

  String? _requiredString(Object? raw, int maxLen) {
    if (raw is! String) return null;
    final trimmed = raw.trim();
    if (trimmed.isEmpty) return null;
    return trimmed.length <= maxLen ? trimmed : trimmed.substring(0, maxLen);
  }

  String _cap(String value, int maxLen) {
    final trimmed = value.trim();
    return trimmed.length <= maxLen ? trimmed : trimmed.substring(0, maxLen);
  }

  List<String> _capList(List<String> values, int maxItems) =>
      values.take(maxItems).map((v) => _cap(v, 80)).toList();

  String _slug(String input) {
    final cleaned = input
        .toLowerCase()
        .replaceAll(RegExp(r'[^a-z0-9]+'), '_')
        .replaceAll(RegExp(r'^_+|_+$'), '');
    if (cleaned.isEmpty) return 'rec';
    return cleaned.length <= 40 ? cleaned : cleaned.substring(0, 40);
  }
}
