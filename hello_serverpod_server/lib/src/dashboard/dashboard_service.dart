import 'package:serverpod/serverpod.dart';

import '../ai/ai_request_guard.dart';
import '../ai/gemini_config.dart';
import '../ai/gemini_http_client.dart';
import '../generated/protocol.dart';
import '../shared/user_scoped_cache.dart';
import 'gemini_dashboard_insight_provider.dart';

/// Builds the consolidated, user-scoped [DashboardContext] from PostgreSQL and
/// manages explicit, cooldown-guarded Gemini dashboard insight refreshes.
///
/// Uses a strictly user-isolated [UserScopedCache] (60s TTL) invalidated on
/// relevant mutations so repeated dashboard opens avoid redundant DB queries
/// while never serving one user's data to another. Never calls Gemini on reads.
class DashboardService {
  static final AiRequestGuard _aiGuard = AiRequestGuard(
    cooldown: const Duration(seconds: 20),
  );
  static final UserScopedCache<DashboardSnapshot> _snapshotCache =
      UserScopedCache<DashboardSnapshot>(
        ttl: const Duration(seconds: 60),
        maxEntries: 500,
      );

  const DashboardService();

  /// Invalidates the cached dashboard snapshot for [authUserId] only.
  static void invalidateUser(String authUserId) {
    _snapshotCache.invalidate(authUserId);
  }

  /// Returns non-PII cache efficiency metrics for developer diagnostics.
  static ({int entries, int hits, int misses, int invalidations})
  cacheStats() => _snapshotCache.stats();

  Future<DashboardSnapshot> getSnapshot(
    Session session, {
    required String authUserId,
    bool forceRefresh = false,
  }) async {
    final sw = Stopwatch()..start();
    if (!forceRefresh) {
      final cached = _snapshotCache.get(authUserId);
      if (cached != null) {
        sw.stop();
        session.log(
          'Dashboard snapshot served from user-scoped cache in ${sw.elapsedMilliseconds}ms',
          level: LogLevel.debug,
        );
        return cached;
      }
    }

    final context = await buildContext(session, authUserId: authUserId);
    final insights = await DashboardInsight.db.find(
      session,
      where: (t) => t.authUserId.equals(authUserId),
      orderBy: (t) => t.createdAt.desc(),
      limit: 5,
    );
    final aiStatus = GeminiConfig.fromSession(session).toAiStatus();

    final snapshot = DashboardSnapshot(
      context: context,
      latestInsight: insights.isNotEmpty ? insights.first : null,
      aiConfigured: aiStatus.configured,
      aiModel: aiStatus.model,
      previousInsightsCount: insights.length,
    );
    _snapshotCache.set(authUserId, snapshot);
    sw.stop();
    session.log(
      'Dashboard snapshot built from PostgreSQL in ${sw.elapsedMilliseconds}ms',
      level: LogLevel.debug,
    );
    return snapshot;
  }

  Future<List<DashboardInsight>> getInsightHistory(
    Session session, {
    required String authUserId,
    int limit = 10,
  }) {
    final safeLimit = limit < 1 ? 1 : (limit > 30 ? 30 : limit);
    return DashboardInsight.db.find(
      session,
      where: (t) => t.authUserId.equals(authUserId),
      orderBy: (t) => t.createdAt.desc(),
      limit: safeLimit,
    );
  }

  /// Explicitly fetches fresh context, runs Gemini AI (never silently falls
  /// back to rule-based output), deduplicates by `contentHash`, and persists
  /// genuinely new insights while keeping history intact.
  Future<DashboardInsight> refreshAiInsights(
    Session session, {
    required String authUserId,
    GeminiHttpTransport? transport,
  }) {
    return _aiGuard.run(
      authUserId: authUserId,
      featureKey: 'dashboard_ai',
      action: () async {
        final config = GeminiConfig.fromSession(session);
        config.requireApiKey();
        final context = await buildContext(session, authUserId: authUserId);
        final provider = GeminiDashboardInsightProvider(
          client: GeminiJsonClient(
            config: config,
            transport: transport ?? const DartIoGeminiHttpTransport(),
          ),
        );
        final draft = await provider.generate(context);

        final existing = await DashboardInsight.db.findFirstRow(
          session,
          where: (t) =>
              t.authUserId.equals(authUserId) &
              t.contentHash.equals(draft.contentHash),
        );
        if (existing != null) {
          return existing;
        }

        final created = await DashboardInsight.db.insertRow(
          session,
          DashboardInsight(
            authUserId: authUserId,
            provenance: draft.provenance,
            currentDirection: draft.currentDirection,
            recommendedNextAction: draft.recommendedNextAction,
            technologyToExplore: draft.technologyToExplore,
            relevantOpportunities: draft.relevantOpportunities,
            skillGaps: draft.skillGaps,
            roadmapPriority: draft.roadmapPriority,
            projectSuggestion: draft.projectSuggestion,
            upcomingDeadlines: draft.upcomingDeadlines,
            factsSummary: draft.factsSummary,
            unknownsSummary: draft.unknownsSummary,
            contentHash: draft.contentHash,
            createdAt: DateTime.now().toUtc(),
          ),
        );
        session.log(
          'Generated DashboardInsight #${created.id} using ${draft.provenance}',
          level: LogLevel.info,
        );
        invalidateUser(authUserId);
        return created;
      },
    );
  }

  Future<DashboardContext> buildContext(
    Session session, {
    required String authUserId,
  }) async {
    final now = DateTime.now().toUtc();
    // Execute independent user-scoped reads concurrently and use SQL COUNT(*)
    // for scalar counts instead of loading full rows into server memory.
    final results = await Future.wait<dynamic>([
      LearnerProfile.db.findFirstRow(
        session,
        where: (t) => t.authUserId.equals(authUserId),
      ),
      LearningGoal.db.find(
        session,
        where: (t) => t.authUserId.equals(authUserId),
        orderBy: (t) => t.updatedAt.desc(),
        limit: 12,
      ),
      UserSkill.db.find(
        session,
        where: (t) => t.authUserId.equals(authUserId),
        orderBy: (t) => t.updatedAt.desc(),
        limit: 20,
      ),
      TechnologyUpdate.db.find(
        session,
        where: (t) => t.authUserId.equals(authUserId),
        orderBy: (t) => t.discoveredAt.desc(),
        limit: 6,
      ),
      OpportunityItem.db.find(
        session,
        where: (t) => t.authUserId.equals(authUserId),
        orderBy: (t) => t.applicationDeadline,
        limit: 30,
      ),
      LearningRoadmap.db.find(
        session,
        where: (t) => t.authUserId.equals(authUserId),
        orderBy: (t) => t.updatedAt.desc(),
        limit: 6,
      ),
      LearningRoadmapStep.db.count(
        session,
        where: (t) =>
            t.authUserId.equals(authUserId) &
            t.status.notEquals(RoadmapStepStatus.completed) &
            t.status.notEquals(RoadmapStepStatus.skipped),
      ),
      ProjectWorkspace.db.find(
        session,
        where: (t) => t.authUserId.equals(authUserId),
        orderBy: (t) => t.updatedAt.desc(),
        limit: 6,
      ),
      GrowthMilestone.db.find(
        session,
        where: (t) =>
            t.authUserId.equals(authUserId) &
            t.status.notEquals(GrowthMilestoneStatus.achieved),
        orderBy: (t) => t.updatedAt.desc(),
        limit: 6,
      ),
      GrowthEvidence.db.count(
        session,
        where: (t) =>
            t.authUserId.equals(authUserId) &
            t.verificationStatus.notEquals(
              SkillVerificationStatus.independentlyEvidenced,
            ),
      ),
      NotificationItem.db.count(
        session,
        where: (t) => t.authUserId.equals(authUserId) & t.isRead.equals(false),
      ),
    ]);

    final profile = results[0] as LearnerProfile?;
    final goals = results[1] as List<LearningGoal>;
    final skills = results[2] as List<UserSkill>;
    final techUpdates = results[3] as List<TechnologyUpdate>;
    final allOpps = results[4] as List<OpportunityItem>;
    final roadmaps = results[5] as List<LearningRoadmap>;
    final incompleteStepsCount = results[6] as int;
    final projects = results[7] as List<ProjectWorkspace>;
    final milestones = results[8] as List<GrowthMilestone>;
    final pendingEvidenceCount = results[9] as int;
    final unreadNotificationsCount = results[10] as int;

    final upcomingOpps = allOpps
        .where(
          (o) =>
              o.status != OpportunityStatus.expired &&
              o.status != OpportunityStatus.dismissed &&
              (o.applicationDeadline == null ||
                  !o.applicationDeadline!.toUtc().isBefore(now)),
        )
        .take(6)
        .toList();

    final evidencedSkills = skills
        .where(
          (s) =>
              s.verificationStatus ==
              SkillVerificationStatus.independentlyEvidenced,
        )
        .length;
    final selfReportedSkills = skills.length - evidencedSkills;

    final missingNotes = computeMissingDataNotes(
      hasProfile: profile != null,
      goalsCount: goals.length,
      skillsCount: skills.length,
      evidencedSkillsCount: evidencedSkills,
      techUpdatesCount: techUpdates.length,
      upcomingOppsCount: upcomingOpps.length,
      roadmapsCount: roadmaps.length,
      projectsCount: projects.length,
    );

    return DashboardContext(
      generatedAt: now,
      profile: profile,
      goals: goals,
      skills: skills,
      evidencedSkillsCount: evidencedSkills,
      selfReportedSkillsCount: selfReportedSkills,
      recentTechnologyUpdates: techUpdates,
      upcomingOpportunities: upcomingOpps,
      activeRoadmaps: roadmaps,
      incompleteRoadmapStepsCount: incompleteStepsCount,
      projects: projects,
      activeMilestones: milestones,
      pendingEvidenceCount: pendingEvidenceCount,
      unreadNotificationsCount: unreadNotificationsCount,
      missingDataNotes: missingNotes,
    );
  }

  /// Computes honest qualitative notes describing missing/unverified data.
  static List<String> computeMissingDataNotes({
    required bool hasProfile,
    required int goalsCount,
    required int skillsCount,
    required int evidencedSkillsCount,
    required int techUpdatesCount,
    required int upcomingOppsCount,
    required int roadmapsCount,
    required int projectsCount,
  }) {
    final notes = <String>[];
    if (!hasProfile) notes.add('Learner profile has not been completed yet.');
    if (goalsCount == 0) notes.add('No learning goals recorded yet.');
    if (skillsCount == 0) {
      notes.add('No skills recorded yet.');
    } else if (evidencedSkillsCount == 0) {
      notes.add(
        'All recorded skills are currently self-reported (not independently evidenced).',
      );
    }
    if (techUpdatesCount == 0) {
      notes.add('No technology updates synced yet.');
    }
    if (upcomingOppsCount == 0) {
      notes.add('No upcoming opportunities tracked yet.');
    }
    if (roadmapsCount == 0) notes.add('No learning roadmaps created yet.');
    if (projectsCount == 0) notes.add('No project workspaces created yet.');
    return notes;
  }
}
