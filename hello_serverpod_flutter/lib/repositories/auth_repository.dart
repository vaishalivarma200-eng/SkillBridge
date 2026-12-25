import 'package:hello_serverpod_client/hello_serverpod_client.dart';
import 'package:serverpod_auth_core_flutter/serverpod_auth_core_flutter.dart';

import '../core/api_error.dart';
import '../core/google_sign_in_service.dart';

/// Thin repository encapsulating Serverpod 4.2.0 email + password auth calls.
///
/// Passwords are never persisted locally; only the resulting [AuthSuccess]
/// token bundle is saved via [FlutterAuthSessionManager] secure storage.
class AuthRepository {
  final Client _client;

  AuthRepository({required this._client});

  Future<AuthSuccess> login({
    required String email,
    required String password,
  }) async {
    try {
      final authSuccess = await _client.emailIdp.login(
        email: email.trim(),
        password: password,
      );
      await _client.auth.updateSignedInUser(authSuccess);
      return authSuccess;
    } catch (e) {
      throw ApiError.from(e);
    }
  }

  Future<UuidValue> startRegistration({required String email}) async {
    try {
      return await _client.emailIdp.startRegistration(email: email.trim());
    } catch (e) {
      throw ApiError.from(e);
    }
  }

  Future<String> verifyRegistrationCode({
    required UuidValue accountRequestId,
    required String verificationCode,
  }) async {
    try {
      return await _client.emailIdp.verifyRegistrationCode(
        accountRequestId: accountRequestId,
        verificationCode: verificationCode.trim(),
      );
    } catch (e) {
      throw ApiError.from(e);
    }
  }

  Future<AuthSuccess> finishRegistration({
    required String registrationToken,
    required String password,
  }) async {
    try {
      final authSuccess = await _client.emailIdp.finishRegistration(
        registrationToken: registrationToken,
        password: password,
      );
      await _client.auth.updateSignedInUser(authSuccess);
      return authSuccess;
    } catch (e) {
      throw ApiError.from(e);
    }
  }

  Future<UuidValue> startPasswordReset({required String email}) async {
    try {
      return await _client.emailIdp.startPasswordReset(email: email.trim());
    } catch (e) {
      throw ApiError.from(e);
    }
  }

  Future<String> verifyPasswordResetCode({
    required UuidValue passwordResetRequestId,
    required String verificationCode,
  }) async {
    try {
      return await _client.emailIdp.verifyPasswordResetCode(
        passwordResetRequestId: passwordResetRequestId,
        verificationCode: verificationCode.trim(),
      );
    } catch (e) {
      throw ApiError.from(e);
    }
  }

  /// Runs Google's official sign-in flow and verifies the resulting ID token
  /// on the Serverpod backend.
  ///
  /// Returns `null` when the user cancels account selection cleanly.
  /// Never stores or handles any Google OAuth client secret on the client.
  Future<AuthSuccess?> loginWithGoogle() async {
    try {
      final serverConfigured = await _client.googleIdp.isConfigured();
      if (!serverConfigured) {
        throw const ApiError(
          kind: ApiErrorKind.validation,
          code: 'google_auth_not_configured',
          message:
              'Google Sign-In is not configured on this server yet. Please sign in with email and password.',
          retryable: false,
        );
      }

      final idToken = await GoogleSignInService.requestIdToken();
      if (idToken == null) return null;

      final authSuccess = await _client.googleIdp.login(
        idToken: idToken,
        accessToken: null,
      );
      await _client.auth.updateSignedInUser(authSuccess);
      return authSuccess;
    } catch (e) {
      throw ApiError.from(e);
    }
  }

  Future<void> finishPasswordReset({
    required String finishPasswordResetToken,
    required String newPassword,
  }) async {
    try {
      await _client.emailIdp.finishPasswordReset(
        finishPasswordResetToken: finishPasswordResetToken,
        newPassword: newPassword,
      );
    } catch (e) {
      throw ApiError.from(e);
    }
  }
}
