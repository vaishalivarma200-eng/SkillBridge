import 'dart:convert';

import 'package:hello_serverpod_server/src/diagnostics/metrics_registry.dart';
import 'package:hello_serverpod_server/src/notifications/fcm_delivery_provider.dart';
import 'package:hello_serverpod_server/src/shared/rate_limiter.dart';
import 'package:test/test.dart';

class _FakeFcmTransport implements FcmHttpTransport {
  final int statusCode;
  final String responseBody;
  Uri? lastUri;
  Map<String, dynamic>? lastPayload;

  _FakeFcmTransport({required this.statusCode, this.responseBody = '{}'});

  @override
  Future<({int statusCode, String body})> send({
    required Uri uri,
    required Map<String, String> headers,
    required String body,
    required Duration timeout,
  }) async {
    lastUri = uri;
    lastPayload = jsonDecode(body) as Map<String, dynamic>;
    return (statusCode: statusCode, body: responseBody);
  }
}

void main() {
  group('MetricsRegistry', () {
    setUp(() => MetricsRegistry.instance.resetForTest());

    test('exports Prometheus v0.0.4 format without PII', () {
      MetricsRegistry.instance.recordApiRequest('publicExplore.tech');
      MetricsRegistry.instance.recordApiError(
        'publicExplore.tech',
        'rate_limited',
      );
      MetricsRegistry.instance.recordAiCall(succeeded: true, durationMs: 450);
      MetricsRegistry.instance.recordDbLatencyMs(12);
      MetricsRegistry.instance.recordFeedSync(
        kind: 'technology',
        succeeded: true,
      );
      MetricsRegistry.instance.recordNotificationDelivery(
        channel: 'inApp',
        status: 'delivered',
      );
      MetricsRegistry.instance.recordRateLimitRejected();

      final text = MetricsRegistry.instance.renderPrometheusText();
      expect(
        text,
        contains(
          'skillbridge_api_requests_total{endpoint="publicExplore_tech"} 1',
        ),
      );
      expect(
        text,
        contains(
          'skillbridge_api_errors_total{endpoint="publicExplore_tech",code="rate_limited"} 1',
        ),
      );
      expect(text, contains('skillbridge_ai_duration_ms_sum 450'));
      expect(text, contains('skillbridge_ai_duration_ms_count 1'));
      expect(text, contains('skillbridge_db_latency_ms 12'));
      expect(text, contains('skillbridge_rate_limit_rejected_total 1'));
    });
  });

  group('SlidingWindowRateLimiter', () {
    test('allows up to maxRequests then blocks until window advances', () {
      var now = DateTime.utc(2026, 12, 25, 10, 0);
      final limiter = SlidingWindowRateLimiter(
        maxRequests: 2,
        window: const Duration(minutes: 1),
        clock: () => now,
      );

      expect(limiter.allow('client-a'), isTrue);
      expect(limiter.allow('client-a'), isTrue);
      expect(limiter.allow('client-a'), isFalse);
      // Separate key stays unaffected.
      expect(limiter.allow('client-b'), isTrue);

      now = now.add(const Duration(seconds: 61));
      expect(limiter.allow('client-a'), isTrue);
    });
  });

  group('FcmPushSender', () {
    test('fails cleanly without network call when unconfigured', () async {
      final transport = _FakeFcmTransport(statusCode: 200);
      final sender = FcmPushSender(
        config: const FcmConfig(),
        transport: transport,
      );
      final result = await sender.sendToToken(
        deviceToken: 'tok_123',
        title: 'Test',
        body: 'Hello',
        data: const {'k': 'v'},
      );
      expect(result.succeeded, isFalse);
      expect(result.retryable, isFalse);
      expect(transport.lastUri, isNull);
    });

    test(
      'marks UNREGISTERED/404 tokens invalid for automatic deactivation',
      () async {
        final transport = _FakeFcmTransport(
          statusCode: 404,
          responseBody: '{"error":{"status":"UNREGISTERED"}}',
        );
        final sender = FcmPushSender(
          config: const FcmConfig(
            projectId: 'skillbridge-test',
            accessToken: 'oauth_test_token',
          ),
          transport: transport,
        );
        final result = await sender.sendToToken(
          deviceToken: 'expired_tok',
          title: 'Update',
          body: 'New tech update',
          data: const {'deepLink': '/technology'},
        );
        expect(result.succeeded, isFalse);
        expect(result.tokenInvalid, isTrue);
        expect(result.retryable, isFalse);
      },
    );

    test('succeeds on HTTP 200 and sends message envelope', () async {
      final transport = _FakeFcmTransport(statusCode: 200);
      final sender = FcmPushSender(
        config: const FcmConfig(
          projectId: 'skillbridge-test',
          accessToken: 'oauth_test_token',
        ),
        transport: transport,
      );
      final result = await sender.sendToToken(
        deviceToken: 'valid_tok',
        title: 'New Opportunity',
        body: 'Check deadline',
        data: const {'deepLink': '/opportunities'},
      );
      expect(result.succeeded, isTrue);
      expect(
        transport.lastUri.toString(),
        contains('skillbridge-test/messages:send'),
      );
      expect(
        (transport.lastPayload?['message'] as Map)['token'],
        equals('valid_tok'),
      );
    });
  });
}
