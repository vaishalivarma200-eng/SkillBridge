import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import 'notification_delivery_service.dart';
import 'notification_digest_service.dart';
import 'notification_generator_service.dart';

/// Serverpod 4.2.0 persisted [FutureCall] handlers for SkillBridge background
/// notification processing and timezone-aware digest generation.
///
/// Concurrency & multi-instance safety:
/// - Each scheduled execution claims a unique `(jobName, runKey)` row in
///   [BackgroundJobRun] before processing. Concurrent workers or duplicate
///   triggers skip cleanly when the unique index rejects the claim.
/// - Database persistence and realtime delivery remain separate operations
///   (at-least-once best-effort; never claims exactly-once).
class NotificationAutomationCalls extends FutureCall {
  static const NotificationGeneratorService _generator =
      NotificationGeneratorService();
  static const NotificationDeliveryService _delivery =
      NotificationDeliveryService();
  static const NotificationDigestService _digests = NotificationDigestService();

  /// Scans learner profiles, generates due outbox notifications respecting
  /// preferences, and runs the delivery/retry processor.
  Future<void> processNotifications(Session session) async {
    final now = DateTime.now().toUtc();
    // 15-minute UTC bucket key guarantees idempotent concurrent protection.
    final bucketMinute = (now.minute ~/ 15) * 15;
    final runKey =
        '${now.year}-${_pad(now.month)}-${_pad(now.day)}T${_pad(now.hour)}:${_pad(bucketMinute)}Z';

    final claim = await _claimJobRun(
      session,
      jobName: 'processNotifications',
      runKey: runKey,
      startedAt: now,
    );
    if (claim == null) {
      session.log(
        'Skipped duplicate/concurrent processNotifications run ($runKey).',
        level: LogLevel.info,
      );
      return;
    }

    var processed = 0;
    var createdCount = 0;
    var skipped = 0;
    try {
      final profiles = await LearnerProfile.db.find(session);
      for (final profile in profiles) {
        final created = await _generator.generateForUser(
          session,
          authUserId: profile.authUserId,
          nowUtc: now,
        );
        createdCount += created.length;
      }

      final deliveryResult = await _delivery.processOutbox(
        session,
        nowUtc: now,
      );
      processed = deliveryResult.processed;
      skipped = deliveryResult.deferred;

      await _finishJobRun(
        session,
        claim,
        status: BackgroundJobStatus.succeeded,
        processed: processed,
        created: createdCount,
        skipped: skipped,
      );
    } catch (e, st) {
      await _finishJobRun(
        session,
        claim,
        status: BackgroundJobStatus.failed,
        processed: processed,
        created: createdCount,
        skipped: skipped,
        errorSummary: e.runtimeType.toString(),
      );
      session.log(
        'processNotifications failed ($runKey)',
        level: LogLevel.error,
        exception: e,
        stackTrace: st,
      );
      rethrow;
    }
  }

  /// Hourly sweep checking each learner's fixed-offset local hour/weekday for
  /// daily and weekly digest generation (idempotent per user-local window).
  Future<void> processDigests(Session session) async {
    final now = DateTime.now().toUtc();
    final runKey =
        '${now.year}-${_pad(now.month)}-${_pad(now.day)}T${_pad(now.hour)}:00Z';

    final claim = await _claimJobRun(
      session,
      jobName: 'processDigests',
      runKey: runKey,
      startedAt: now,
    );
    if (claim == null) {
      session.log(
        'Skipped duplicate/concurrent processDigests run ($runKey).',
        level: LogLevel.info,
      );
      return;
    }

    var processed = 0;
    var createdCount = 0;
    var skipped = 0;
    try {
      final profiles = await LearnerProfile.db.find(session);
      for (final profile in profiles) {
        processed++;
        final digest = await _digests.buildDigestIfDue(
          session,
          authUserId: profile.authUserId,
          nowUtc: now,
        );
        if (digest != null) {
          createdCount++;
        } else {
          skipped++;
        }
      }

      if (createdCount > 0) {
        await _delivery.processOutbox(session, nowUtc: now);
      }

      await _finishJobRun(
        session,
        claim,
        status: BackgroundJobStatus.succeeded,
        processed: processed,
        created: createdCount,
        skipped: skipped,
      );
    } catch (e, st) {
      await _finishJobRun(
        session,
        claim,
        status: BackgroundJobStatus.failed,
        processed: processed,
        created: createdCount,
        skipped: skipped,
        errorSummary: e.runtimeType.toString(),
      );
      session.log(
        'processDigests failed ($runKey)',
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
    // Never retry deterministic validation/argument failures.
    if (error is SkillBridgeException && !error.retryable) {
      return false;
    }
    if (error is ArgumentError) {
      return false;
    }
    return true;
  }

  Future<BackgroundJobRun?> _claimJobRun(
    Session session, {
    required String jobName,
    required String runKey,
    required DateTime startedAt,
  }) async {
    try {
      return await BackgroundJobRun.db.insertRow(
        session,
        BackgroundJobRun(
          jobName: jobName,
          runKey: runKey,
          status: BackgroundJobStatus.running,
          itemsProcessed: 0,
          itemsCreated: 0,
          itemsSkipped: 0,
          startedAt: startedAt,
        ),
      );
    } on DatabaseException catch (e) {
      final msg = e.toString().toLowerCase();
      if (msg.contains('unique') || msg.contains('23505')) {
        return null;
      }
      rethrow;
    }
  }

  Future<void> _finishJobRun(
    Session session,
    BackgroundJobRun run, {
    required BackgroundJobStatus status,
    required int processed,
    required int created,
    required int skipped,
    String? errorSummary,
  }) async {
    final finishedAt = DateTime.now().toUtc();
    run.status = status;
    run.itemsProcessed = processed;
    run.itemsCreated = created;
    run.itemsSkipped = skipped;
    run.errorSummary = errorSummary;
    run.durationMs = finishedAt.difference(run.startedAt).inMilliseconds;
    run.finishedAt = finishedAt;
    await BackgroundJobRun.db.updateRow(session, run);
  }

  String _pad(int value) => value.toString().padLeft(2, '0');
}
