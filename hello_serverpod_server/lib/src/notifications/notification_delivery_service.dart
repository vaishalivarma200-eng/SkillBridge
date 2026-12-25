import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import 'in_app_delivery_provider.dart';
import 'notification_delivery_provider.dart';
import 'notification_policy.dart';

/// Outbox processor responsible ONLY for delivering persisted [NotificationItem]
/// records, enforcing preferences and quiet hours at delivery time, tracking
/// retries, and appending immutable [NotificationDeliveryAttempt] entries.
///
/// **Delivery Semantics:** At-least-once best-effort. Never claims exactly-once.
class NotificationDeliveryService {
  final NotificationDeliveryProvider provider;
  static const int maxRetryAttempts = 5;

  const NotificationDeliveryService({
    this.provider = const InAppDeliveryProvider(),
  });

  /// Delivers all due `pending`, `deferredQuietHours`, and retryable `failed`
  /// notifications across users (or scoped to [authUserId] when supplied).
  Future<({int processed, int delivered, int deferred, int failed})>
  processOutbox(
    Session session, {
    String? authUserId,
    DateTime? nowUtc,
  }) async {
    final now = (nowUtc ?? DateTime.now()).toUtc();
    final candidates = await NotificationItem.db.find(
      session,
      where: (t) {
        Expression<dynamic> filter =
            t.deliveryStatus.equals(NotificationDeliveryStatus.pending) |
            t.deliveryStatus.equals(
              NotificationDeliveryStatus.deferredQuietHours,
            ) |
            t.deliveryStatus.equals(NotificationDeliveryStatus.failed);
        if (authUserId != null) {
          filter = filter & t.authUserId.equals(authUserId);
        }
        return filter;
      },
      orderBy: (t) => t.createdAt,
      limit: 200,
    );

    final dueItems = candidates
        .where(
          (item) =>
              item.nextRetryAt == null ||
              !item.nextRetryAt!.toUtc().isAfter(now),
        )
        .toList();
    if (dueItems.isEmpty) {
      return (processed: 0, delivered: 0, deferred: 0, failed: 0);
    }

    // Batch-load preferences and schedule settings once per run to avoid N+1
    // database roundtrips inside the delivery loop.
    final userIds = dueItems.map((e) => e.authUserId).toSet();
    final batchResults = await Future.wait<dynamic>([
      UserPreferences.db.find(
        session,
        where: (t) => t.authUserId.inSet(userIds),
      ),
      NotificationScheduleSettings.db.find(
        session,
        where: (t) => t.authUserId.inSet(userIds),
      ),
    ]);
    final prefsByUser = <String, UserPreferences>{
      for (final p in batchResults[0] as List<UserPreferences>) p.authUserId: p,
    };
    final settingsByUser = <String, NotificationScheduleSettings>{
      for (final s in batchResults[1] as List<NotificationScheduleSettings>)
        s.authUserId: s,
    };

    var processed = 0;
    var delivered = 0;
    var deferred = 0;
    var failed = 0;

    for (final item in dueItems) {
      processed++;

      // Re-check preferences at delivery time (user may have muted after queueing).
      final prefs = prefsByUser[item.authUserId];
      final allowed = NotificationPolicy.isAllowedByPreferences(
        notificationsEnabled: prefs?.notificationsEnabled ?? true,
        importantUpdatesEnabled: prefs?.importantUpdatesEnabled ?? true,
        ordinaryUpdatesEnabled: prefs?.ordinaryUpdatesEnabled ?? true,
        proactiveSuggestionsEnabled: prefs?.proactiveSuggestionsEnabled ?? true,
        updateCadenceName:
            prefs?.updateCadence.name ??
            UpdateCadencePreference.balancedDigest.name,
        isImmediatePriority: item.priority == NotificationPriority.immediate,
        isProactiveGuidance: item.category == NotificationCategory.guidance,
      );

      if (!allowed) {
        await _recordOutcome(
          session,
          item: item,
          status: NotificationDeliveryStatus.suppressedByPreference,
          errorSummary: 'Suppressed by current UserPreferences.',
          nextRetryAt: null,
          incrementRetry: false,
          now: now,
        );
        continue;
      }

      // Check user-configured quiet hours using fixed timezone offset.
      final settings = settingsByUser[item.authUserId];
      final inQuietHours = NotificationPolicy.isInQuietHours(
        utcTime: now,
        timezoneOffsetMinutes: settings?.timezoneOffsetMinutes ?? 0,
        quietHoursEnabled: settings?.quietHoursEnabled ?? false,
        startHour: settings?.quietHoursStartHour ?? 22,
        endHour: settings?.quietHoursEndHour ?? 7,
      );
      if (inQuietHours) {
        final resumeUtc = NotificationPolicy.nextQuietHoursEndUtc(
          utcTime: now,
          timezoneOffsetMinutes: settings?.timezoneOffsetMinutes ?? 0,
          endHour: settings?.quietHoursEndHour ?? 7,
        );
        await _recordOutcome(
          session,
          item: item,
          status: NotificationDeliveryStatus.deferredQuietHours,
          errorSummary: 'Deferred until quiet hours end.',
          nextRetryAt: resumeUtc,
          incrementRetry: false,
          now: now,
        );
        deferred++;
        continue;
      }

      // Perform realtime delivery separately from DB persistence.
      final outcome = await provider.deliver(session, item);
      if (outcome.succeeded) {
        await _recordOutcome(
          session,
          item: item,
          status: NotificationDeliveryStatus.delivered,
          errorSummary: null,
          nextRetryAt: null,
          incrementRetry: true,
          now: now,
        );
        delivered++;
      } else {
        final nextAttempt = item.retryCount + 1;
        final exhausted = !outcome.retryable || nextAttempt >= maxRetryAttempts;
        final nextStatus = exhausted
            ? NotificationDeliveryStatus.deadLetter
            : NotificationDeliveryStatus.failed;
        final nextRetry = exhausted
            ? null
            : now.add(NotificationPolicy.retryDelayForAttempt(nextAttempt));
        await _recordOutcome(
          session,
          item: item,
          status: nextStatus,
          errorSummary: outcome.errorSummary,
          nextRetryAt: nextRetry,
          incrementRetry: true,
          now: now,
        );
        failed++;
      }
    }

    return (
      processed: processed,
      delivered: delivered,
      deferred: deferred,
      failed: failed,
    );
  }

  Future<void> _recordOutcome(
    Session session, {
    required NotificationItem item,
    required NotificationDeliveryStatus status,
    required String? errorSummary,
    required DateTime? nextRetryAt,
    required bool incrementRetry,
    required DateTime now,
  }) async {
    await session.db.transaction((transaction) async {
      final attemptNumber = incrementRetry
          ? item.retryCount + 1
          : item.retryCount;
      item.deliveryStatus = status;
      item.retryCount = attemptNumber;
      item.nextRetryAt = nextRetryAt;
      item.lastError = errorSummary;
      item.updatedAt = now;

      await NotificationItem.db.updateRow(
        session,
        item,
        columns: (t) => [
          t.deliveryStatus,
          t.retryCount,
          t.nextRetryAt,
          t.lastError,
          t.updatedAt,
        ],
        transaction: transaction,
      );

      await NotificationDeliveryAttempt.db.insertRow(
        session,
        NotificationDeliveryAttempt(
          authUserId: item.authUserId,
          notificationId: item.id!,
          channel: provider.channel,
          attemptNumber: attemptNumber,
          status: status,
          errorSummary: errorSummary,
          attemptedAt: now,
        ),
        transaction: transaction,
      );
    });
  }
}
