import 'package:serverpod/serverpod.dart';

import '../ai/ai_request_guard.dart';
import '../ai/gemini_config.dart';
import '../ai/gemini_http_client.dart';
import '../generated/protocol.dart';
import '../shared/skillbridge_auth.dart';
import 'gemini_guidance_provider.dart';
import 'guidance_reasoning_provider.dart';
import 'rule_based_guidance_provider.dart';

/// Orchestrates contextual guidance loading, deterministic generation,
/// ownership validation, deduplicated history preservation, and safe status
/// transitions.
///
/// Never mutates a user's profile, preferences, skills, learning goals, or
/// technology updates.
class GuidanceService {
  final GuidanceReasoningProvider provider;

  const GuidanceService({
    this.provider = const RuleBasedGuidanceProvider(),
  });

  static const int _maxTitleLength = 200;
  static const int _maxExplanationLength = 2000;
  static const int _maxActionLength = 1000;
  static final AiRequestGuard _aiGuard = AiRequestGuard();

  /// Generates AI-powered recommendations using real server-side Gemini API.
  ///
  /// Never silently falls back to rule-based output when Gemini is missing,
  /// unreachable, rate-limited, or returns invalid JSON.
  Future<List<GuidanceRecommendation>> generateAiForUser(
    Session session, {
    required String authUserId,
    GeminiHttpTransport? transport,
  }) async {
    return _aiGuard.run(
      authUserId: authUserId,
      featureKey: 'guidance_ai',
      action: () async {
        final config = GeminiConfig.fromSession(session);
        config.requireApiKey();
        final geminiClient = GeminiJsonClient(
          config: config,
          transport: transport ?? const DartIoGeminiHttpTransport(),
        );
        final projects = await ProjectWorkspace.db.find(
          session,
          where: (t) => t.authUserId.equals(authUserId),
          orderBy: (t) => t.updatedAt.desc(),
          limit: 6,
        );
        final aiService = GuidanceService(
          provider: GeminiGuidanceProvider(
            client: geminiClient,
            projects: projects,
          ),
        );
        return aiService.generateForUser(session, authUserId: authUserId);
      },
    );
  }

  /// Generates and stores new non-duplicate recommendations for [authUserId].
  ///
  /// Existing recommendations (including `dismissed` and `completed`) are
  /// preserved verbatim. A rule with an unchanged [dedupKey] is never recreated.
  Future<List<GuidanceRecommendation>> generateForUser(
    Session session, {
    required String authUserId,
  }) async {
    final context = await _loadContext(session, authUserId);
    final drafts = await provider.generate(context);
    if (drafts.isEmpty) {
      return const [];
    }

    final existingRows = await GuidanceRecommendation.db.find(
      session,
      where: (t) => t.authUserId.equals(authUserId),
    );
    final existingKeys = existingRows.map((r) => r.dedupKey).toSet();

    final created = <GuidanceRecommendation>[];
    final now = DateTime.now().toUtc();

    for (final draft in drafts) {
      final dedupKey = draft.buildDedupKey(authUserId);
      if (existingKeys.contains(dedupKey)) {
        continue;
      }

      // Strictly verify related records belong to the authenticated caller.
      if (draft.relatedTechnologyUpdateId != null) {
        final ownedUpdate = await TechnologyUpdate.db.findFirstRow(
          session,
          where: (t) =>
              t.id.equals(draft.relatedTechnologyUpdateId!) &
              t.authUserId.equals(authUserId),
        );
        if (ownedUpdate == null) {
          throw SkillBridgeException(
            code: 'invalid_related_reference',
            message: 'Referenced technology update does not belong to caller.',
            field: 'relatedTechnologyUpdateId',
            retryable: false,
          );
        }
      }
      if (draft.relatedLearningGoalId != null) {
        final ownedGoal = await LearningGoal.db.findFirstRow(
          session,
          where: (t) =>
              t.id.equals(draft.relatedLearningGoalId!) &
              t.authUserId.equals(authUserId),
        );
        if (ownedGoal == null) {
          throw SkillBridgeException(
            code: 'invalid_related_reference',
            message: 'Referenced learning goal does not belong to caller.',
            field: 'relatedLearningGoalId',
            retryable: false,
          );
        }
      }

      final row = await GuidanceRecommendation.db.insertRow(
        session,
        GuidanceRecommendation(
          authUserId: authUserId,
          title: SkillBridgeAuth.requireText(
            draft.title,
            field: 'title',
            maxLength: _maxTitleLength,
          ),
          explanation: SkillBridgeAuth.requireText(
            draft.explanation,
            field: 'explanation',
            maxLength: _maxExplanationLength,
          ),
          recommendationType: draft.recommendationType,
          relatedTechnologyUpdateId: draft.relatedTechnologyUpdateId,
          relatedLearningGoalId: draft.relatedLearningGoalId,
          suggestedAction: SkillBridgeAuth.requireText(
            draft.suggestedAction,
            field: 'suggestedAction',
            maxLength: _maxActionLength,
          ),
          priority: draft.priority,
          status: RecommendationStatus.suggested,
          dedupKey: dedupKey,
          createdAt: now,
          updatedAt: now,
        ),
      );
      existingKeys.add(dedupKey);
      created.add(row);
    }

    session.log(
      'Generated ${created.length} recommendation(s) using ${provider.providerId}',
      level: LogLevel.info,
    );
    return created;
  }

  /// Refreshes guidance by preserving all history, creating only genuinely new
  /// recommendations when underlying data changes, and returning the full
  /// ordered recommendation list for [authUserId].
  Future<List<GuidanceRecommendation>> refreshForUser(
    Session session, {
    required String authUserId,
  }) async {
    await generateForUser(session, authUserId: authUserId);
    return listForUser(session, authUserId: authUserId);
  }

  Future<List<GuidanceRecommendation>> listForUser(
    Session session, {
    required String authUserId,
    RecommendationStatus? status,
    RecommendationType? recommendationType,
    RecommendationPriority? priority,
  }) {
    return GuidanceRecommendation.db.find(
      session,
      where: (t) {
        Expression<dynamic> filter = t.authUserId.equals(authUserId);
        if (status != null) {
          filter = filter & t.status.equals(status);
        }
        if (recommendationType != null) {
          filter = filter & t.recommendationType.equals(recommendationType);
        }
        if (priority != null) {
          filter = filter & t.priority.equals(priority);
        }
        return filter;
      },
      orderBy: (t) => t.createdAt.desc(),
    );
  }

  Future<GuidanceRecommendation> getById(
    Session session, {
    required String authUserId,
    required int id,
  }) {
    return _requireOwned(session, authUserId: authUserId, id: id);
  }

  Future<GuidanceRecommendation> updateStatus(
    Session session, {
    required String authUserId,
    required int id,
    required RecommendationStatus nextStatus,
  }) async {
    final existing = await _requireOwned(
      session,
      authUserId: authUserId,
      id: id,
    );

    if (existing.status == nextStatus) {
      return existing;
    }

    if (!_isValidTransition(existing.status, nextStatus)) {
      throw SkillBridgeException(
        code: 'invalid_status_transition',
        message:
            'Cannot transition recommendation from ${existing.status.name} to ${nextStatus.name}.',
        field: 'status',
        retryable: false,
      );
    }

    existing.status = nextStatus;
    existing.updatedAt = DateTime.now().toUtc();

    final updated = await GuidanceRecommendation.db.updateRow(
      session,
      existing,
      columns: (t) => [t.status, t.updatedAt],
    );
    session.log(
      'Updated GuidanceRecommendation #${updated.id} status to ${nextStatus.name}',
      level: LogLevel.info,
    );
    return updated;
  }

  bool _isValidTransition(
    RecommendationStatus current,
    RecommendationStatus next,
  ) {
    switch (current) {
      case RecommendationStatus.suggested:
        return next == RecommendationStatus.accepted ||
            next == RecommendationStatus.dismissed;
      case RecommendationStatus.accepted:
        return next == RecommendationStatus.completed ||
            next == RecommendationStatus.dismissed;
      case RecommendationStatus.dismissed:
      case RecommendationStatus.completed:
        return false;
    }
  }

  Future<GuidanceInputContext> _loadContext(
    Session session,
    String authUserId,
  ) async {
    final profile = await LearnerProfile.db.findFirstRow(
      session,
      where: (t) => t.authUserId.equals(authUserId),
    );
    final preferences = await UserPreferences.db.findFirstRow(
      session,
      where: (t) => t.authUserId.equals(authUserId),
    );
    final skills = await UserSkill.db.find(
      session,
      where: (t) => t.authUserId.equals(authUserId),
      orderBy: (t) => t.updatedAt.desc(),
    );
    final goals = await LearningGoal.db.find(
      session,
      where: (t) => t.authUserId.equals(authUserId),
      orderBy: (t) => t.createdAt.desc(),
    );
    final updates = await TechnologyUpdate.db.find(
      session,
      where: (t) => t.authUserId.equals(authUserId),
      orderBy: (t) => t.discoveredAt.desc(),
    );

    return GuidanceInputContext(
      authUserId: authUserId,
      nowUtc: DateTime.now().toUtc(),
      profile: profile,
      preferences: preferences,
      skills: skills,
      goals: goals,
      technologyUpdates: updates,
    );
  }

  Future<GuidanceRecommendation> _requireOwned(
    Session session, {
    required String authUserId,
    required int id,
  }) async {
    if (id <= 0) {
      throw SkillBridgeException(
        code: 'invalid_recommendation_id',
        message: 'Recommendation ID must be a positive integer.',
        field: 'id',
        retryable: false,
      );
    }

    final row = await GuidanceRecommendation.db.findFirstRow(
      session,
      where: (t) => t.id.equals(id) & t.authUserId.equals(authUserId),
    );
    if (row == null) {
      throw SkillBridgeException(
        code: 'recommendation_not_found',
        message: 'No recommendation found for ID $id.',
        field: 'id',
        retryable: false,
      );
    }
    return row;
  }
}
