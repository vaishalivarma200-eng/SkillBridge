import 'dart:convert';

import '../ai/gemini_http_client.dart';
import '../generated/protocol.dart';

/// Validated, zero-score dashboard insight returned by Gemini before
/// deduplicated PostgreSQL persistence.
class DashboardInsightDraft {
  final String provenance;
  final String currentDirection;
  final String recommendedNextAction;
  final String technologyToExplore;
  final String relevantOpportunities;
  final String skillGaps;
  final String roadmapPriority;
  final String projectSuggestion;
  final String upcomingDeadlines;
  final String factsSummary;
  final String unknownsSummary;
  final String contentHash;

  const DashboardInsightDraft({
    required this.provenance,
    required this.currentDirection,
    required this.recommendedNextAction,
    required this.technologyToExplore,
    required this.relevantOpportunities,
    required this.skillGaps,
    required this.roadmapPriority,
    required this.projectSuggestion,
    required this.upcomingDeadlines,
    required this.factsSummary,
    required this.unknownsSummary,
    required this.contentHash,
  });
}

/// Real Gemini-powered consolidated growth intelligence provider.
///
/// Consumes only the caller's actual [DashboardContext] (no PII such as email
/// or authUserId). Enforces strict JSON schema parsing and separates FACTS,
/// SELF-REPORTED information, VERIFIED EVIDENCE, AI SUGGESTIONS, and UNKNOWN
/// INFORMATION. Never invents scores, rankings, URLs, deadlines, or achievements.
class GeminiDashboardInsightProvider {
  final GeminiJsonClient client;

  const GeminiDashboardInsightProvider({required this.client});

  String get providerId => 'gemini:${client.config.model}';

  static const String _systemInstruction = '''
You are SkillBridge's consolidated personal growth intelligence advisor.
Synthesize the caller's actual DashboardContext JSON into concise, honest, actionable dashboard insights.

STRICT INTEGRITY RULES:
1. NEVER invent achievements, completed steps, scores, rankings, deadlines, prizes, URLs, or external sources.
2. Explicitly distinguish:
   - FACTS (recorded goals, counts, dates)
   - SELF-REPORTED skills (`selfReported` / `inProgress`) vs VERIFIED EVIDENCE (`independentlyEvidenced`)
   - `sourceProvided` / `unverified` tech updates & opportunities vs `verified`
   - AI SUGGESTIONS (your recommendations)
   - UNKNOWN INFORMATION (missing data, unconfirmed eligibility, unspecified deadlines)
3. Reference exact recorded titles/dates from the JSON when relevant. If a category is empty in the JSON, state honestly that no records exist yet and suggest one realistic next step.
4. Keep each field concise (1-3 clear sentences). Do NOT include raw JSON, markdown tables, or numerical ratings.
''';

  static const Map<String, dynamic> _responseSchema = <String, dynamic>{
    'type': 'OBJECT',
    'properties': <String, dynamic>{
      'currentDirection': <String, dynamic>{'type': 'STRING'},
      'recommendedNextAction': <String, dynamic>{'type': 'STRING'},
      'technologyToExplore': <String, dynamic>{'type': 'STRING'},
      'relevantOpportunities': <String, dynamic>{'type': 'STRING'},
      'skillGaps': <String, dynamic>{'type': 'STRING'},
      'roadmapPriority': <String, dynamic>{'type': 'STRING'},
      'projectSuggestion': <String, dynamic>{'type': 'STRING'},
      'upcomingDeadlines': <String, dynamic>{'type': 'STRING'},
      'factsSummary': <String, dynamic>{'type': 'STRING'},
      'unknownsSummary': <String, dynamic>{'type': 'STRING'},
    },
    'required': <String>[
      'currentDirection',
      'recommendedNextAction',
      'technologyToExplore',
      'relevantOpportunities',
      'skillGaps',
      'roadmapPriority',
      'projectSuggestion',
      'upcomingDeadlines',
      'factsSummary',
      'unknownsSummary',
    ],
  };

  Future<DashboardInsightDraft> generate(DashboardContext context) async {
    final payload = buildSanitizedPromptPayload(context);
    final userPrompt =
        'Synthesize concise, evidence-aware dashboard insights strictly from this JSON context:\n${jsonEncode(payload)}';

    final json = await client.generateJson(
      systemInstruction: _systemInstruction,
      userPrompt: userPrompt,
      responseSchema: _responseSchema,
      temperature: 0.25,
      maxOutputTokens: 2048,
    );

    final currentDirection = _req(json['currentDirection'], 600);
    final recommendedNextAction = _req(json['recommendedNextAction'], 600);
    final technologyToExplore = _req(json['technologyToExplore'], 600);
    final relevantOpportunities = _req(json['relevantOpportunities'], 600);
    final skillGaps = _req(json['skillGaps'], 600);
    final roadmapPriority = _req(json['roadmapPriority'], 600);
    final projectSuggestion = _req(json['projectSuggestion'], 600);
    final upcomingDeadlines = _req(json['upcomingDeadlines'], 600);
    final factsSummary = _req(json['factsSummary'], 700);
    final unknownsSummary = _req(json['unknownsSummary'], 700);

    if (currentDirection == null ||
        recommendedNextAction == null ||
        factsSummary == null ||
        unknownsSummary == null) {
      throw SkillBridgeException(
        code: 'ai_invalid_response',
        message: 'Gemini returned incomplete dashboard insights.',
        retryable: true,
      );
    }

    final hash = computeContentHash(
      providerId: providerId,
      currentDirection: currentDirection,
      recommendedNextAction: recommendedNextAction,
      contextFingerprint: jsonEncode(payload),
    );

    return DashboardInsightDraft(
      provenance: providerId,
      currentDirection: currentDirection,
      recommendedNextAction: recommendedNextAction,
      technologyToExplore:
          technologyToExplore ?? 'No technology update selected.',
      relevantOpportunities:
          relevantOpportunities ?? 'No upcoming opportunities matched yet.',
      skillGaps: skillGaps ?? 'Review recorded skills against active goals.',
      roadmapPriority:
          roadmapPriority ?? 'No active roadmap steps prioritized.',
      projectSuggestion:
          projectSuggestion ?? 'Create or refine a project workspace.',
      upcomingDeadlines: upcomingDeadlines ?? 'No recorded deadlines found.',
      factsSummary: factsSummary,
      unknownsSummary: unknownsSummary,
      contentHash: hash,
    );
  }

  /// Strips all PII (`authUserId`, names, emails, user IDs) before sending
  /// learner context to Gemini.
  static Map<String, dynamic> buildSanitizedPromptPayload(
    DashboardContext context,
  ) {
    return <String, dynamic>{
      'asOfDate': context.generatedAt.toIso8601String().split('T').first,
      'profile': context.profile == null
          ? null
          : <String, dynamic>{
              'experienceLevel': context.profile!.experienceLevel.name,
              'areasOfInterest': context.profile!.areasOfInterest
                  .take(8)
                  .map((e) => _cap(e, 60))
                  .toList(),
              'preferredTechDomains': context.profile!.preferredTechDomains
                  .take(8)
                  .map((e) => _cap(e, 60))
                  .toList(),
            },
      'goals': context.goals
          .take(8)
          .map(
            (g) => <String, dynamic>{
              'title': _cap(g.title, 100),
              'category': _cap(g.category, 60),
              'status': g.status.name,
              'targetDate': g.targetDate?.toIso8601String().split('T').first,
            },
          )
          .toList(),
      'skills': context.skills
          .take(12)
          .map(
            (s) => <String, dynamic>{
              'name': _cap(s.skillName, 70),
              'category': _cap(s.technologyCategory, 60),
              'verificationStatus': s.verificationStatus.name,
            },
          )
          .toList(),
      'evidencedSkillsCount': context.evidencedSkillsCount,
      'selfReportedSkillsCount': context.selfReportedSkillsCount,
      'recentTechnologyUpdates': context.recentTechnologyUpdates
          .take(6)
          .map(
            (u) => <String, dynamic>{
              'title': _cap(u.title, 110),
              'domain': u.technologyDomain.name,
              'sourceName': _cap(u.sourceName, 60),
              'evidenceStatus': u.evidenceStatus.name,
              'publishedAt': u.publishedAt?.toIso8601String().split('T').first,
            },
          )
          .toList(),
      'upcomingOpportunities': context.upcomingOpportunities
          .take(6)
          .map(
            (o) => <String, dynamic>{
              'title': _cap(o.title, 110),
              'kind': o.opportunityKind.name,
              'organization': _cap(o.organization, 60),
              'deadline': o.applicationDeadline
                  ?.toIso8601String()
                  .split('T')
                  .first,
              'locationMode': o.locationMode,
              'verificationStatus': o.verificationStatus.name,
              'requiredSkills': o.requiredSkills.take(5).toList(),
            },
          )
          .toList(),
      'activeRoadmaps': context.activeRoadmaps
          .take(5)
          .map(
            (r) => <String, dynamic>{
              'title': _cap(r.title, 100),
              'status': r.status.name,
            },
          )
          .toList(),
      'incompleteRoadmapStepsCount': context.incompleteRoadmapStepsCount,
      'projects': context.projects
          .take(5)
          .map(
            (p) => <String, dynamic>{
              'title': _cap(p.title, 100),
              'stage': p.projectStage.name,
            },
          )
          .toList(),
      'activeMilestones': context.activeMilestones
          .take(5)
          .map(
            (m) => <String, dynamic>{
              'title': _cap(m.title, 100),
              'status': m.status.name,
            },
          )
          .toList(),
      'pendingEvidenceCount': context.pendingEvidenceCount,
      'unreadNotificationsCount': context.unreadNotificationsCount,
      'missingDataNotes': context.missingDataNotes,
    };
  }

  /// Computes a deterministic FNV-1a hex fingerprint for duplicate prevention
  /// without needing extra crypto dependencies.
  static String computeContentHash({
    required String providerId,
    required String currentDirection,
    required String recommendedNextAction,
    required String contextFingerprint,
  }) {
    final input =
        '$providerId|$currentDirection|$recommendedNextAction|$contextFingerprint';
    var hash = 0x811c9dc5;
    for (final unit in utf8.encode(input)) {
      hash ^= unit;
      hash = (hash * 0x01000193) & 0xffffffff;
    }
    return hash.toRadixString(16).padLeft(8, '0');
  }

  String? _req(Object? raw, int maxLen) {
    if (raw is! String) return null;
    final t = raw.trim();
    if (t.isEmpty) return null;
    return t.length <= maxLen
        ? t
        : '${t.substring(0, maxLen - 1).trimRight()}…';
  }

  static String _cap(String value, int maxLen) {
    final t = value.trim();
    return t.length <= maxLen ? t : t.substring(0, maxLen);
  }
}
