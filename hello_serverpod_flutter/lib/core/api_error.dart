import 'dart:async';

import 'package:hello_serverpod_client/hello_serverpod_client.dart';
import 'package:serverpod_auth_idp_client/serverpod_auth_idp_client.dart';

/// Broad, UI-safe error categories for SkillBridge API calls.
enum ApiErrorKind {
  unauthorized,
  network,
  server,
  validation,
  unknown,
}

/// Safe, structured representation of an API or authentication error.
///
/// Never carries stack traces, raw tokens, passwords, or internal secrets.
class ApiError implements Exception {
  final ApiErrorKind kind;
  final String message;
  final String? code;
  final String? field;
  final bool retryable;

  const ApiError({
    required this.kind,
    required this.message,
    this.code,
    this.field,
    this.retryable = false,
  });

  bool get isUnauthorized => kind == ApiErrorKind.unauthorized;
  bool get isNetwork => kind == ApiErrorKind.network;
  bool get isValidation => kind == ApiErrorKind.validation;
  bool get isServer => kind == ApiErrorKind.server;

  factory ApiError.from(Object error) {
    if (error is ApiError) return error;

    if (error is SkillBridgeException) {
      return _fromSkillBridgeException(error);
    }

    if (error is EmailAccountLoginException) {
      return _fromEmailLoginException(error);
    }

    if (error is EmailAccountRequestException) {
      return _fromEmailRequestException(error);
    }

    if (error is EmailAccountPasswordResetException) {
      return _fromPasswordResetException(error);
    }

    if (error is GoogleIdTokenVerificationException) {
      return const ApiError(
        kind: ApiErrorKind.unauthorized,
        code: 'google_token_verification_failed',
        message:
            'We could not verify your Google account token. Please try again or sign in with email and password.',
        retryable: true,
      );
    }

    if (error is AuthUserBlockedException) {
      return const ApiError(
        kind: ApiErrorKind.unauthorized,
        code: 'account_blocked',
        message: 'This account is currently blocked. Please contact support.',
        retryable: false,
      );
    }

    if (error is RefreshTokenMalformedException ||
        error is RefreshTokenNotFoundException ||
        error is RefreshTokenExpiredException ||
        error is RefreshTokenInvalidSecretException) {
      return const ApiError(
        kind: ApiErrorKind.unauthorized,
        code: 'session_expired',
        message: 'Your session has expired. Please sign in again.',
        retryable: false,
      );
    }

    if (error is TimeoutException) {
      return const ApiError(
        kind: ApiErrorKind.network,
        code: 'timeout',
        message:
            'The server took too long to respond. Please check your connection and try again.',
        retryable: true,
      );
    }

    if (error is ServerpodClientException) {
      return _fromServerpodClientException(error);
    }

    final typeName = error.runtimeType.toString();
    if (typeName.contains('SocketException') ||
        typeName.contains('ClientException') ||
        typeName.contains('HandshakeException') ||
        typeName.contains('NetworkException')) {
      return const ApiError(
        kind: ApiErrorKind.network,
        code: 'network_error',
        message:
            'Unable to reach the SkillBridge server. Please check your connection.',
        retryable: true,
      );
    }

    return const ApiError(
      kind: ApiErrorKind.unknown,
      code: 'unknown_error',
      message: 'Something unexpected happened. Please try again.',
      retryable: false,
    );
  }

  static ApiError _fromSkillBridgeException(SkillBridgeException error) {
    final code = error.code;
    final kind = switch (code) {
      'unauthenticated' ||
      'invalid_auth_identity' ||
      'forbidden' ||
      'forbidden_verification_status' => ApiErrorKind.unauthorized,
      'validation_error' || 'invalid_input' => ApiErrorKind.validation,
      _ => ApiErrorKind.server,
    };

    return ApiError(
      kind: kind,
      code: code,
      field: error.field,
      retryable: error.retryable,
      message: _sanitizeMessage(
        error.message,
        fallback: kind == ApiErrorKind.unauthorized
            ? 'Please sign in to continue.'
            : 'The request could not be completed.',
      ),
    );
  }

  static ApiError _fromEmailLoginException(EmailAccountLoginException error) {
    return switch (error.reason) {
      EmailAccountLoginExceptionReason.invalidCredentials => const ApiError(
        kind: ApiErrorKind.unauthorized,
        code: 'invalid_credentials',
        message: 'Incorrect email or password.',
        retryable: false,
      ),
      EmailAccountLoginExceptionReason.tooManyAttempts => const ApiError(
        kind: ApiErrorKind.unauthorized,
        code: 'too_many_attempts',
        message: 'Too many failed sign-in attempts. Please wait and try again.',
        retryable: true,
      ),
      EmailAccountLoginExceptionReason.unknown => const ApiError(
        kind: ApiErrorKind.server,
        code: 'login_failed',
        message: 'Unable to sign in right now. Please try again.',
        retryable: true,
      ),
    };
  }

  static ApiError _fromEmailRequestException(
    EmailAccountRequestException error,
  ) {
    return switch (error.reason) {
      EmailAccountRequestExceptionReason.expired => const ApiError(
        kind: ApiErrorKind.validation,
        code: 'registration_expired',
        message:
            'That verification code has expired. Please request a new one.',
        retryable: false,
      ),
      EmailAccountRequestExceptionReason.invalid => const ApiError(
        kind: ApiErrorKind.validation,
        code: 'invalid_verification_code',
        message: 'Invalid verification code or registration request.',
        retryable: false,
      ),
      EmailAccountRequestExceptionReason.policyViolation => const ApiError(
        kind: ApiErrorKind.validation,
        code: 'password_policy_violation',
        field: 'password',
        message:
            'Password must be at least 8 characters without leading or trailing spaces.',
        retryable: false,
      ),
      EmailAccountRequestExceptionReason.tooManyAttempts => const ApiError(
        kind: ApiErrorKind.validation,
        code: 'too_many_attempts',
        message: 'Too many registration attempts. Please wait and try again.',
        retryable: true,
      ),
      EmailAccountRequestExceptionReason.unknown => const ApiError(
        kind: ApiErrorKind.server,
        code: 'registration_failed',
        message: 'Unable to complete registration right now. Please try again.',
        retryable: true,
      ),
    };
  }

  static ApiError _fromPasswordResetException(
    EmailAccountPasswordResetException error,
  ) {
    return switch (error.reason) {
      EmailAccountPasswordResetExceptionReason.expired => const ApiError(
        kind: ApiErrorKind.validation,
        code: 'reset_expired',
        message: 'That reset code has expired. Please request a new one.',
        retryable: false,
      ),
      EmailAccountPasswordResetExceptionReason.invalid => const ApiError(
        kind: ApiErrorKind.validation,
        code: 'invalid_reset_code',
        message: 'Invalid verification code or password reset request.',
        retryable: false,
      ),
      EmailAccountPasswordResetExceptionReason.policyViolation => const ApiError(
        kind: ApiErrorKind.validation,
        code: 'password_policy_violation',
        field: 'newPassword',
        message:
            'Password must be at least 8 characters without leading or trailing spaces.',
        retryable: false,
      ),
      EmailAccountPasswordResetExceptionReason.tooManyAttempts =>
        const ApiError(
          kind: ApiErrorKind.validation,
          code: 'too_many_attempts',
          message:
              'Too many password reset attempts. Please wait and try again.',
          retryable: true,
        ),
      EmailAccountPasswordResetExceptionReason.unknown => const ApiError(
        kind: ApiErrorKind.server,
        code: 'password_reset_failed',
        message: 'Unable to reset password right now. Please try again.',
        retryable: true,
      ),
    };
  }

  static ApiError _fromServerpodClientException(
    ServerpodClientException error,
  ) {
    return switch (error) {
      ServerpodClientNetworkException() => const ApiError(
        kind: ApiErrorKind.network,
        code: 'connection_failed',
        message:
            'Unable to connect to the SkillBridge server. Please check your network.',
        retryable: true,
      ),
      ServerpodClientUnauthorized() ||
      ServerpodClientForbidden() => const ApiError(
        kind: ApiErrorKind.unauthorized,
        code: 'unauthorized',
        message:
            'Your session is invalid or has expired. Please sign in again.',
        retryable: false,
      ),
      ServerpodClientBadRequest() => const ApiError(
        kind: ApiErrorKind.validation,
        code: 'bad_request',
        message: 'Please check your input and try again.',
        retryable: false,
      ),
      ServerpodClientNotFound() => const ApiError(
        kind: ApiErrorKind.server,
        code: 'not_found',
        message: 'The requested resource could not be found.',
        retryable: false,
      ),
      ServerpodClientInternalServerError() => const ApiError(
        kind: ApiErrorKind.server,
        code: 'server_error',
        message: 'The server encountered an error. Please try again shortly.',
        retryable: true,
      ),
      ServerpodClientUnknownHttpException(:final statusCode) =>
        statusCode == 401 || statusCode == 403
            ? const ApiError(
                kind: ApiErrorKind.unauthorized,
                code: 'unauthorized',
                message:
                    'Your session is invalid or has expired. Please sign in again.',
                retryable: false,
              )
            : statusCode >= 400 && statusCode < 500
            ? const ApiError(
                kind: ApiErrorKind.validation,
                code: 'bad_request',
                message: 'Please check your input and try again.',
                retryable: false,
              )
            : const ApiError(
                kind: ApiErrorKind.server,
                code: 'server_error',
                message:
                    'The server encountered an error. Please try again shortly.',
                retryable: true,
              ),
      ServerpodClientUnknownException() => const ApiError(
        kind: ApiErrorKind.unknown,
        code: 'unknown_client_error',
        message: 'Something unexpected happened. Please try again.',
        retryable: false,
      ),
    };
  }

  static String _sanitizeMessage(String raw, {required String fallback}) {
    final trimmed = raw.trim();
    if (trimmed.isEmpty) return fallback;

    final lower = trimmed.toLowerCase();
    const sensitiveMarkers = [
      'stacktrace',
      'stack trace',
      '#0 ',
      'bearer ',
      'refresh_token',
      'refreshtoken',
      'privatekey',
      'secret',
      'passwordhash',
      'jwt',
    ];
    for (final marker in sensitiveMarkers) {
      if (lower.contains(marker)) return fallback;
    }

    return trimmed.length > 240 ? '${trimmed.substring(0, 240)}...' : trimmed;
  }

  @override
  String toString() => 'ApiError(kind: $kind, code: $code, message: $message)';
}
