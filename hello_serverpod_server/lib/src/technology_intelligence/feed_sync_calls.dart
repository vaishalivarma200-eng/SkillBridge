import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import 'feed_sync_service.dart';

/// Serverpod 4.2.0 [FutureCall] that periodically syncs verified public
/// RSS/Atom technology feeds for existing learner profiles without blocking
/// normal API requests.
///
/// Reuses Phase 8's [BackgroundJobRun] unique `(jobName, runKey)` claiming so
/// restarts and multi-instance deployments never run overlapping syncs.
class FeedSyncCalls extends FutureCall {
  static const FeedSyncService _syncService = FeedSyncService();
  static const String _jobName = 'syncAllUsersFeeds';

  Future<void> syncPublicFeeds(Session session) async {
    final now = DateTime.now().toUtc();
    final bucketHour = (now.hour ~/ 6) * 6;
    final runKey =
        '${now.year}-${_pad(now.month)}-${_pad(now.day)}T${_pad(bucketHour)}:00Z';

    BackgroundJobRun? claim;
    try {
      claim = await BackgroundJobRun.db.insertRow(
        session,
        BackgroundJobRun(
          jobName: _jobName,
          runKey: runKey,
          status: BackgroundJobStatus.running,
          itemsProcessed: 0,
          itemsCreated: 0,
          itemsSkipped: 0,
          startedAt: now,
        ),
      );
    } on DatabaseException catch (e) {
      final msg = e.toString().toLowerCase();
      if (msg.contains('unique') || msg.contains('23505')) {
        session.log(
          'Skipped duplicate/concurrent syncPublicFeeds run ($runKey).',
          level: LogLevel.info,
        );
        return;
      }
      rethrow;
    }

    var totalFetched = 0;
    var totalInserted = 0;
    var totalSkipped = 0;
    try {
      final profiles = await LearnerProfile.db.find(session);
      for (final profile in profiles) {
        final summary = await _syncService.syncForUser(
          session,
          authUserId: profile.authUserId,
          ignoreCooldown: true,
        );
        totalFetched += summary.totalFetched;
        totalInserted += summary.totalInserted;
        totalSkipped += summary.totalSkippedDuplicates;
      }

      final finishedAt = DateTime.now().toUtc();
      claim.status = BackgroundJobStatus.succeeded;
      claim.itemsProcessed = totalFetched;
      claim.itemsCreated = totalInserted;
      claim.itemsSkipped = totalSkipped;
      claim.durationMs = finishedAt.difference(now).inMilliseconds;
      claim.finishedAt = finishedAt;
      await BackgroundJobRun.db.updateRow(session, claim);
    } catch (e, st) {
      final failedAt = DateTime.now().toUtc();
      claim.status = BackgroundJobStatus.failed;
      claim.itemsProcessed = totalFetched;
      claim.itemsCreated = totalInserted;
      claim.itemsSkipped = totalSkipped;
      claim.errorSummary = e.runtimeType.toString();
      claim.durationMs = failedAt.difference(now).inMilliseconds;
      claim.finishedAt = failedAt;
      await BackgroundJobRun.db.updateRow(session, claim);
      session.log(
        'syncPublicFeeds failed ($runKey)',
        level: LogLevel.error,
        exception: e,
        stackTrace: st,
      );
      rethrow;
    }
  }

  @override
  bool shouldRetry(Session session, FutureCallRetryContext context) {
    final error = context.error;
    if (error is SkillBridgeException && !error.retryable) return false;
    if (error is ArgumentError) return false;
    return true;
  }

  String _pad(int v) => v.toString().padLeft(2, '0');
}
