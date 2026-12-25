import 'dart:convert';

import '../ai/gemini_http_client.dart';
import '../generated/protocol.dart';
import 'roadmap_planner.dart';

/// Real Gemini-backed implementation of [RoadmapPlanner].
///
/// Produces ordered draft learning steps (prerequisites, learning activities,
/// practical exercises, project-based milestones, and completion criteria)
/// strictly grounded in caller goals, skills, and optional project context.
/// Never invents URLs, courses, certifications, or completed evidence.
class GeminiRoadmapPlanner implements RoadmapPlanner {
  final GeminiJsonClient client;
  final ProjectWorkspace? projectContext;

  const GeminiRoadmapPlanner({
    required this.client,
    this.projectContext,
  });

  @override
  String get plannerId => 'gemini:${client.config.model}';

  static const int _maxSteps = 8;

  static const String _systemInstruction = '''
You are SkillBridge's adaptive learning roadmap designer.
Design a clear, ordered, practical draft learning roadmap for the user's goal.

Include, in logical progression:
- Prerequisites / foundational alignment (based on actual recorded skills and experience level)
- Focused learning steps
- Hands-on practical exercises
- Project-based milestones (tying into projectContext if provided)
- Clear completion criteria inside each step's `learningObjective`

STRICT INTEGRITY RULES:
1. Do NOT invent course names, external URLs, links, certifications, or completed work.
2. Distinguish self-reported skills from independently evidenced skills in rationales.
3. Return between 4 and 7 concrete, well-ordered steps.
4. Keep durations realistic qualitative estimates (e.g. "2-3 hours", "1 week").
''';

  static const Map<String, dynamic> _responseSchema = <String, dynamic>{
    'type': 'OBJECT',
    'properties': <String, dynamic>{
      'steps': <String, dynamic>{
        'type': 'ARRAY',
        'items': <String, dynamic>{
          'type': 'OBJECT',
          'properties': <String, dynamic>{
            'title': <String, dynamic>{'type': 'STRING'},
            'description': <String, dynamic>{'type': 'STRING'},
            'learningObjective': <String, dynamic>{'type': 'STRING'},
            'rationale': <String, dynamic>{'type': 'STRING'},
            'relatedSkillName': <String, dynamic>{
              'type': 'STRING',
              'nullable': true,
            },
            'estimatedDuration': <String, dynamic>{
              'type': 'STRING',
              'nullable': true,
            },
          },
          'required': <String>[
            'title',
            'description',
            'learningObjective',
            'rationale',
          ],
        },
      },
    },
    'required': <String>['steps'],
  };

  @override
  Future<List<RoadmapStepDraft>> buildDraftSequence(
    RoadmapPlanningContext context,
  ) async {
    final payload = <String, dynamic>{
      'goal': <String, dynamic>{
        'title': _cap(context.goal.title, 150),
        'description': _cap(context.goal.description, 400),
        'category': _cap(context.goal.category, 80),
        'status': context.goal.status.name,
        'targetDate': context.goal.targetDate
            ?.toIso8601String()
            .split('T')
            .first,
      },
      'profile': context.profile == null
          ? null
          : <String, dynamic>{
              'experienceLevel': context.profile!.experienceLevel.name,
              'areasOfInterest': context.profile!.areasOfInterest
                  .take(8)
                  .map((e) => _cap(e, 60))
                  .toList(),
            },
      'preferences': context.preferences == null
          ? null
          : <String, dynamic>{
              'guidanceStyle': context.preferences!.guidanceStyle.name,
            },
      'skills': context.skills
          .take(15)
          .map(
            (s) => <String, dynamic>{
              'name': _cap(s.skillName, 80),
              'category': _cap(s.technologyCategory, 60),
              'proficiencyDescription': _cap(s.proficiencyDescription, 180),
              'verificationStatus': s.verificationStatus.name,
            },
          )
          .toList(),
      'openRecommendations': context.recommendations
          .take(5)
          .map(
            (r) => <String, dynamic>{
              'title': _cap(r.title, 120),
              'suggestedAction': _cap(r.suggestedAction, 200),
              'priority': r.priority.name,
            },
          )
          .toList(),
      'projectContext': projectContext == null
          ? null
          : <String, dynamic>{
              'title': _cap(projectContext!.title, 120),
              'stage': projectContext!.projectStage.name,
              'problemStatement': _cap(projectContext!.problemStatement, 300),
              'proposedApproach': _cap(projectContext!.proposedApproach, 300),
            },
    };

    final json = await client.generateJson(
      systemInstruction: _systemInstruction,
      userPrompt:
          'Generate an ordered draft learning roadmap for this context:\n${jsonEncode(payload)}',
      responseSchema: _responseSchema,
      temperature: 0.3,
    );

    final rawSteps = json['steps'];
    if (rawSteps is! List || rawSteps.isEmpty) {
      throw SkillBridgeException(
        code: 'ai_invalid_response',
        message: 'Gemini did not return any roadmap steps.',
        retryable: true,
      );
    }

    final drafts = <RoadmapStepDraft>[];
    for (final raw in rawSteps.take(_maxSteps)) {
      if (raw is! Map<String, dynamic>) continue;
      final title = _required(raw['title'], 170);
      final desc = _required(raw['description'], 1900);
      final obj = _required(raw['learningObjective'], 950);
      final rat = _required(raw['rationale'], 1400);
      if (title == null || desc == null || obj == null || rat == null) continue;

      drafts.add(
        RoadmapStepDraft(
          title: title,
          description: desc,
          learningObjective: obj,
          rationale: rat,
          relatedSkillName: _optional(raw['relatedSkillName'], 95),
          estimatedDuration: _optional(raw['estimatedDuration'], 95),
        ),
      );
    }

    if (drafts.isEmpty) {
      throw SkillBridgeException(
        code: 'ai_invalid_response',
        message: 'Gemini roadmap steps failed validation and were discarded.',
        retryable: true,
      );
    }

    return drafts;
  }

  String? _required(Object? raw, int maxLen) {
    if (raw is! String) return null;
    final trimmed = raw.trim();
    if (trimmed.isEmpty) return null;
    return trimmed.length <= maxLen ? trimmed : trimmed.substring(0, maxLen);
  }

  String? _optional(Object? raw, int maxLen) {
    if (raw is! String) return null;
    final trimmed = raw.trim();
    if (trimmed.isEmpty) return null;
    return trimmed.length <= maxLen ? trimmed : trimmed.substring(0, maxLen);
  }

  String _cap(String value, int maxLen) {
    final trimmed = value.trim();
    return trimmed.length <= maxLen ? trimmed : trimmed.substring(0, maxLen);
  }
}
