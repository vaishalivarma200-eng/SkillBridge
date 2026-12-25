import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import 'notification_policy.dart';

/// Builds idempotent daily and weekly [NotificationDigest] summaries respecting
/// user timezone offsets (fixed offset; see [NotificationPolicy] DST note) and
/// [UserPreferences].
class NotificationDigestService {
  const NotificationDigestService();

  /// Generates a digest for [authUserId] if their configured cadence and local
  /// clock hour match [nowUtc] and no digest already exists for that window.
  Future<NotificationDigest?> buildDigestIfDue(
    Session session, {
    required String authUserId,
    DateTime? nowUtc,
    bool ignoreHourCheck = false,
  }) async {
    final now = (nowUtc ?? DateTime.now()).toUtc();
    final prefs = await UserPreferences.db.findFirstRow(
      session,
      where: (t) => t.authUserId.equals(authUserId),
    );
    if (!(prefs?.notificationsEnabled ?? true)) return null;
    if (!(prefs?.ordinaryUpdatesEnabled ?? true)) return null;
    if (prefs?.updateCadence == UpdateCadencePreference.importantOnly) {
      return null;
    }

    final settings = await NotificationScheduleSettings.db.findFirstRow(
      session,
      where: (t) => t.authUserId.equals(authUserId),
    );
    final cadence = settings?.digestCadence ?? DigestCadence.daily;
    if (cadence == DigestCadence.off) return null;

    final offsetMinutes = settings?.timezoneOffsetMinutes ?? 0;
    final local = NotificationPolicy.toOffsetLocal(now, offsetMinutes);
    final targetHour = settings?.dailyDigestHourLocal ?? 8;
    final targetWeekday = settings?.weeklyDigestWeekday ?? 1;

    if (!ignoreHourCheck) {
      if (local.hour != targetHour) return null;
      if (cadence == DigestCadence.weekly && local.weekday != targetWeekday) {
        return null;
      }
    }

    final isWeekly = cadence == DigestCadence.weekly;
    final windowKey = NotificationPolicy.buildDigestWindowKey(
      utcTime: now,
      timezoneOffsetMinutes: offsetMinutes,
      isWeekly: isWeekly,
    );

    final existing = await NotificationDigest.db.findFirstRow(
      session,
      where: (t) =>
          t.authUserId.equals(authUserId) &
          t.cadence.equals(cadence) &
          t.windowKey.equals(windowKey),
    );
    if (existing != null) {
      return null;
    }

    final unread = await NotificationItem.db.find(
      session,
      where: (t) =>
          t.authUserId.equals(authUserId) &
          t.isRead.equals(false) &
          (t.priority.equals(NotificationPriority.digest) |
              t.priority.equals(NotificationPriority.normal)),
      orderBy: (t) => t.createdAt.desc(),
      limit: 50,
    );
    if (unread.isEmpty) {
      return null;
    }

    final ids = unread.map((n) => n.id!).toList();
    final titles = unread.take(5).map((n) => '- ${n.title}').join('\n');
    final overflow = unread.length > 5
        ? '\n...and ${unread.length - 5} more item(s).'
        : '';
    final label = isWeekly ? 'Weekly' : 'Daily';

    try {
      return await session.db.transaction((transaction) async {
        final digest = await NotificationDigest.db.insertRow(
          session,
          NotificationDigest(
            authUserId: authUserId,
            cadence: cadence,
            windowKey: windowKey,
            title: '$label SkillBridge Digest ($windowKey)',
            summary:
                '${unread.length} unread update(s) gathered for your review:\n$titles$overflow',
            includedNotificationIds: ids,
            createdAt: now,
          ),
          transaction: transaction,
        );

        // Queue a single digest notification item in the outbox (delivery runs
        // separately via NotificationDeliveryService).
        final dedupKey = NotificationPolicy.buildDedupKey(
          authUserId: authUserId,
          categoryName: NotificationCategory.digest.name,
          entityType: 'notification_digest',
          entityId: digest.id!,
          bucket: windowKey,
        );
        await NotificationItem.db.insertRow(
          session,
          NotificationItem(
            authUserId: authUserId,
            category: NotificationCategory.digest,
            priority: NotificationPriority.digest,
            title: digest.title,
            body: digest.summary,
            reason: 'Scheduled ${cadence.name} digest for window $windowKey.',
            deepLinkTarget: '/notifications/digests/${digest.id}',
            relatedEntityType: 'notification_digest',
            relatedEntityId: digest.id,
            isRead: false,
            dedupKey: dedupKey,
            deliveryStatus: NotificationDeliveryStatus.pending,
            retryCount: 0,
            createdAt: now,
            updatedAt: now,
          ),
          transaction: transaction,
        );

        return digest;
      });
    } on DatabaseException catch (e) {
      final msg = e.toString().toLowerCase();
      if (msg.contains('unique') || msg.contains('23505')) {
        return null;
      }
      rethrow;
    }
  }
}
