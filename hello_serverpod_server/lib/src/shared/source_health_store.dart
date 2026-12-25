import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';

/// Persists real per-source feed & opportunity synchronization health metrics
/// into PostgreSQL (`feed_source_health`) so diagnostics survive server
/// restarts and multi-instance deployments.
class SourceHealthStore {
  const SourceHealthStore();

  Future<void> recordOutcome(
    Session session, {
    required String feedKind,
    required String sourceId,
    required String sourceName,
    required String domainName,
    required bool succeeded,
    required int fetchedCount,
    required int insertedCount,
    required int skippedCount,
    required int durationMs,
    String? errorSummary,
    required DateTime attemptedAt,
  }) async {
    final existing = await FeedSourceHealth.db.findFirstRow(
      session,
      where: (t) => t.feedKind.equals(feedKind) & t.sourceId.equals(sourceId),
    );

    if (existing == null) {
      try {
        await FeedSourceHealth.db.insertRow(
          session,
          FeedSourceHealth(
            feedKind: feedKind,
            sourceId: sourceId,
            sourceName: sourceName,
            domainName: domainName,
            lastAttemptAt: attemptedAt,
            lastSuccessAt: succeeded ? attemptedAt : null,
            lastSucceeded: succeeded,
            consecutiveFailures: succeeded ? 0 : 1,
            lastFetchedCount: fetchedCount,
            lastInsertedCount: insertedCount,
            lastSkippedCount: skippedCount,
            lastDurationMs: durationMs,
            lastErrorSummary: succeeded ? null : errorSummary,
          ),
        );
        return;
      } on DatabaseException catch (e) {
        final msg = e.toString().toLowerCase();
        if (!msg.contains('unique') && !msg.contains('23505')) {
          rethrow;
        }
        // Concurrent writer inserted first; fall through to update.
      }
    }

    final current =
        existing ??
        await FeedSourceHealth.db.findFirstRow(
          session,
          where: (t) =>
              t.feedKind.equals(feedKind) & t.sourceId.equals(sourceId),
        );
    if (current == null) return;

    current.sourceName = sourceName;
    current.domainName = domainName;
    current.lastAttemptAt = attemptedAt;
    if (succeeded) {
      current.lastSuccessAt = attemptedAt;
      current.consecutiveFailures = 0;
      current.lastErrorSummary = null;
    } else {
      current.consecutiveFailures = current.consecutiveFailures + 1;
      current.lastErrorSummary = errorSummary;
    }
    current.lastSucceeded = succeeded;
    current.lastFetchedCount = fetchedCount;
    current.lastInsertedCount = insertedCount;
    current.lastSkippedCount = skippedCount;
    current.lastDurationMs = durationMs;
    await FeedSourceHealth.db.updateRow(session, current);
  }

  Future<List<FeedSourceHealth>> listByKind(
    Session session,
    String feedKind,
  ) {
    return FeedSourceHealth.db.find(
      session,
      where: (t) => t.feedKind.equals(feedKind),
      orderBy: (t) => t.sourceName,
    );
  }

  Future<List<FeedSourceHealth>> listAll(Session session) {
    return FeedSourceHealth.db.find(
      session,
      orderBy: (t) => t.feedKind,
    );
  }
}
