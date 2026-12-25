import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:serverpod/serverpod.dart';

/// Server-side email delivery configuration read strictly from environment
/// variables (`RESEND_API_KEY`, `EMAIL_FROM_ADDRESS`) or `config/passwords.yaml`
/// (`resendApiKey`, `emailFromAddress`).
///
/// Never hardcodes credentials, never logs API keys, and never exposes secrets
/// to Flutter or client code.
class EmailDeliveryConfig {
  final String? apiKey;
  final String? fromAddress;
  final String baseUrl;
  final Duration timeout;

  const EmailDeliveryConfig({
    this.apiKey,
    this.fromAddress,
    this.baseUrl = 'https://api.resend.com/emails',
    this.timeout = const Duration(seconds: 12),
  });

  bool get isConfigured => _isRealValue(apiKey) && _isRealValue(fromAddress);

  factory EmailDeliveryConfig.fromSession(Session session) {
    final envKey = Platform.environment['RESEND_API_KEY']?.trim();
    final envFrom = Platform.environment['EMAIL_FROM_ADDRESS']?.trim();
    final pwKey = session.serverpod.getPassword('resendApiKey')?.trim();
    final pwFrom = session.serverpod.getPassword('emailFromAddress')?.trim();

    return EmailDeliveryConfig(
      apiKey: _isRealValue(envKey) ? envKey : pwKey,
      fromAddress: _isRealValue(envFrom) ? envFrom : pwFrom,
    );
  }

  static bool _isRealValue(String? value) {
    if (value == null) return false;
    final trimmed = value.trim();
    if (trimmed.isEmpty) return false;
    final upper = trimmed.toUpperCase();
    return !upper.startsWith('REPLACE_WITH_');
  }
}

/// Pluggable HTTP transport for pure-Dart unit testing without live email sends.
abstract interface class EmailHttpTransport {
  Future<({int statusCode, String body})> postJson({
    required Uri uri,
    required Map<String, String> headers,
    required String body,
    required Duration timeout,
  });
}

class DartIoEmailHttpTransport implements EmailHttpTransport {
  const DartIoEmailHttpTransport();

  @override
  Future<({int statusCode, String body})> postJson({
    required Uri uri,
    required Map<String, String> headers,
    required String body,
    required Duration timeout,
  }) async {
    final client = HttpClient();
    client.connectionTimeout = timeout;
    try {
      final request = await client.postUrl(uri).timeout(timeout);
      headers.forEach(request.headers.set);
      final bytes = utf8.encode(body);
      request.contentLength = bytes.length;
      request.add(bytes);
      final response = await request.close().timeout(timeout);
      final respBody = await response
          .transform(utf8.decoder)
          .join()
          .timeout(timeout);
      return (statusCode: response.statusCode, body: respBody);
    } finally {
      client.close(force: true);
    }
  }
}

/// Sends SkillBridge verification and password-reset emails via Resend's HTTPS
/// API (preferred on Serverpod Cloud where outbound SMTP ports may be restricted).
///
/// Returns `true` ONLY when the upstream provider actually accepts the email
/// (`HTTP 2xx`). Never pretends an email was sent when unconfigured or failing.
class EmailDeliveryService {
  final EmailDeliveryConfig config;
  final EmailHttpTransport transport;

  const EmailDeliveryService({
    required this.config,
    this.transport = const DartIoEmailHttpTransport(),
  });

  factory EmailDeliveryService.fromSession(Session session) =>
      EmailDeliveryService(config: EmailDeliveryConfig.fromSession(session));

  bool get isConfigured => config.isConfigured;

  Future<bool> sendVerificationCode({
    required String toEmail,
    required String verificationCode,
    required bool isPasswordReset,
  }) async {
    if (!isConfigured) return false;

    final subject = isPasswordReset
        ? 'Your SkillBridge password reset code'
        : 'Verify your SkillBridge account';
    final heading = isPasswordReset
        ? 'Reset your SkillBridge password'
        : 'Welcome to SkillBridge';
    final intro = isPasswordReset
        ? 'Use this code to reset your password:'
        : 'Use this code to verify your email and finish creating your account:';

    final textBody =
        '$heading\n\n$intro\n\n$verificationCode\n\nIf you did not request this, you can safely ignore this email.';
    final htmlBody =
        '<div style="font-family:sans-serif;max-width:480px;margin:auto;color:#244B3A;">'
        '<h2>$heading</h2>'
        '<p>$intro</p>'
        '<p style="font-size:28px;font-weight:800;letter-spacing:4px;padding:12px 16px;background:#EAF0E8;border-radius:10px;display:inline-block;">'
        '${_escapeHtml(verificationCode)}'
        '</p>'
        '<p style="color:#65665D;font-size:13px;">If you did not request this, you can safely ignore this email.</p>'
        '</div>';

    final payload = jsonEncode(<String, dynamic>{
      'from': config.fromAddress,
      'to': <String>[toEmail.trim()],
      'subject': subject,
      'text': textBody,
      'html': htmlBody,
    });

    final response = await transport.postJson(
      uri: Uri.parse(config.baseUrl),
      headers: <String, String>{
        'Authorization': 'Bearer ${config.apiKey}',
        'Content-Type': 'application/json; charset=utf-8',
      },
      body: payload,
      timeout: config.timeout,
    );
    return response.statusCode >= 200 && response.statusCode < 300;
  }

  String _escapeHtml(String raw) => raw
      .replaceAll('&', '&amp;')
      .replaceAll('<', '&lt;')
      .replaceAll('>', '&gt;')
      .replaceAll('"', '&quot;');
}
