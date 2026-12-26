import 'package:flutter/foundation.dart';
import 'package:serverpod_auth_core_flutter/serverpod_auth_core_flutter.dart';

import 'api_error.dart';
import 'google_sign_in_service.dart';

/// High-level authentication lifecycle state for SkillBridge.
enum AuthStatus {
  initializing,
  signedOut,
  guest,
  signedIn,
  error,
}

/// Immutable snapshot describing the current authentication state.
@immutable
class AuthSnapshot {
  final AuthStatus status;
  final String? authUserId;
  final ApiError? error;

  const AuthSnapshot({
    required this.status,
    this.authUserId,
    this.error,
  });

  const AuthSnapshot.initializing()
    : status = AuthStatus.initializing,
      authUserId = null,
      error = null;

  const AuthSnapshot.signedOut()
    : status = AuthStatus.signedOut,
      authUserId = null,
      error = null;

  const AuthSnapshot.guest()
    : status = AuthStatus.guest,
      authUserId = null,
      error = null;

  const AuthSnapshot.signedIn({required String this.authUserId})
    : status = AuthStatus.signedIn,
      error = null;

  const AuthSnapshot.error(
    ApiError this.error, {
    this.authUserId,
  }) : status = AuthStatus.error;

  bool get isInitializing => status == AuthStatus.initializing;
  bool get isSignedOut => status == AuthStatus.signedOut;
  bool get isGuest => status == AuthStatus.guest;
  bool get isSignedIn => status == AuthStatus.signedIn;
  bool get hasError => status == AuthStatus.error;
}

/// Lightweight authentication state controller built strictly on Flutter's
/// [ChangeNotifier] and Serverpod 4.2.0's [FlutterAuthSessionManager].
///
/// Does not store passwords or raw tokens in memory outside what
/// [FlutterAuthSessionManager] securely manages via
/// [SecureClientAuthSuccessStorage].
class SkillBridgeAuthState extends ChangeNotifier {
  final FlutterAuthSessionManager _sessionManager;
  AuthSnapshot _snapshot = const AuthSnapshot.initializing();
  bool _disposed = false;
  bool _preferRegister = false;
  String? _postExitRoute;

  SkillBridgeAuthState({
    required this._sessionManager,
  }) {
    _sessionManager.authInfoListenable.addListener(_onAuthInfoChanged);
  }

  AuthSnapshot get snapshot => _snapshot;
  AuthStatus get status => _snapshot.status;
  String? get authUserId => _snapshot.authUserId;
  ApiError? get error => _snapshot.error;
  bool get isAuthenticated => _sessionManager.isAuthenticated;
  bool get isGuest => _snapshot.isGuest;
  bool get preferRegister => _preferRegister;
  String? get postExitRoute => _postExitRoute;

  /// Enters read-only Guest Mode completely separate from Serverpod auth
  /// sessions. Never creates fake accounts or persists user data.
  void enterGuestMode() {
    if (_sessionManager.authInfo != null) {
      _syncFromSessionManager();
      return;
    }
    _preferRegister = false;
    _postExitRoute = null;
    _setSnapshot(const AuthSnapshot.guest());
  }

  /// Leaves Guest Mode and returns to Sign-In, Create Account, or Landing.
  void exitGuestMode({bool? startRegistration}) {
    if (_snapshot.isGuest) {
      _preferRegister = startRegistration == true;
      _postExitRoute = startRegistration == true
          ? '/create-account'
          : '/sign-in';
      _setSnapshot(const AuthSnapshot.signedOut());
    }
  }

  /// Restores any persisted session from secure storage and validates it with
  /// the Serverpod backend (triggering a JWT refresh if needed).
  ///
  /// If the server cannot be reached (offline or timeout), the locally
  /// restored session is preserved rather than forcefully cleared.
  Future<void> initialize({
    Duration timeout = const Duration(seconds: 3),
  }) async {
    _setSnapshot(const AuthSnapshot.initializing());
    try {
      final validated = await _sessionManager.initialize(timeout: timeout);
      if (validated) {
        _syncFromSessionManager();
        return;
      }

      // Network/server issue during startup validation; preserve restored
      // session identity if present and expose a safe error snapshot.
      _setSnapshot(
        AuthSnapshot.error(
          const ApiError(
            kind: ApiErrorKind.network,
            code: 'session_validation_deferred',
            message:
                'Unable to verify your session right now. Please check your connection.',
            retryable: true,
          ),
          authUserId: _sessionManager.authInfo?.authUserId.toString(),
        ),
      );
    } catch (e) {
      _setSnapshot(
        AuthSnapshot.error(
          ApiError.from(e),
          authUserId: _sessionManager.authInfo?.authUserId.toString(),
        ),
      );
    }
  }

  /// Signs out from the current device, closing active streams and clearing
  /// securely persisted tokens.
  Future<bool> signOutDevice() async {
    try {
      final ok = await _sessionManager.signOutDevice();
      await GoogleSignInService.signOutSilently();
      _syncFromSessionManager();
      return ok;
    } catch (e) {
      _setSnapshot(
        AuthSnapshot.error(
          ApiError.from(e),
          authUserId: _sessionManager.authInfo?.authUserId.toString(),
        ),
      );
      return false;
    }
  }

  /// Signs out from all connected devices and clears securely persisted tokens.
  Future<bool> signOutAllDevices() async {
    try {
      final ok = await _sessionManager.signOutAllDevices();
      await GoogleSignInService.signOutSilently();
      _syncFromSessionManager();
      return ok;
    } catch (e) {
      _setSnapshot(
        AuthSnapshot.error(
          ApiError.from(e),
          authUserId: _sessionManager.authInfo?.authUserId.toString(),
        ),
      );
      return false;
    }
  }

  /// Clears a transient authentication error and reflects the underlying
  /// session manager state.
  void clearError() {
    _syncFromSessionManager();
  }

  void _onAuthInfoChanged() {
    // Avoid overwriting an active startup/network error while initialize() is
    // still running; initialize() syncs explicitly upon completion.
    if (_snapshot.isInitializing) return;
    _syncFromSessionManager();
  }

  void _syncFromSessionManager() {
    final authInfo = _sessionManager.authInfo;
    if (authInfo == null) {
      _postExitRoute = null;
      _setSnapshot(const AuthSnapshot.signedOut());
    } else {
      _preferRegister = false;
      _postExitRoute = null;
      _setSnapshot(
        AuthSnapshot.signedIn(authUserId: authInfo.authUserId.toString()),
      );
    }
  }

  void _setSnapshot(AuthSnapshot next) {
    if (_disposed) return;
    _snapshot = next;
    notifyListeners();
  }

  @override
  void dispose() {
    if (_disposed) return;
    _disposed = true;
    _sessionManager.authInfoListenable.removeListener(_onAuthInfoChanged);
    super.dispose();
  }
}
