import 'package:serverpod/serverpod.dart';

import '../ai/gemini_config.dart';
import '../dashboard/dashboard_service.dart';
import '../generated/protocol.dart';
import '../shared/source_health_store.dart';
import 'metrics_registry.dart';

/// Pure-Dart diagnostic classifier for stuck/stale background job runs.
class BackgroundJobDiagnostics {
  const BackgroundJobDiagnostics._();

  static const Duration staleRunningThreshold = Duration(minutes: 30);

  static bool isStaleRunning({
    required bool isRunning,
    required DateTime startedAt,
    required DateTime nowUtc,
  }) {
    if (!isRunning) return false;
    return nowUtc.difference(startedAt.toUtc()) >= staleRunningThreshold;
  }
}

/// Aggregates safe operational health metrics (DB latency, AI availability
/// without secrets, cache efficiency, persisted source health, and job runs).
class DiagnosticsService {
  static const SourceHealthStore _healthStore = SourceHealthStore();

  const DiagnosticsService();

  Future<SystemDiagnosticsSnapshot> capture(Session session) async {
    final now = DateTime.now().toUtc();
    final sw = Stopwatch()..start();
    var dbOk = false;
    try {
      await session.db.unsafeQuery('SELECT 1');
      dbOk = true;
    } catch (e) {
      session.log(
        'Diagnostics DB health check failed: ${e.runtimeType}',
        level: LogLevel.error,
      );
    } finally {
      sw.stop();
      MetricsRegistry.instance.recordDbLatencyMs(sw.elapsedMilliseconds);
    }

    final aiStatus = GeminiConfig.fromSession(session).toAiStatus();
    final cacheStats = DashboardService.cacheStats();
    final recentJobs = await BackgroundJobRun.db.find(
      session,
      orderBy: (t) => t.startedAt.desc(),
      limit: 25,
    );
    final staleCount = recentJobs
        .where(
          (j) => BackgroundJobDiagnostics.isStaleRunning(
            isRunning: j.status == BackgroundJobStatus.running,
            startedAt: j.startedAt,
            nowUtc: now,
          ),
        )
        .length;
    final sourceHealth = await _healthStore.listAll(session);

    return SystemDiagnosticsSnapshot(
      capturedAt: now,
      runMode: session.serverpod.runMode,
      databaseReachable: dbOk,
      databaseLatencyMs: sw.elapsedMilliseconds,
      aiConfigured: aiStatus.configured,
      aiModel: aiStatus.model,
      dashboardCacheEntries: cacheStats.entries,
      dashboardCacheHits: cacheStats.hits,
      dashboardCacheMisses: cacheStats.misses,
      dashboardCacheInvalidations: cacheStats.invalidations,
      staleRunningJobsCount: staleCount,
      recentJobRuns: recentJobs,
      feedSourceHealth: sourceHealth,
    );
  }
}
