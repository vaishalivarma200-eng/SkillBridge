import 'dart:convert';

import '../ai/gemini_http_client.dart';
import '../generated/protocol.dart';
import 'project_analysis_provider.dart';

/// Validated AI-generated draft for a [ProjectPlan] before persistence.
class ProjectPlanDraft {
  final String title;
  final String architectureDescription;
  final List<String> suggestedTechnologyStack;
  final String mvpScope;
  final List<String> dependencies;
  final List<String> risks;
  final List<String> validationQuestions;

  const ProjectPlanDraft({
    required this.title,
    required this.architectureDescription,
    required this.suggestedTechnologyStack,
    required this.mvpScope,
    required this.dependencies,
    required this.risks,
    required this.validationQuestions,
  });
}

/// Real Gemini-backed implementation of [ProjectAnalysisProvider].
///
/// Strictly separates **facts** (user-provided context only), **assumptions**,
/// **suggestions** (approaches, architecture, MVP, scalability), and
/// **unknowns**. Never fabricates market research, costs, or benchmarks.
class GeminiProjectAnalysisProvider implements ProjectAnalysisProvider {
  final GeminiJsonClient client;
  final ProjectAnalysisType analysisType;
  final List<ProjectAnalysis> existingAnalyses;

  const GeminiProjectAnalysisProvider({
    required this.client,
    this.analysisType = ProjectAnalysisType.problemFraming,
    this.existingAnalyses = const [],
  });

  @override
  String get providerId => 'gemini:${client.config.model}';

  static const String _analysisSystemInstruction = '''
You are SkillBridge's senior software architecture & project intelligence reviewer.
Analyse the provided project workspace JSON strictly and honestly.

Cover as relevant to the requested analysisType:
- Problem understanding & decomposition
- Possible solution approaches & trade-offs
- Technical architecture & stack considerations
- Feasibility, risks, assumptions, MVP scope, and scalability considerations

STRICT INTEGRITY RULES:
1. `facts`: ONLY restate concrete information explicitly supplied by the user (workspace fields, skills with verification status, goal). Never invent market stats, pricing, user counts, or benchmarks.
2. `assumptions`: Explicitly list every unverified assumption required by the proposed approach.
3. `suggestions`: Actionable decomposition, architecture, stack, MVP, and scalability ideas.
4. `unknowns`: Open feasibility questions, constraints, or missing evidence the learner must validate.
5. Never claim assumptions are verified facts. Never fabricate URLs.
''';

  static const Map<String, dynamic> _analysisSchema = <String, dynamic>{
    'type': 'OBJECT',
    'properties': <String, dynamic>{
      'facts': <String, dynamic>{
        'type': 'ARRAY',
        'items': <String, dynamic>{'type': 'STRING'},
      },
      'assumptions': <String, dynamic>{
        'type': 'ARRAY',
        'items': <String, dynamic>{'type': 'STRING'},
      },
      'suggestions': <String, dynamic>{
        'type': 'ARRAY',
        'items': <String, dynamic>{'type': 'STRING'},
      },
      'unknowns': <String, dynamic>{
        'type': 'ARRAY',
        'items': <String, dynamic>{'type': 'STRING'},
      },
    },
    'required': <String>['facts', 'assumptions', 'suggestions', 'unknowns'],
  };

  static const String _planSystemInstruction = '''
You are SkillBridge's senior software architect helping a learner draft a practical MVP ProjectPlan.
Produce a realistic, minimal architecture and MVP plan grounded in the user's project workspace and recorded skills.

STRICT INTEGRITY RULES:
1. Never invent external URLs, costs, pricing guarantees, or fake benchmarks.
2. Clearly address feasibility, risks, dependencies, scalability considerations, and concrete validation questions.
3. Keep every list concise (3 to 8 focused items per array).
4. Tailor complexity to the learner's recorded experience level and skills (noting self-reported vs independently evidenced).
''';

  static const Map<String, dynamic> _planSchema = <String, dynamic>{
    'type': 'OBJECT',
    'properties': <String, dynamic>{
      'title': <String, dynamic>{'type': 'STRING'},
      'architectureDescription': <String, dynamic>{'type': 'STRING'},
      'suggestedTechnologyStack': <String, dynamic>{
        'type': 'ARRAY',
        'items': <String, dynamic>{'type': 'STRING'},
      },
      'mvpScope': <String, dynamic>{'type': 'STRING'},
      'dependencies': <String, dynamic>{
        'type': 'ARRAY',
        'items': <String, dynamic>{'type': 'STRING'},
      },
      'risks': <String, dynamic>{
        'type': 'ARRAY',
        'items': <String, dynamic>{'type': 'STRING'},
      },
      'validationQuestions': <String, dynamic>{
        'type': 'ARRAY',
        'items': <String, dynamic>{'type': 'STRING'},
      },
    },
    'required': <String>[
      'title',
      'architectureDescription',
      'suggestedTechnologyStack',
      'mvpScope',
      'dependencies',
      'risks',
      'validationQuestions',
    ],
  };

  @override
  Future<ProjectAnalysisDraft> analyze(ProjectAnalysisContext context) async {
    final payload = _buildContextJson(context);
    payload['requestedAnalysisType'] = analysisType.name;

    final json = await client.generateJson(
      systemInstruction: _analysisSystemInstruction,
      userPrompt:
          'Generate a structured analysis separating facts, assumptions, suggestions, and unknowns:\n${jsonEncode(payload)}',
      responseSchema: _analysisSchema,
      temperature: 0.25,
    );

    final facts = _stringList(json['facts'], maxItems: 10, maxItemLen: 350);
    final assumptions = _stringList(
      json['assumptions'],
      maxItems: 10,
      maxItemLen: 350,
    );
    final suggestions = _stringList(
      json['suggestions'],
      maxItems: 10,
      maxItemLen: 350,
    );
    final unknowns = _stringList(
      json['unknowns'],
      maxItems: 10,
      maxItemLen: 350,
    );

    if (facts.isEmpty && suggestions.isEmpty) {
      throw SkillBridgeException(
        code: 'ai_invalid_response',
        message: 'Gemini returned an incomplete project analysis.',
        retryable: true,
      );
    }

    return ProjectAnalysisDraft(
      analysisType: analysisType,
      facts: facts,
      assumptions: assumptions,
      suggestions: suggestions,
      unknowns: unknowns,
      evidenceReferences: <String>['provider:$providerId'],
    );
  }

  /// Generates a structured [ProjectPlanDraft] (architecture, stack, MVP,
  /// dependencies, risks, validation questions) grounded in [context].
  Future<ProjectPlanDraft> generateProjectPlanDraft(
    ProjectAnalysisContext context, {
    String? requestedTitle,
  }) async {
    final payload = _buildContextJson(context);
    if (requestedTitle != null && requestedTitle.trim().isNotEmpty) {
      payload['requestedPlanTitle'] = _cap(requestedTitle, 140);
    }

    final json = await client.generateJson(
      systemInstruction: _planSystemInstruction,
      userPrompt:
          'Draft a realistic, skill-aware MVP project plan for this workspace:\n${jsonEncode(payload)}',
      responseSchema: _planSchema,
      temperature: 0.25,
    );

    final title = _requiredText(json['title'], 170);
    final arch = _requiredText(json['architectureDescription'], 3800);
    final mvp = _requiredText(json['mvpScope'], 3800);
    if (title == null || arch == null || mvp == null) {
      throw SkillBridgeException(
        code: 'ai_invalid_response',
        message: 'Gemini returned an incomplete project plan draft.',
        retryable: true,
      );
    }

    return ProjectPlanDraft(
      title: requestedTitle != null && requestedTitle.trim().isNotEmpty
          ? _cap(requestedTitle, 170)
          : title,
      architectureDescription: arch,
      suggestedTechnologyStack: _stringList(
        json['suggestedTechnologyStack'],
        maxItems: 12,
        maxItemLen: 120,
      ),
      mvpScope: mvp,
      dependencies: _stringList(
        json['dependencies'],
        maxItems: 10,
        maxItemLen: 260,
      ),
      risks: _stringList(json['risks'], maxItems: 10, maxItemLen: 260),
      validationQuestions: _stringList(
        json['validationQuestions'],
        maxItems: 10,
        maxItemLen: 260,
      ),
    );
  }

  Map<String, dynamic> _buildContextJson(ProjectAnalysisContext context) {
    final ws = context.workspace;
    return <String, dynamic>{
      'workspace': <String, dynamic>{
        'title': _cap(ws.title, 150),
        'stage': ws.projectStage.name,
        'problemStatement': _cap(ws.problemStatement, 800),
        'targetUsers': _cap(ws.targetUsers, 400),
        'currentAlternatives': _cap(ws.currentAlternatives, 500),
        'proposedApproach': _cap(ws.proposedApproach, 800),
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
      'skills': context.skills
          .take(15)
          .map(
            (s) => <String, dynamic>{
              'name': _cap(s.skillName, 80),
              'category': _cap(s.technologyCategory, 60),
              'verificationStatus': s.verificationStatus.name,
            },
          )
          .toList(),
      'relatedGoal': context.relatedGoal == null
          ? null
          : <String, dynamic>{
              'title': _cap(context.relatedGoal!.title, 120),
              'category': _cap(context.relatedGoal!.category, 60),
              'status': context.relatedGoal!.status.name,
            },
      'priorAnalyses': existingAnalyses
          .take(3)
          .map(
            (a) => <String, dynamic>{
              'type': a.analysisType.name,
              'findings': _cap(a.findings, 300),
              'assumptions': _cap(a.assumptions, 250),
              'limitations': _cap(a.limitations, 250),
            },
          )
          .toList(),
    };
  }

  String? _requiredText(Object? raw, int maxLen) {
    if (raw is! String) return null;
    final trimmed = raw.trim();
    if (trimmed.isEmpty) return null;
    return trimmed.length <= maxLen ? trimmed : trimmed.substring(0, maxLen);
  }

  List<String> _stringList(
    Object? raw, {
    required int maxItems,
    required int maxItemLen,
  }) {
    if (raw is! List) return const [];
    final out = <String>[];
    for (final entry in raw) {
      if (entry is String && entry.trim().isNotEmpty) {
        out.add(_cap(entry, maxItemLen));
        if (out.length >= maxItems) break;
      }
    }
    return out;
  }

  String _cap(String value, int maxLen) {
    final trimmed = value.trim();
    return trimmed.length <= maxLen ? trimmed : trimmed.substring(0, maxLen);
  }
}
