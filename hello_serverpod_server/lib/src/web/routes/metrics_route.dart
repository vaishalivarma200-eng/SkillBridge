import 'dart:io';

import 'package:serverpod/serverpod.dart';

import '../../diagnostics/metrics_registry.dart';

/// Protected Prometheus `/metrics` endpoint mounted on Serverpod's web server.
///
/// Security:
/// - Always requires `Authorization: Bearer <token>` matching
///   `METRICS_BEARER_TOKEN` env var or `metricsBearerToken` / `serviceSecret`
///   from `config/passwords.yaml`.
/// - Returns `401 Unauthorized` when missing or invalid, and `503` if no token
///   is configured (never exposes metrics unauthenticated).
class MetricsRoute extends Route {
  @override
  Future<Result> handleCall(Session session, Request request) async {
    final expected = _resolveExpectedToken(session);
    if (expected == null || expected.isEmpty) {
      return Response(
        503,
        body: Body.fromString(
          'Metrics endpoint disabled: no scrape token set.',
        ),
      );
    }

    final header = request.headers['authorization']?.firstOrNull ?? '';
    final supplied = header.startsWith('Bearer ')
        ? header.substring('Bearer '.length).trim()
        : '';

    if (!_constantTimeEquals(supplied, expected)) {
      return Response(
        401,
        body: Body.fromString('Unauthorized'),
      );
    }

    final text = MetricsRegistry.instance.renderPrometheusText();
    return Response.ok(
      body: Body.fromString(
        text,
        mimeType: MimeType.plainText,
      ),
    );
  }

  String? _resolveExpectedToken(Session session) {
    final env = Platform.environment['METRICS_BEARER_TOKEN']?.trim();
    if (env != null && env.isNotEmpty && !env.startsWith('REPLACE_WITH_')) {
      return env;
    }
    final pwMetrics = session.serverpod
        .getPassword('metricsBearerToken')
        ?.trim();
    if (pwMetrics != null &&
        pwMetrics.isNotEmpty &&
        !pwMetrics.startsWith('REPLACE_WITH_')) {
      return pwMetrics;
    }
    final pwService = session.serverpod.getPassword('serviceSecret')?.trim();
    if (pwService != null &&
        pwService.isNotEmpty &&
        !pwService.startsWith('REPLACE_WITH_')) {
      return pwService;
    }
    return null;
  }

  bool _constantTimeEquals(String a, String b) {
    if (a.length != b.length) return false;
    var diff = 0;
    for (var i = 0; i < a.length; i++) {
      diff |= a.codeUnitAt(i) ^ b.codeUnitAt(i);
    }
    return diff == 0;
  }
}
