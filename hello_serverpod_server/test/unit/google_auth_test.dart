import 'dart:convert';

import 'package:hello_serverpod_server/src/auth/google_auth_config.dart';
import 'package:test/test.dart';

void main() {
  group('SkillBridgeGoogleAuthConfig', () {
    test('treats null, empty, and placeholder values as unconfigured', () {
      expect(SkillBridgeGoogleAuthConfig.tryParseClientSecret(null), isNull);
      expect(SkillBridgeGoogleAuthConfig.tryParseClientSecret(''), isNull);
      expect(SkillBridgeGoogleAuthConfig.tryParseClientSecret('   '), isNull);
      expect(
        SkillBridgeGoogleAuthConfig.tryParseClientSecret(
          'REPLACE_WITH_GOOGLE_WEB_OAUTH_CLIENT_JSON',
        ),
        isNull,
      );
      expect(
        SkillBridgeGoogleAuthConfig.tryParseClientSecret(
          jsonEncode({
            'web': {
              'client_id': 'REPLACE_WITH_CLIENT_ID',
              'client_secret': 'REPLACE_WITH_SECRET',
            },
          }),
        ),
        isNull,
      );
    });

    test('rejects malformed or incomplete JSON safely', () {
      expect(
        SkillBridgeGoogleAuthConfig.tryParseClientSecret('{not-json'),
        isNull,
      );
      expect(
        SkillBridgeGoogleAuthConfig.tryParseClientSecret(
          jsonEncode({
            'installed': {'client_id': 'a', 'client_secret': 'b'},
          }),
        ),
        isNull,
      );
      expect(
        SkillBridgeGoogleAuthConfig.tryParseClientSecret(
          jsonEncode({
            'web': {'client_id': 'a'},
          }),
        ),
        isNull,
      );
    });

    test('parses valid Google Web OAuth JSON', () {
      final raw = jsonEncode({
        'web': {
          'client_id': '123456.apps.googleusercontent.com',
          'client_secret': 'test-only-dummy-value',
          'redirect_uris': ['http://localhost:8080/auth/google/callback'],
        },
      });
      final parsed = SkillBridgeGoogleAuthConfig.tryParseClientSecret(raw);
      expect(parsed, isNotNull);
      expect(parsed!.clientId, equals('123456.apps.googleusercontent.com'));
      expect(parsed.redirectUris, hasLength(1));
    });
  });

  group('GoogleAccountLinkPolicy', () {
    test('allows existing linked Google account', () {
      expect(
        GoogleAccountLinkPolicy.shouldRejectExistingEmail(
          hasExistingGoogleAccount: true,
          hasExistingEmailAccount: true,
        ),
        isFalse,
      );
      expect(
        GoogleAccountLinkPolicy.shouldRejectExistingEmail(
          hasExistingGoogleAccount: true,
          hasExistingEmailAccount: false,
        ),
        isFalse,
      );
    });

    test('blocks duplicate account creation and unsafe auto-linking', () {
      expect(
        GoogleAccountLinkPolicy.shouldRejectExistingEmail(
          hasExistingGoogleAccount: false,
          hasExistingEmailAccount: true,
        ),
        isTrue,
      );
    });

    test('allows brand-new Google account when email is unused', () {
      expect(
        GoogleAccountLinkPolicy.shouldRejectExistingEmail(
          hasExistingGoogleAccount: false,
          hasExistingEmailAccount: false,
        ),
        isFalse,
      );
    });
  });
}
