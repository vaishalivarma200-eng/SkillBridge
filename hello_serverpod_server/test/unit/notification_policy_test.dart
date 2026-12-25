import 'package:hello_serverpod_server/src/notifications/notification_policy.dart';
import 'package:test/test.dart';

void main() {
  group('NotificationPolicy quiet hours', () {
    test('handles overnight quiet hours with UTC+5:30 offset', () {
      // 17:30 UTC == 23:00 IST (inside 22..7 quiet window).
      final insideUtc = DateTime.utc(2026, 12, 24, 17, 30);
      expect(
        NotificationPolicy.isInQuietHours(
          utcTime: insideUtc,
          timezoneOffsetMinutes: 330,
          quietHoursEnabled: true,
          startHour: 22,
          endHour: 7,
        ),
        isTrue,
      );

      // Next end should be 07:00 IST next morning == 01:30 UTC Dec 25.
      final resume = NotificationPolicy.nextQuietHoursEndUtc(
        utcTime: insideUtc,
        timezoneOffsetMinutes: 330,
        endHour: 7,
      );
      expect(resume, DateTime.utc(2026, 12, 25, 1, 30));

      // 03:00 UTC == 08:30 IST (outside 22..7 quiet window).
      final outsideUtc = DateTime.utc(2026, 12, 24, 3, 0);
      expect(
        NotificationPolicy.isInQuietHours(
          utcTime: outsideUtc,
          timezoneOffsetMinutes: 330,
          quietHoursEnabled: true,
          startHour: 22,
          endHour: 7,
        ),
        isFalse,
      );
    });

    test('handles same-day quiet hours window and disabled flag', () {
      final utc = DateTime.utc(2026, 12, 24, 14, 0);
      expect(
        NotificationPolicy.isInQuietHours(
          utcTime: utc,
          timezoneOffsetMinutes: 0,
          quietHoursEnabled: true,
          startHour: 13,
          endHour: 15,
        ),
        isTrue,
      );
      expect(
        NotificationPolicy.isInQuietHours(
          utcTime: utc,
          timezoneOffsetMinutes: 0,
          quietHoursEnabled: false,
          startHour: 13,
          endHour: 15,
        ),
        isFalse,
      );
    });
  });

  group('NotificationPolicy digest keys and dedup keys', () {
    test('computes timezone-aware daily and weekly window keys', () {
      // 2026-12-24 22:00 UTC == 2026-12-25 03:30 IST (+5:30).
      final lateUtc = DateTime.utc(2026, 12, 24, 22, 0);
      expect(
        NotificationPolicy.buildDigestWindowKey(
          utcTime: lateUtc,
          timezoneOffsetMinutes: 0,
          isWeekly: false,
        ),
        '2026-12-24',
      );
      expect(
        NotificationPolicy.buildDigestWindowKey(
          utcTime: lateUtc,
          timezoneOffsetMinutes: 330,
          isWeekly: false,
        ),
        '2026-12-25',
      );
      expect(
        NotificationPolicy.buildDigestWindowKey(
          utcTime: lateUtc,
          timezoneOffsetMinutes: 0,
          isWeekly: true,
        ),
        startsWith('2026-W'),
      );
    });

    test('builds deterministic dedup keys', () {
      final k1 = NotificationPolicy.buildDedupKey(
        authUserId: 'user-1',
        categoryName: 'goalDeadline',
        entityType: 'learning_goal',
        entityId: 42,
        bucket: '2026-12-24',
      );
      final k2 = NotificationPolicy.buildDedupKey(
        authUserId: 'user-1',
        categoryName: 'goalDeadline',
        entityType: 'learning_goal',
        entityId: 42,
        bucket: '2026-12-24',
      );
      expect(k1, k2);
    });
  });

  group('NotificationPolicy preferences and retry backoff', () {
    test('respects master switch, cadence, and proactive flags', () {
      expect(
        NotificationPolicy.isAllowedByPreferences(
          notificationsEnabled: false,
          importantUpdatesEnabled: true,
          ordinaryUpdatesEnabled: true,
          proactiveSuggestionsEnabled: true,
          updateCadenceName: 'balancedDigest',
          isImmediatePriority: true,
          isProactiveGuidance: false,
        ),
        isFalse,
      );
      expect(
        NotificationPolicy.isAllowedByPreferences(
          notificationsEnabled: true,
          importantUpdatesEnabled: true,
          ordinaryUpdatesEnabled: true,
          proactiveSuggestionsEnabled: true,
          updateCadenceName: 'importantOnly',
          isImmediatePriority: false,
          isProactiveGuidance: false,
        ),
        isFalse,
      );
      expect(
        NotificationPolicy.isAllowedByPreferences(
          notificationsEnabled: true,
          importantUpdatesEnabled: true,
          ordinaryUpdatesEnabled: true,
          proactiveSuggestionsEnabled: false,
          updateCadenceName: 'allRelevant',
          isImmediatePriority: true,
          isProactiveGuidance: true,
        ),
        isFalse,
      );
      expect(
        NotificationPolicy.isAllowedByPreferences(
          notificationsEnabled: true,
          importantUpdatesEnabled: true,
          ordinaryUpdatesEnabled: false,
          proactiveSuggestionsEnabled: true,
          updateCadenceName: 'allRelevant',
          isImmediatePriority: true,
          isProactiveGuidance: false,
        ),
        isTrue,
      );
    });

    test('bounds exponential retry backoff between 2m and 60m', () {
      expect(
        NotificationPolicy.retryDelayForAttempt(1),
        const Duration(minutes: 2),
      );
      expect(
        NotificationPolicy.retryDelayForAttempt(3),
        const Duration(minutes: 8),
      );
      expect(
        NotificationPolicy.retryDelayForAttempt(10),
        const Duration(minutes: 60),
      );
    });
  });
}
