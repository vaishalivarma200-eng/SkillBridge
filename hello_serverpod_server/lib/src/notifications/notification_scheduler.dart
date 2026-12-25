import 'dart:io';

import 'package:serverpod/serverpod.dart';

import '../generated/future_calls.dart';

/// Idempotently registers SkillBridge's recurring [FutureCall] schedules.
///
/// Uses stable identifiers so restarts and multi-instance startups never pile
/// up duplicate schedules, paired with unique `(jobName, runKey)` claims inside
/// [NotificationAutomationCalls] to prevent concurrent double-processing.
///
/// **Serverpod Cloud Starter compatibility:**
/// Starter disables `FutureCalls`. When `ENABLE_FUTURE_CALLS=false` or the
/// platform disables scheduling, registration skips cleanly with an honest log
/// instead of failing server startup. Manual authenticated endpoints remain
/// available for user-triggered syncs.
class NotificationScheduler {
  const NotificationScheduler._();

  static const String envFlag = 'ENABLE_FUTURE_CALLS';
  static const String notificationsIdentifier = 'sb-process-notifications';
  static const String digestsIdentifier = 'sb-process-digests';
  static const String feedSyncIdentifier = 'sb-sync-tech-feeds';
  static const String opportunitySyncIdentifier = 'sb-sync-opportunities';

  /// Parses `ENABLE_FUTURE_CALLS` safely. Defaults to `true` when unset so
  /// local development and Growth+ deployments keep automatic scheduling.
  static bool isEnabledByEnv(String? raw) {
    if (raw == null || raw.trim().isEmpty) return true;
    final lower = raw.trim().toLowerCase();
    return lower != 'false' &&
        lower != '0' &&
        lower != 'off' &&
        lower != 'disabled';
  }

  /// Must be called **after** `await pod.start()` so Serverpod's persisted
  /// [FutureCalls] manager is initialized. Returns `true` when recurring jobs
  /// were registered, or `false` when disabled (e.g. Starter plan).
  static Future<bool> register(Serverpod pod) async {
    if (!isEnabledByEnv(Platform.environment[envFlag])) {
      stdout.writeln(
        '[SkillBridge] Recurring FutureCalls disabled via $envFlag=false '
        '(Starter mode). Use authenticated manual sync endpoints instead.',
      );
      return false;
    }

    try {
      await pod.futureCalls
          .callRecurring(identifier: notificationsIdentifier)
          .every(const Duration(minutes: 15))
          .withRetryPolicy(
            const ExponentialBackoffRetryPolicy(
              maxAttempts: 3,
              initialDelay: Duration(minutes: 1),
              maxDelay: Duration(minutes: 15),
            ),
          )
          .notificationAutomationCalls
          .processNotifications();

      await pod.futureCalls
          .callRecurring(identifier: digestsIdentifier)
          .cron('0 * * * *')
          .withRetryPolicy(
            const ExponentialBackoffRetryPolicy(
              maxAttempts: 3,
              initialDelay: Duration(minutes: 2),
              maxDelay: Duration(minutes: 30),
            ),
          )
          .notificationAutomationCalls
          .processDigests();

      await pod.futureCalls
          .callRecurring(identifier: feedSyncIdentifier)
          .every(const Duration(hours: 6))
          .withRetryPolicy(
            const ExponentialBackoffRetryPolicy(
              maxAttempts: 2,
              initialDelay: Duration(minutes: 5),
              maxDelay: Duration(minutes: 30),
            ),
          )
          .feedSyncCalls
          .syncPublicFeeds();

      await pod.futureCalls
          .callRecurring(identifier: opportunitySyncIdentifier)
          .every(const Duration(hours: 12))
          .withRetryPolicy(
            const ExponentialBackoffRetryPolicy(
              maxAttempts: 2,
              initialDelay: Duration(minutes: 5),
              maxDelay: Duration(minutes: 30),
            ),
          )
          .opportunitySyncCalls
          .syncPublicOpportunities();
      return true;
    } catch (e) {
      stdout.writeln(
        '[SkillBridge] Recurring FutureCalls unavailable (${e.runtimeType}). '
        'Continuing in manual-sync mode (Starter-compatible).',
      );
      return false;
    }
  }
}
