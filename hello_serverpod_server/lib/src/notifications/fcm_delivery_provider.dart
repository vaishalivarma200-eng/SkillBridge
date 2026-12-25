import 'dart:convert';
import 'dart:io';

import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import 'notification_delivery_provider.dart';

/// Server-side configuration for Firebase Cloud Messaging (FCM) HTTP v1.
///
/// Read strictly from environment variables (`FIREBASE_PROJECT_ID`,
/// `FIREBASE_ACCESS_TOKEN`) or `config/passwords.yaml`. Never hardcodes keys.
class FcmConfig {
  final String? projectId;
  final String? accessToken;
  final Duration timeout;

  const FcmConfig({
    this.projectId,
    this.accessToken,
    this.timeout = const Duration(seconds: 10),
  });

  bool get isConfigured => _isReal(projectId) && _isReal(accessToken);

  factory FcmConfig.fromSession(Session session) {
    final envProject = Platform.environment['FIREBASE_PROJECT_ID']?.trim();
    final envToken = Platform.environment['FIREBASE_ACCESS_TOKEN']?.trim();
    final pwProject = session.serverpod
        .getPassword('firebaseProjectId')
        ?.trim();
    final pwToken = session.serverpod
        .getPassword('firebaseAccessToken')
        ?.trim();

    return FcmConfig(
      projectId: _isReal(envProject) ? envProject : pwProject,
      accessToken: _isReal(envToken) ? envToken : pwToken,
    );
  }

  static bool _isReal(String? value) {
    if (value == null) return false;
    final t = value.trim();
    return t.isNotEmpty && !t.toUpperCase().startsWith('REPLACE_WITH_');
  }
}

/// Pluggable HTTP transport allowing pure-Dart tests without Firebase credentials.
abstract interface class FcmHttpTransport {
  Future<({int statusCode, String body})> send({
    required Uri uri,
    required Map<String, String> headers,
    required String body,
    required Duration timeout,
  });
}

class DartIoFcmHttpTransport implements FcmHttpTransport {
  const DartIoFcmHttpTransport();

  @override
  Future<({int statusCode, String body})> send({
    required Uri uri,
    required Map<String, String> headers,
    required String body,
    required Duration timeout,
  }) async {
    final client = HttpClient();
    client.connectionTimeout = timeout;
    try {
      final req = await client.postUrl(uri).timeout(timeout);
      headers.forEach(req.headers.set);
      final bytes = utf8.encode(body);
      req.contentLength = bytes.length;
      req.add(bytes);
      final resp = await req.close().timeout(timeout);
      final respBody = await resp
          .transform(utf8.decoder)
          .join()
          .timeout(timeout);
      return (statusCode: resp.statusCode, body: respBody);
    } finally {
      client.close(force: true);
    }
  }
}

/// Outcome classification returned by [FcmPushSender] so callers can safely
/// deactivate expired/invalid tokens without crashing delivery loops.
class FcmSendResult {
  final bool succeeded;
  final bool tokenInvalid;
  final bool retryable;
  final String? errorSummary;

  const FcmSendResult({
    required this.succeeded,
    this.tokenInvalid = false,
    this.retryable = false,
    this.errorSummary,
  });
}

/// Pure-Dart FCM HTTP v1 sender compatible with Serverpod's notification outbox.
class FcmPushSender {
  final FcmConfig config;
  final FcmHttpTransport transport;

  const FcmPushSender({
    required this.config,
    this.transport = const DartIoFcmHttpTransport(),
  });

  bool get isConfigured => config.isConfigured;

  Future<FcmSendResult> sendToToken({
    required String deviceToken,
    required String title,
    required String body,
    required Map<String, String> data,
  }) async {
    if (!isConfigured) {
      return const FcmSendResult(
        succeeded: false,
        retryable: false,
        errorSummary: 'FCM credentials not configured on server.',
      );
    }

    final uri = Uri.parse(
      'https://fcm.googleapis.com/v1/projects/${Uri.encodeComponent(config.projectId!)}/messages:send',
    );
    final payload = jsonEncode(<String, dynamic>{
      'message': <String, dynamic>{
        'token': deviceToken,
        'notification': <String, String>{'title': title, 'body': body},
        'data': data,
        'android': <String, dynamic>{'priority': 'high'},
      },
    });

    try {
      final resp = await transport.send(
        uri: uri,
        headers: <String, String>{
          'Authorization': 'Bearer ${config.accessToken}',
          'Content-Type': 'application/json; charset=utf-8',
        },
        body: payload,
        timeout: config.timeout,
      );
      if (resp.statusCode >= 200 && resp.statusCode < 300) {
        return const FcmSendResult(succeeded: true);
      }

      final upper = resp.body.toUpperCase();
      final unregistered =
          resp.statusCode == 404 ||
          upper.contains('UNREGISTERED') ||
          upper.contains('SENDER_ID_MISMATCH');
      if (unregistered) {
        return const FcmSendResult(
          succeeded: false,
          tokenInvalid: true,
          retryable: false,
          errorSummary: 'Device token expired or unregistered.',
        );
      }
      if (resp.statusCode == 400) {
        return const FcmSendResult(
          succeeded: false,
          tokenInvalid: true,
          retryable: false,
          errorSummary: 'Invalid FCM payload or device token.',
        );
      }
      return FcmSendResult(
        succeeded: false,
        retryable: resp.statusCode == 429 || resp.statusCode >= 500,
        errorSummary: 'FCM rejected push (HTTP ${resp.statusCode}).',
      );
    } catch (e) {
      return FcmSendResult(
        succeeded: false,
        retryable: true,
        errorSummary: 'FCM network failure (${e.runtimeType}).',
      );
    }
  }
}

/// Optional Serverpod [NotificationDeliveryProvider] for Android FCM push.
///
/// Reuses SkillBridge's existing [NotificationItem] outbox and never replaces
/// [InAppDeliveryProvider]. Deactivates unregistered tokens automatically.
class FcmDeliveryProvider implements NotificationDeliveryProvider {
  const FcmDeliveryProvider();

  @override
  NotificationChannel get channel => NotificationChannel.push;

  @override
  Future<DeliveryOutcome> deliver(
    Session session,
    NotificationItem item,
  ) async {
    final sender = FcmPushSender(config: FcmConfig.fromSession(session));
    if (!sender.isConfigured) {
      return const DeliveryOutcome.failure(
        errorSummary:
            'FCM push not configured (in-app notifications remain active).',
        retryable: false,
      );
    }

    final tokens = await DevicePushToken.db.find(
      session,
      where: (t) =>
          t.authUserId.equals(item.authUserId) & t.isActive.equals(true),
    );
    if (tokens.isEmpty) {
      return const DeliveryOutcome.failure(
        errorSummary: 'No active registered Android push tokens for user.',
        retryable: false,
      );
    }

    var anySent = false;
    var anyRetryable = false;
    String? lastError;

    for (final row in tokens) {
      final result = await sender.sendToToken(
        deviceToken: row.token,
        title: item.title,
        body: item.body,
        data: <String, String>{
          'notificationId': '${item.id ?? ''}',
          'category': item.category.name,
          'deepLink': item.deepLinkTarget,
        },
      );
      if (result.succeeded) {
        anySent = true;
      } else {
        lastError = result.errorSummary;
        if (result.retryable) anyRetryable = true;
        if (result.tokenInvalid) {
          row.isActive = false;
          row.updatedAt = DateTime.now().toUtc();
          await DevicePushToken.db.updateRow(
            session,
            row,
            columns: (t) => [t.isActive, t.updatedAt],
          );
        }
      }
    }

    if (anySent) return const DeliveryOutcome.success();
    return DeliveryOutcome.failure(
      errorSummary: lastError ?? 'FCM push delivery failed.',
      retryable: anyRetryable,
    );
  }
}
