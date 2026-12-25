import 'package:google_sign_in/google_sign_in.dart';

import 'api_error.dart';

/// Official Google Sign-In wrapper for Flutter using `google_sign_in` 7.2.0.
///
/// Security:
/// - NEVER holds a Google OAuth `client_secret` in Flutter.
/// - Accepts only the public Web OAuth Client ID via
///   `--dart-define=GOOGLE_SERVER_CLIENT_ID=<id>.apps.googleusercontent.com`
///   so Google mints an OpenID `idToken` whose `aud` claim matches the
///   Serverpod backend's `GoogleClientSecret.clientId`.
/// - Returns only the short-lived `idToken`; the backend cryptographically
///   verifies it via Serverpod's official `GoogleIdpUtils.fetchAccountDetails`.
class GoogleSignInService {
  GoogleSignInService._();

  static const String _serverClientId = String.fromEnvironment(
    'GOOGLE_SERVER_CLIENT_ID',
  );

  static bool _initialized = false;

  /// Whether a real public Web Client ID was passed at build/run time.
  static bool get isClientConfigured {
    final id = _serverClientId.trim();
    return id.isNotEmpty &&
        !id.toUpperCase().startsWith('REPLACE_WITH_') &&
        id.endsWith('.apps.googleusercontent.com');
  }

  static Future<void> _ensureInitialized() async {
    if (_initialized) return;
    await GoogleSignIn.instance.initialize(
      serverClientId: _serverClientId.trim(),
    );
    _initialized = true;
  }

  /// Launches Google's official interactive sign-in flow and returns the
  /// verified-candidate OpenID `idToken`, or `null` if the user cancelled.
  static Future<String?> requestIdToken() async {
    if (!isClientConfigured) {
      throw const ApiError(
        kind: ApiErrorKind.validation,
        code: 'google_client_not_configured',
        message:
            'Google Sign-In is not configured in this app build yet. Please sign in with email and password.',
        retryable: false,
      );
    }

    await _ensureInitialized();

    if (!GoogleSignIn.instance.supportsAuthenticate()) {
      throw const ApiError(
        kind: ApiErrorKind.validation,
        code: 'google_platform_unsupported',
        message:
            'Google Sign-In is not available on this platform yet. Please sign in with email and password.',
        retryable: false,
      );
    }

    try {
      final account = await GoogleSignIn.instance.authenticate();
      final idToken = account.authentication.idToken?.trim();
      if (idToken == null || idToken.isEmpty) {
        throw const ApiError(
          kind: ApiErrorKind.server,
          code: 'google_missing_id_token',
          message:
              'Google did not return a sign-in token. Please try again or use email and password.',
          retryable: true,
        );
      }
      return idToken;
    } on GoogleSignInException catch (e) {
      if (e.code == GoogleSignInExceptionCode.canceled ||
          e.code == GoogleSignInExceptionCode.interrupted) {
        return null;
      }
      throw const ApiError(
        kind: ApiErrorKind.unauthorized,
        code: 'google_sign_in_failed',
        message:
            'Google Sign-In could not be completed. Please try again or use email and password.',
        retryable: true,
      );
    }
  }

  /// Clears Google's local account selection on logout without throwing if
  /// Google Sign-In was never initialized during this session.
  static Future<void> signOutSilently() async {
    if (!_initialized) return;
    try {
      await GoogleSignIn.instance.signOut();
    } catch (_) {
      // Never block Serverpod session sign-out on local Google cache cleanup.
    }
  }
}
