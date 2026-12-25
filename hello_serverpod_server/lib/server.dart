import 'dart:io';

import 'package:serverpod_auth_idp_server/core.dart';
import 'package:serverpod_auth_idp_server/providers/email.dart';
import 'package:serverpod_cloud_storage/serverpod_cloud_storage.dart';

import 'src/auth/email_delivery_service.dart';
import 'src/auth/google_auth_config.dart';
import 'src/cache_busting.dart';
import 'src/generated/protocol.dart';
import 'src/generated/serverpod.dart';
import 'src/notifications/notification_scheduler.dart';
import 'src/web/routes/app_config_route.dart';
import 'src/web/routes/metrics_route.dart';

/// The starting point of the Serverpod server.
void run(List<String> args) async {
  // Initialize Serverpod. The generated Serverpod class is already connected
  // with your project's generated code.
  final pod = Serverpod(args);

  // Initialize Serverpod 4.2.0 authentication services using JWT secrets,
  // Email + Password identity provider, and optional Google OAuth identity
  // provider (enabled automatically when googleClientSecret /
  // GOOGLE_CLIENT_SECRET_JSON is configured — never breaks email login).
  final googleIdpConfig = SkillBridgeGoogleAuthConfig.tryLoadFromPod(pod);
  pod.initializeAuthServices(
    tokenManagerBuilders: [
      JwtConfigFromPasswords(),
    ],
    identityProviderBuilders: [
      EmailIdpConfigFromPasswords(
        sendRegistrationVerificationCode: _sendRegistrationVerificationCode,
        sendPasswordResetVerificationCode: _sendPasswordResetVerificationCode,
      ),
      ?googleIdpConfig,
    ],
  );
  if (googleIdpConfig != null) {
    stdout.writeln(
      '[SkillBridge] Google Sign-In IDP enabled (server-side verification active).',
    );
  } else {
    stdout.writeln(
      '[SkillBridge] Google Sign-In IDP awaiting credentials (googleClientSecret / GOOGLE_CLIENT_SECRET_JSON).',
    );
  }

  // Serve all files in the web/static relative directory under /web.
  // These are used by the default web page.
  pod.webServer.addRoute(
    StaticRoute.withCacheBusting(cacheBustingConfig),
    cacheBustingConfig.mountPrefix,
  );

  // Protected Prometheus metrics endpoint (/metrics). Returns 503 if no
  // METRICS_BEARER_TOKEN / serviceSecret is configured, 401 when unauthorized.
  pod.webServer.addRoute(MetricsRoute(), '/metrics');

  // Setup the app config route.
  // We build this configuration based on the servers api url and serve it to
  // the flutter app.
  pod.webServer.addRoute(
    AppConfigRoute(apiConfig: pod.config.apiServer),
    '/assets/assets/config.json',
  );

  // Checks if the flutter web app has been built and serves it if it has.
  final appDir = Directory(Uri(path: 'web/app').toFilePath());
  if (appDir.existsSync()) {
    // Serve the flutter web app under /.
    pod.webServer.addRoute(
      FlutterRoute(
        appDir,
        // If building the Flutter app with WASM, set the below parameter to
        // true and add the --wasm flag to the flutter build command.
        enableWasmHeaders: false,
      ),
      '/',
    );
  } else {
    // If the flutter web app has not been built, serve the build app page.
    final defaultRoute = StaticRoute.file(
      File(
        Uri(path: 'web/pages/build_flutter_app.html').toFilePath(),
      ),
    );

    pod.webServer.addMiddleware(
      FallbackMiddleware(
        fallback: defaultRoute,
        on: (response) => response.statusCode == 404,
      ).call,
      '/',
    );

    pod.webServer.addRoute(
      defaultRoute,
      '/**',
    );
  }

  // Configure cloud storage.
  // This setup works with Serverpod Cloud without extra configuration.
  // If you want to use a custom provider for cloud storage, replace these
  // with your preferred provider.
  pod.addCloudStorage(
    await ServerpodCloudProvider.private(
      fallback: () => DatabaseCloudStorage('private'),
    ),
  );
  pod.addCloudStorage(
    await ServerpodCloudProvider.public(
      fallback: () => DatabaseCloudStorage('public'),
    ),
  );

  // Start the server.
  await pod.start();

  // Idempotently register SkillBridge recurring notification & digest jobs.
  await NotificationScheduler.register(pod);
}

Future<void> _sendRegistrationVerificationCode(
  Session session, {
  required String email,
  required UuidValue accountRequestId,
  required String verificationCode,
  required Transaction? transaction,
}) async {
  await _deliverEmailCode(
    session,
    email: email,
    requestId: accountRequestId,
    verificationCode: verificationCode,
    isPasswordReset: false,
  );
}

Future<void> _sendPasswordResetVerificationCode(
  Session session, {
  required String email,
  required UuidValue passwordResetRequestId,
  required String verificationCode,
  required Transaction? transaction,
}) async {
  await _deliverEmailCode(
    session,
    email: email,
    requestId: passwordResetRequestId,
    verificationCode: verificationCode,
    isPasswordReset: true,
  );
}

Future<void> _deliverEmailCode(
  Session session, {
  required String email,
  required UuidValue requestId,
  required String verificationCode,
  required bool isPasswordReset,
}) async {
  final kind = isPasswordReset ? 'password reset' : 'registration';
  final emailService = EmailDeliveryService.fromSession(session);
  if (emailService.isConfigured) {
    try {
      final sent = await emailService.sendVerificationCode(
        toEmail: email,
        verificationCode: verificationCode,
        isPasswordReset: isPasswordReset,
      );
      if (sent) {
        session.log(
          '[EmailAuth] Delivered $kind verification email (requestId: $requestId).',
          level: LogLevel.info,
        );
        return;
      }
      session.log(
        '[EmailAuth] Email provider rejected $kind delivery (requestId: $requestId).',
        level: LogLevel.error,
      );
    } catch (e) {
      session.log(
        '[EmailAuth] Failed to deliver $kind email (requestId: $requestId): ${e.runtimeType}',
        level: LogLevel.error,
      );
    }
    throw SkillBridgeException(
      code: 'email_delivery_failed',
      message:
          'We could not send your verification email right now. Please try again in a moment.',
      retryable: true,
    );
  }

  // No email provider configured: NEVER claim email was sent in production.
  final runMode = session.serverpod.runMode;
  if (runMode == ServerpodRunMode.development ||
      runMode == ServerpodRunMode.test) {
    session.log(
      '[EmailAuth][dev/test — provider not configured] $kind code for $email '
      '(requestId: $requestId): $verificationCode',
      level: LogLevel.warning,
    );
    return;
  }

  session.log(
    '[EmailAuth] Missing resendApiKey / emailFromAddress for runMode=$runMode; '
    '$kind verification email was not sent.',
    level: LogLevel.error,
  );
  throw SkillBridgeException(
    code: 'email_provider_not_configured',
    message:
        'Email verification is not configured on this server yet. Please contact the administrator.',
    retryable: false,
  );
}
