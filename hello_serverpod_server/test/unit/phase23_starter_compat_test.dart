import 'package:hello_serverpod_server/src/notifications/notification_policy.dart';
import 'package:hello_serverpod_server/src/notifications/notification_scheduler.dart';
import 'package:test/test.dart';

void main() {
  group('Starter compatibility — NotificationScheduler.isEnabledByEnv', () {
    test('defaults to enabled when unset or true', () {
      expect(NotificationScheduler.isEnabledByEnv(null), isTrue);
      expect(NotificationScheduler.isEnabledByEnv(''), isTrue);
      expect(NotificationScheduler.isEnabledByEnv('true'), isTrue);
      expect(NotificationScheduler.isEnabledByEnv('1'), isTrue);
    });

    test('disables recurring FutureCalls cleanly for Starter flags', () {
      expect(NotificationScheduler.isEnabledByEnv('false'), isFalse);
      expect(NotificationScheduler.isEnabledByEnv('0'), isFalse);
      expect(NotificationScheduler.isEnabledByEnv('off'), isFalse);
      expect(NotificationScheduler.isEnabledByEnv('DISABLED'), isFalse);
    });
  });

  group('Starter compatibility — repeated manual sync idempotency keys', () {
    test('repeated same-day manual notification refreshes share dedupKey', () {
      final bucket = NotificationPolicy.buildDigestWindowKey(
        utcTime: DateTime.utc(2026, 12, 25, 15, 0),
        timezoneOffsetMinutes: 330,
        isWeekly: false,
      );
      final k1 = NotificationPolicy.buildDedupKey(
        authUserId: 'user-a',
        categoryName: 'deadline',
        entityType: 'goal',
        entityId: 42,
        bucket: bucket,
      );
      final k2 = NotificationPolicy.buildDedupKey(
        authUserId: 'user-a',
        categoryName: 'deadline',
        entityType: 'goal',
        entityId: 42,
        bucket: bucket,
      );
      expect(k1, equals(k2));
    });

    test('repeated same-window manual digest calls share windowKey', () {
      final w1 = NotificationPolicy.buildDigestWindowKey(
        utcTime: DateTime.utc(2026, 12, 25, 8, 0),
        timezoneOffsetMinutes: 0,
        isWeekly: false,
      );
      final w2 = NotificationPolicy.buildDigestWindowKey(
        utcTime: DateTime.utc(2026, 12, 25, 22, 0),
        timezoneOffsetMinutes: 0,
        isWeekly: false,
      );
      expect(w1, equals(w2));
    });
  });
}
