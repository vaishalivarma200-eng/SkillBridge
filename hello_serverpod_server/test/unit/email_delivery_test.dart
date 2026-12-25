import 'dart:convert';

import 'package:hello_serverpod_server/src/auth/email_delivery_service.dart';
import 'package:test/test.dart';

class _FakeEmailTransport implements EmailHttpTransport {
  Uri? lastUri;
  Map<String, String>? lastHeaders;
  Map<String, dynamic>? lastBody;
  final int statusCode;

  _FakeEmailTransport({required this.statusCode});

  @override
  Future<({int statusCode, String body})> postJson({
    required Uri uri,
    required Map<String, String> headers,
    required String body,
    required Duration timeout,
  }) async {
    lastUri = uri;
    lastHeaders = headers;
    lastBody = jsonDecode(body) as Map<String, dynamic>;
    return (statusCode: statusCode, body: '{"id":"msg_123"}');
  }
}

void main() {
  group('EmailDeliveryConfig & EmailDeliveryService', () {
    test('treats empty and placeholder values as unconfigured', () {
      const empty = EmailDeliveryConfig();
      const placeholder = EmailDeliveryConfig(
        apiKey: 'REPLACE_WITH_RESEND_API_KEY',
        fromAddress: 'SkillBridge <no-reply@example.com>',
      );
      expect(empty.isConfigured, isFalse);
      expect(placeholder.isConfigured, isFalse);
    });

    test('returns false without calling transport when unconfigured', () async {
      final transport = _FakeEmailTransport(statusCode: 200);
      final service = EmailDeliveryService(
        config: const EmailDeliveryConfig(),
        transport: transport,
      );
      final ok = await service.sendVerificationCode(
        toEmail: 'user@example.com',
        verificationCode: '123456',
        isPasswordReset: false,
      );
      expect(ok, isFalse);
      expect(transport.lastUri, isNull);
    });

    test('sends authenticated HTTPS request with verification code', () async {
      final transport = _FakeEmailTransport(statusCode: 200);
      final service = EmailDeliveryService(
        config: const EmailDeliveryConfig(
          apiKey: 're_test_key_only',
          fromAddress: 'SkillBridge <no-reply@verified.test>',
        ),
        transport: transport,
      );
      final ok = await service.sendVerificationCode(
        toEmail: 'learner@example.com',
        verificationCode: '987654',
        isPasswordReset: false,
      );
      expect(ok, isTrue);
      expect(
        transport.lastHeaders?['Authorization'],
        equals('Bearer re_test_key_only'),
      );
      expect(transport.lastBody?['to'], equals(['learner@example.com']));
      expect(transport.lastBody?['text'], contains('987654'));
      expect(
        transport.lastBody?['subject'],
        equals('Verify your SkillBridge account'),
      );
    });

    test('returns false when provider rejects request', () async {
      final transport = _FakeEmailTransport(statusCode: 403);
      final service = EmailDeliveryService(
        config: const EmailDeliveryConfig(
          apiKey: 're_bad_key',
          fromAddress: 'SkillBridge <no-reply@verified.test>',
        ),
        transport: transport,
      );
      final ok = await service.sendVerificationCode(
        toEmail: 'learner@example.com',
        verificationCode: '112233',
        isPasswordReset: true,
      );
      expect(ok, isFalse);
    });
  });
}
