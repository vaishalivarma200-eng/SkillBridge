import 'package:hello_serverpod_client/hello_serverpod_client.dart';

import '../core/api_error.dart';

/// Thin repository wrapping authenticated `client.notification` operations
/// and the in-app realtime stream. No FCM/SMS/email integrations.
class NotificationRepository {
  final Client _client;

  NotificationRepository({required this._client});

  Future<List<NotificationItem>> getNotifications({
    bool? isRead,
    NotificationCategory? category,
    NotificationPriority? priority,
  }) async {
    try {
      return await _client.notification.getNotifications(
        isRead: isRead,
        category: category,
        priority: priority,
      );
    } catch (e) {
      throw ApiError.from(e);
    }
  }

  Future<NotificationItem> markAsRead(int id) async {
    try {
      return await _client.notification.markAsRead(id);
    } catch (e) {
      throw ApiError.from(e);
    }
  }

  Future<int> markAllAsRead() async {
    try {
      return await _client.notification.markAllAsRead();
    } catch (e) {
      throw ApiError.from(e);
    }
  }

  Future<List<NotificationDigest>> getDigests() async {
    try {
      return await _client.notification.getDigests();
    } catch (e) {
      throw ApiError.from(e);
    }
  }

  Future<NotificationScheduleSettings> getScheduleSettings() async {
    try {
      return await _client.notification.getScheduleSettings();
    } catch (e) {
      throw ApiError.from(e);
    }
  }

  Future<NotificationScheduleSettings> updateScheduleSettings({
    int? timezoneOffsetMinutes,
    String? timezoneName,
    bool? quietHoursEnabled,
    int? quietHoursStartHour,
    int? quietHoursEndHour,
    DigestCadence? digestCadence,
    int? dailyDigestHourLocal,
    int? weeklyDigestWeekday,
  }) async {
    try {
      return await _client.notification.updateScheduleSettings(
        timezoneOffsetMinutes: timezoneOffsetMinutes,
        timezoneName: timezoneName,
        quietHoursEnabled: quietHoursEnabled,
        quietHoursStartHour: quietHoursStartHour,
        quietHoursEndHour: quietHoursEndHour,
        digestCadence: digestCadence,
        dailyDigestHourLocal: dailyDigestHourLocal,
        weeklyDigestWeekday: weeklyDigestWeekday,
      );
    } catch (e) {
      throw ApiError.from(e);
    }
  }

  Future<List<NotificationDeliveryAttempt>> getDeliveryAttempts(
    int notificationId,
  ) async {
    try {
      return await _client.notification.getDeliveryAttempts(notificationId);
    } catch (e) {
      throw ApiError.from(e);
    }
  }

  /// Triggers authenticated, caller-scoped notification generation and outbox
  /// delivery on the backend (Starter-compatible manual sync).
  Future<List<NotificationItem>> refreshMyNotifications() async {
    try {
      return await _client.notification.refreshMyNotifications();
    } catch (e) {
      throw ApiError.from(e);
    }
  }

  /// Triggers authenticated, caller-scoped digest creation for the current
  /// window if due and not already created (Starter-compatible manual sync).
  Future<NotificationDigest?> generateMyDigestNow() async {
    try {
      return await _client.notification.generateMyDigestNow();
    } catch (e) {
      throw ApiError.from(e);
    }
  }

  Stream<NotificationItem> subscribeNotifications() {
    return _client.notification.subscribeNotifications();
  }
}
