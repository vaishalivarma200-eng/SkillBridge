import 'package:flutter_test/flutter_test.dart';
import 'package:hello_serverpod/core/server_url.dart';

void main() {
  group('validateReleaseServerUrl', () {
    test(
      'accepts valid HTTPS production hosts and normalizes trailing slash',
      () {
        expect(
          validateReleaseServerUrl('https://api.skillbridge.app'),
          equals('https://api.skillbridge.app/'),
        );
        expect(
          validateReleaseServerUrl('https://skillbridge-api.serverpod.space/'),
          equals('https://skillbridge-api.serverpod.space/'),
        );
      },
    );

    test('rejects cleartext HTTP in release builds', () {
      expect(
        () => validateReleaseServerUrl('http://api.skillbridge.app'),
        throwsStateError,
      );
    });

    test('rejects localhost, loopback, emulator, and placeholder hosts', () {
      for (final bad in [
        'https://localhost:8080',
        'https://127.0.0.1:8080',
        'https://10.0.2.2:8080',
        'https://0.0.0.0:8080',
        'https://skillbridge.local',
        'https://api.examplepod.com',
        'not-a-url',
      ]) {
        expect(
          () => validateReleaseServerUrl(bad),
          throwsStateError,
          reason: bad,
        );
      }
    });
  });
}
