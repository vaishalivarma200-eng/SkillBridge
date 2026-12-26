import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:google_sign_in/google_sign_in.dart';

import 'api_error.dart';

/// Official Google Sign-In wrapper for Flutter using `google_sign_in` 7.2.0.
///
/// Platform behavior:
/// - On **Web**: initializes with `clientId` (`serverClientId` is disallowed by
///   `google_sign_in_web`) and streams verified OpenID `idToken`s via
///   [GoogleSignIn.instance.authenticationEvents] triggered by Google's
///   official `renderButton()` GIS widget.
/// - On **Android / Mobile**: initializes with `serverClientId` and invokes
///   `GoogleSignIn.instance.authenticate()` to mint an `idToken` whose `aud`
///   claim matches the Serverpod backend's Web OAuth `client_id`.
///
/// Security: NEVER holds a Google OAuth `client_secret` on the client. Accepts
/// only the public Web Client ID via `--dart-define=GOOGLE_SERVER_CLIENT_ID`
/// or fetched safely from `client.googleIdp.getPublicClientId()`.
class GoogleSignInService {
  GoogleSignInService._();

  static const String _compileTimeClientId = String.fromEnvironment(
    'GOOGLE_SERVER_CLIENT_ID',
  );

  static String? _serverProvidedClientId;
  static bool _initialized = false;
  static StreamSubscription<GoogleSignInAuthenticationEvent>? _eventSub;
  static final StreamController<String> _webIdTokenController =
      StreamController<String>.broadcast();
  static final StreamController<Object> _webErrorController =
      StreamController<Object>.broadcast();

  /// Stream of OpenID `idToken`s produced by Google Identity Services on Web.
  static Stream<String> get webIdTokenEvents => _webIdTokenController.stream;

  /// Stream of Google sign-in errors emitted asynchronously on Web.
  static Stream<Object> get webErrorEvents => _webErrorController.stream;

  static bool isValidPublicClientId(String? raw) {
    final id = raw?.trim() ?? '';
    return id.isNotEmpty &&
        !id.toUpperCase().contains('REPLACE_WITH_') &&
        id.endsWith('.apps.googleusercontent.com');
  }

  /// Resolves the best available public Web OAuth Client ID.
  static String? resolvePublicClientId([String? serverProvidedClientId]) {
    if (serverProvidedClientId != null &&
        isValidPublicClientId(serverProvidedClientId)) {
      _serverProvidedClientId = serverProvidedClientId.trim();
    }
    if (isValidPublicClientId(_compileTimeClientId)) {
      return _compileTimeClientId.trim();
    }
    if (isValidPublicClientId(_serverProvidedClientId)) {
      return _serverProvidedClientId!.trim();
    }
    return null;
  }

  /// Whether a valid public Web OAuth Client ID is available right now.
  static bool get isClientConfigured => resolvePublicClientId() != null;

  /// Initializes [GoogleSignIn.instance] once with platform-appropriate
  /// parameters (`clientId` on Web, `serverClientId` on mobile).
  static Future<bool> ensureInitialized({
    String? serverProvidedClientId,
  }) async {
    final clientId = resolvePublicClientId(serverProvidedClientId);
    if (clientId == null) return false;
    if (_initialized) return true;

    await GoogleSignIn.instance.initialize(
      clientId: kIsWeb ? clientId : null,
      serverClientId: kIsWeb ? null : clientId,
    );

    _eventSub ??= GoogleSignIn.instance.authenticationEvents.listen(
      (event) {
        if (event is GoogleSignInAuthenticationEventSignIn) {
          final idToken = event.user.authentication.idToken?.trim();
          if (idToken != null && idToken.isNotEmpty) {
            _webIdTokenController.add(idToken);
          } else {
            _webErrorController.add(
              const ApiError(
                kind: ApiErrorKind.server,
                code: 'google_missing_id_token',
                message:
                    'Google did not return a sign-in token. Please try again or use email and password.',
                retryable: true,
              ),
            );
          }
        }
      },
      onError: (Object error) {
        _webErrorController.add(error);
      },
    );

    _initialized = true;
    return true;
  }

  /// Launches Google's interactive native flow (Android / iOS) and returns the
  /// OpenID `idToken`, or `null` if the user cancelled.
  ///
  /// On Flutter Web, callers should render [buildWebGoogleSignInButton] and
  /// listen to [webIdTokenEvents] instead of calling this method.
  static Future<String?> requestIdToken({
    String? serverProvidedClientId,
  }) async {
    final ready = await ensureInitialized(
      serverProvidedClientId: serverProvidedClientId,
    );
    if (!ready) {
      throw const ApiError(
        kind: ApiErrorKind.validation,
        code: 'google_client_not_configured',
        message:
            'Google Sign-In is not configured in this app build yet. Please sign in with email and password.',
        retryable: false,
      );
    }

    if (!GoogleSignIn.instance.supportsAuthenticate()) {
      throw const ApiError(
        kind: ApiErrorKind.validation,
        code: 'google_use_web_button',
        message:
            'Use the Google Sign-In button shown below, or sign in with email and password.',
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
            'Google Sign-In could not be completed. Check SHA-1/SHA-256 and OAuth settings or use email and password.',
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
