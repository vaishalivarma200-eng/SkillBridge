import 'package:serverpod/serverpod.dart';

import '../dashboard/dashboard_service.dart';
import '../generated/protocol.dart';
import '../shared/skillbridge_auth.dart';
import 'in_app_delivery_provider.dart';
import 'notification_delivery_service.dart';
import 'notification_digest_service.dart';
import 'notification_generator_service.dart';
import 'notification_policy.dart';

/// Authenticated endpoint for persisted SkillBridge notifications, schedule
/// settings, read-only delivery audit trails, digests, and in-app realtime
/// streams.
///
/// Intentionally exposes NO edit/delete operations for
/// [NotificationDeliveryAttempt] or [BackgroundJobRun], and includes NO FCM,
/// email, SMS, or external push integration.
class NotificationEndpoint extends Endpoint {
  static const NotificationGeneratorService _generator =
      NotificationGeneratorService();
  static const NotificationDeliveryService _delivery =
      NotificationDeliveryService();
  static const NotificationDigestService _digests = NotificationDigestService();

  @override
  bool get requireLogin => true;

  Future<List<NotificationItem>> getNotifications(
    Session session, {
    bool? isRead,
    NotificationCategory? category,
    NotificationPriority? priority,
    int? limit,
    int? offset,
  }) {
    final authUserId = SkillBridgeAuth.requireAuthUserId(session);
    final safeLimit = limit == null
        ? null
        : (limit < 1 ? 1 : (limit > 200 ? 200 : limit));
    final safeOffset = offset == null ? null : (offset < 0 ? 0 : offset);
    return NotificationItem.db.find(
      session,
      where: (t) {
        Expression<dynamic> filter = t.authUserId.equals(authUserId);
        if (isRead != null) {
          filter = filter & t.isRead.equals(isRead);
        }
        if (category != null) {
          filter = filter & t.category.equals(category);
        }
        if (priority != null) {
          filter = filter & t.priority.equals(priority);
        }
        return filter;
      },
      orderBy: (t) => t.createdAt.desc(),
      limit: safeLimit,
      offset: safeOffset,
    );
  }

  Future<NotificationItem> getNotificationById(Session session, int id) {
    return _requireOwnedNotification(session, id);
  }

  Future<NotificationItem> markAsRead(Session session, int id) async {
    final existing = await _requireOwnedNotification(session, id);
    if (existing.isRead) return existing;

    final now = DateTime.now().toUtc();
    existing.isRead = true;
    existing.readAt = now;
    existing.updatedAt = now;
    final updated = await NotificationItem.db.updateRow(
      session,
      existing,
      columns: (t) => [t.isRead, t.readAt, t.updatedAt],
    );
    DashboardService.invalidateUser(existing.authUserId);
    return updated;
  }

  Future<int> markAllAsRead(Session session) async {
    final authUserId = SkillBridgeAuth.requireAuthUserId(session);
    final unread = await NotificationItem.db.find(
      session,
      where: (t) => t.authUserId.equals(authUserId) & t.isRead.equals(false),
    );
    if (unread.isEmpty) return 0;

    final now = DateTime.now().toUtc();
    await session.db.transaction((transaction) async {
      for (final item in unread) {
        item.isRead = true;
        item.readAt = now;
        item.updatedAt = now;
        await NotificationItem.db.updateRow(
          session,
          item,
          columns: (t) => [t.isRead, t.readAt, t.updatedAt],
          transaction: transaction,
        );
      }
    });
    DashboardService.invalidateUser(authUserId);
    return unread.length;
  }

  Future<List<NotificationDigest>> getDigests(Session session) {
    final authUserId = SkillBridgeAuth.requireAuthUserId(session);
    return NotificationDigest.db.find(
      session,
      where: (t) => t.authUserId.equals(authUserId),
      orderBy: (t) => t.createdAt.desc(),
    );
  }

  Future<NotificationScheduleSettings> getScheduleSettings(
    Session session,
  ) async {
    final authUserId = SkillBridgeAuth.requireAuthUserId(session);
    return _ensureScheduleSettings(session, authUserId);
  }

  /// Updates the caller's notification timezone offset, quiet hours, and digest
  /// preferences. Fixed offsets do not auto-adjust for DST; optional
  /// `timezoneName` is preserved for future IANA timezone resolution.
  Future<NotificationScheduleSettings> updateScheduleSettings(
    Session session, {
    int? timezoneOffsetMinutes,
    String? timezoneName,
    bool? quietHoursEnabled,
    int? quietHoursStartHour,
    int? quietHoursEndHour,
    DigestCadence? digestCadence,
    int? dailyDigestHourLocal,
    int? weeklyDigestWeekday,
  }) async {
    final authUserId = SkillBridgeAuth.requireAuthUserId(session);
    final settings = await _ensureScheduleSettings(session, authUserId);

    if (timezoneOffsetMinutes != null) {
      if (timezoneOffsetMinutes < NotificationPolicy.minOffsetMinutes ||
          timezoneOffsetMinutes > NotificationPolicy.maxOffsetMinutes) {
        throw SkillBridgeException(
          code: 'validation_error',
          message: 'timezoneOffsetMinutes must be between -720 and 840.',
          field: 'timezoneOffsetMinutes',
          retryable: false,
        );
      }
      settings.timezoneOffsetMinutes = timezoneOffsetMinutes;
    }
    if (timezoneName != null) {
      final cleaned = timezoneName.trim();
      if (cleaned.length > 80) {
        throw SkillBridgeException(
          code: 'validation_error',
          message: 'timezoneName must be 80 characters or fewer.',
          field: 'timezoneName',
          retryable: false,
        );
      }
      settings.timezoneName = cleaned.isEmpty ? null : cleaned;
    }
    if (quietHoursEnabled != null) {
      settings.quietHoursEnabled = quietHoursEnabled;
    }
    if (quietHoursStartHour != null) {
      _validateHour(quietHoursStartHour, 'quietHoursStartHour');
      settings.quietHoursStartHour = quietHoursStartHour;
    }
    if (quietHoursEndHour != null) {
      _validateHour(quietHoursEndHour, 'quietHoursEndHour');
      settings.quietHoursEndHour = quietHoursEndHour;
    }
    if (digestCadence != null) {
      settings.digestCadence = digestCadence;
    }
    if (dailyDigestHourLocal != null) {
      _validateHour(dailyDigestHourLocal, 'dailyDigestHourLocal');
      settings.dailyDigestHourLocal = dailyDigestHourLocal;
    }
    if (weeklyDigestWeekday != null) {
      if (weeklyDigestWeekday < 1 || weeklyDigestWeekday > 7) {
        throw SkillBridgeException(
          code: 'validation_error',
          message: 'weeklyDigestWeekday must be between 1 (Mon) and 7 (Sun).',
          field: 'weeklyDigestWeekday',
          retryable: false,
        );
      }
      settings.weeklyDigestWeekday = weeklyDigestWeekday;
    }

    settings.updatedAt = DateTime.now().toUtc();
    return NotificationScheduleSettings.db.updateRow(session, settings);
  }

  /// Read-only access to the immutable delivery attempt audit trail for an
  /// owned notification.
  Future<List<NotificationDeliveryAttempt>> getDeliveryAttempts(
    Session session,
    int notificationId,
  ) async {
    final owned = await _requireOwnedNotification(session, notificationId);
    return NotificationDeliveryAttempt.db.find(
      session,
      where: (t) =>
          t.notificationId.equals(owned.id!) &
          t.authUserId.equals(owned.authUserId),
      orderBy: (t) => t.attemptedAt.desc(),
    );
  }

  /// Authenticated realtime in-app notification stream strictly bound to the
  /// caller's verified `authUserId` channel on the server.
  Stream<NotificationItem> subscribeNotifications(Session session) async* {
    final authUserId = SkillBridgeAuth.requireAuthUserId(session);
    final channel = InAppDeliveryProvider.channelForUser(authUserId);
    yield* session.messages.createStream<NotificationItem>(channel);
  }

  /// Starter-compatible manual trigger: generates due outbox notifications and
  /// delivers pending items strictly for the authenticated caller.
  ///
  /// Safe to call repeatedly — deterministic `dedupKey` values prevent
  /// duplicate notification records and all `UserPreferences` / quiet hours
  /// continue to be respected.
  Future<List<NotificationItem>> refreshMyNotifications(Session session) async {
    final authUserId = SkillBridgeAuth.requireAuthUserId(session);
    final now = DateTime.now().toUtc();
    await _generator.generateForUser(
      session,
      authUserId: authUserId,
      nowUtc: now,
    );
    await _delivery.processOutbox(
      session,
      authUserId: authUserId,
      nowUtc: now,
    );
    DashboardService.invalidateUser(authUserId);
    return NotificationItem.db.find(
      session,
      where: (t) => t.authUserId.equals(authUserId),
      orderBy: (t) => t.createdAt.desc(),
      limit: 50,
    );
  }

  /// Starter-compatible manual trigger: builds the authenticated caller's
  /// current-window daily/weekly digest if none exists yet and delivers it
  /// in-app. Returns `null` when preferences disable digests, nothing is due,
  /// or this window's digest was already generated.
  Future<NotificationDigest?> generateMyDigestNow(Session session) async {
    final authUserId = SkillBridgeAuth.requireAuthUserId(session);
    final now = DateTime.now().toUtc();
    final digest = await _digests.buildDigestIfDue(
      session,
      authUserId: authUserId,
      nowUtc: now,
      ignoreHourCheck: true,
    );
    if (digest != null) {
      await _delivery.processOutbox(
        session,
        authUserId: authUserId,
        nowUtc: now,
      );
      DashboardService.invalidateUser(authUserId);
    }
    return digest;
  }

  /// Registers or refreshes an Android/iOS FCM device push token strictly
  /// bound to the authenticated caller. Never accepts client-supplied user IDs.
  Future<DevicePushToken> registerDeviceToken(
    Session session, {
    required String token,
    required String platform,
    String? appVersion,
  }) async {
    final authUserId = SkillBridgeAuth.requireAuthUserId(session);
    final cleanToken = SkillBridgeAuth.requireText(
      token,
      field: 'token',
      maxLength: 512,
    );
    final cleanPlatform = SkillBridgeAuth.requireText(
      platform,
      field: 'platform',
      maxLength: 32,
    ).toLowerCase();
    if (cleanPlatform != 'android' && cleanPlatform != 'ios') {
      throw SkillBridgeException(
        code: 'validation_error',
        message: 'Platform must be "android" or "ios".',
        field: 'platform',
        retryable: false,
      );
    }
    final cleanAppVersion = appVersion == null || appVersion.trim().isEmpty
        ? null
        : SkillBridgeAuth.requireText(
            appVersion,
            field: 'appVersion',
            maxLength: 64,
          );

    final now = DateTime.now().toUtc();
    final existing = await DevicePushToken.db.findFirstRow(
      session,
      where: (t) => t.token.equals(cleanToken),
    );
    if (existing != null) {
      existing.authUserId = authUserId;
      existing.platform = cleanPlatform;
      existing.appVersion = cleanAppVersion;
      existing.isActive = true;
      existing.lastSeenAt = now;
      existing.updatedAt = now;
      return DevicePushToken.db.updateRow(session, existing);
    }

    return DevicePushToken.db.insertRow(
      session,
      DevicePushToken(
        authUserId: authUserId,
        platform: cleanPlatform,
        token: cleanToken,
        appVersion: cleanAppVersion,
        isActive: true,
        lastSeenAt: now,
        createdAt: now,
        updatedAt: now,
      ),
    );
  }

  /// Deactivates a registered push token owned by the caller (e.g. on logout).
  Future<bool> removeDeviceToken(
    Session session, {
    required String token,
  }) async {
    final authUserId = SkillBridgeAuth.requireAuthUserId(session);
    final cleanToken = token.trim();
    if (cleanToken.isEmpty) return false;
    final existing = await DevicePushToken.db.findFirstRow(
      session,
      where: (t) =>
          t.token.equals(cleanToken) & t.authUserId.equals(authUserId),
    );
    if (existing == null) return false;

    existing.isActive = false;
    existing.updatedAt = DateTime.now().toUtc();
    await DevicePushToken.db.updateRow(
      session,
      existing,
      columns: (t) => [t.isActive, t.updatedAt],
    );
    return true;
  }

  Future<NotificationItem> _requireOwnedNotification(
    Session session,
    int id,
  ) async {
    final authUserId = SkillBridgeAuth.requireAuthUserId(session);
    if (id <= 0) {
      throw SkillBridgeException(
        code: 'invalid_notification_id',
        message: 'Notification ID must be a positive integer.',
        field: 'id',
        retryable: false,
      );
    }
    final item = await NotificationItem.db.findFirstRow(
      session,
      where: (t) => t.id.equals(id) & t.authUserId.equals(authUserId),
    );
    if (item == null) {
      throw SkillBridgeException(
        code: 'notification_not_found',
        message: 'No notification found for ID $id.',
        field: 'id',
        retryable: false,
      );
    }
    return item;
  }

  Future<NotificationScheduleSettings> _ensureScheduleSettings(
    Session session,
    String authUserId,
  ) async {
    final existing = await NotificationScheduleSettings.db.findFirstRow(
      session,
      where: (t) => t.authUserId.equals(authUserId),
    );
    if (existing != null) return existing;

    return NotificationScheduleSettings.db.insertRow(
      session,
      NotificationScheduleSettings(
        authUserId: authUserId,
        timezoneOffsetMinutes: 0,
        quietHoursEnabled: false,
        quietHoursStartHour: 22,
        quietHoursEndHour: 7,
        digestCadence: DigestCadence.daily,
        dailyDigestHourLocal: 8,
        weeklyDigestWeekday: 1,
        updatedAt: DateTime.now().toUtc(),
      ),
    );
  }

  void _validateHour(int hour, String field) {
    if (hour < 0 || hour > 23) {
      throw SkillBridgeException(
        code: 'validation_error',
        message: '$field must be between 0 and 23.',
        field: field,
        retryable: false,
      );
    }
  }
}
