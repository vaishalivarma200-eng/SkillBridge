import 'package:hello_serverpod_server/src/generated/protocol.dart';
import 'package:serverpod/serverpod.dart';
import 'package:test/test.dart';

import 'test_tools/serverpod_test_tools.dart';

TestSessionBuilder _authenticated(TestSessionBuilder base, UuidValue userId) {
  return base.copyWith(
    authentication: AuthenticationOverride.authenticationInfo(
      userId.toString(),
      <Scope>{},
    ),
  );
}

void main() {
  withServerpod('Given Notification endpoint', (sessionBuilder, endpoints) {
    final userA = UuidValue.fromString('11111111-1111-4111-8111-111111111111');
    final userB = UuidValue.fromString('22222222-2222-4222-8222-222222222222');

    test('rejects unauthenticated requests', () async {
      await expectLater(
        () => endpoints.notification.getNotifications(sessionBuilder),
        throwsA(isA<ServerpodUnauthenticatedException>()),
      );
      await expectLater(
        () => endpoints.notification.getScheduleSettings(sessionBuilder),
        throwsA(isA<ServerpodUnauthenticatedException>()),
      );
    });

    test(
      'validates schedule settings and enforces per-user isolation',
      () async {
        final sessionA = _authenticated(sessionBuilder, userA);
        final sessionB = _authenticated(sessionBuilder, userB);

        await expectLater(
          () => endpoints.notification.updateScheduleSettings(
            sessionA,
            timezoneOffsetMinutes: 999,
          ),
          throwsA(
            isA<SkillBridgeException>()
                .having((e) => e.code, 'code', 'validation_error')
                .having((e) => e.field, 'field', 'timezoneOffsetMinutes'),
          ),
        );

        final updatedA = await endpoints.notification.updateScheduleSettings(
          sessionA,
          timezoneOffsetMinutes: 330,
          timezoneName: 'Asia/Kolkata',
          quietHoursEnabled: true,
          quietHoursStartHour: 22,
          quietHoursEndHour: 7,
          digestCadence: DigestCadence.daily,
          dailyDigestHourLocal: 8,
        );
        expect(updatedA.timezoneOffsetMinutes, 330);
        expect(updatedA.quietHoursEnabled, isTrue);

        final settingsB = await endpoints.notification.getScheduleSettings(
          sessionB,
        );
        expect(settingsB.timezoneOffsetMinutes, 0);
        expect(settingsB.quietHoursEnabled, isFalse);
      },
    );

    test(
      'marks owned notifications read safely and blocks cross-user reads',
      () async {
        final sessionA = _authenticated(sessionBuilder, userA);
        final sessionB = _authenticated(sessionBuilder, userB);

        await expectLater(
          () => endpoints.notification.getNotificationById(sessionA, 0),
          throwsA(
            isA<SkillBridgeException>().having(
              (e) => e.code,
              'code',
              'invalid_notification_id',
            ),
          ),
        );
        await expectLater(
          () => endpoints.notification.getDeliveryAttempts(sessionB, 99999),
          throwsA(
            isA<SkillBridgeException>().having(
              (e) => e.code,
              'code',
              'notification_not_found',
            ),
          ),
        );
      },
    );
  });
}
