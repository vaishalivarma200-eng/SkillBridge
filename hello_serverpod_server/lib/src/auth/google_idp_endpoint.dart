import 'package:serverpod/serverpod.dart';
import 'package:serverpod_auth_idp_server/core.dart';
import 'package:serverpod_auth_idp_server/providers/google.dart';

import '../generated/protocol.dart';
import 'google_auth_config.dart';

/// Exposes Serverpod Auth IDP 4.2.0 Google authentication endpoints alongside
/// [EmailIdpEndpoint], adding strict safety checks:
///
/// 1. Fails cleanly with `google_auth_not_configured` when server-side OAuth
///    credentials are not configured yet (never breaks email/password login).
/// 2. Verifies Google ID tokens cryptographically via Serverpod's official
///    [GoogleIdpUtils.fetchAccountDetails] (JWKS signature, issuer, expiry,
///    and `aud` pinned to the backend Web OAuth `client_id`).
/// 3. Prevents duplicate accounts and unsafe auto-linking: if a new Google
///    sign-in matches an existing [EmailAccount] email, the caller is asked
///    to sign in with email and password instead of silently merging or
///    creating a second `authUserId`.
class GoogleIdpEndpoint extends GoogleIdpBaseEndpoint {
  bool _isGoogleProviderRegistered() {
    try {
      AuthServices.instance.googleIdp;
      return true;
    } catch (_) {
      return false;
    }
  }

  /// Reports whether backend Google OAuth credentials are configured.
  /// Returns only a boolean — never exposes client IDs or secrets.
  Future<bool> isConfigured(Session session) async {
    return _isGoogleProviderRegistered();
  }

  /// Returns the public Google Web OAuth `clientId` configured on the server
  /// so Flutter Web and Android clients can initialize `google_sign_in`
  /// without duplicating build flags.
  ///
  /// Security: exposes ONLY the public OAuth client ID (`*.apps.googleusercontent.com`),
  /// NEVER the `clientSecret`.
  Future<String?> getPublicClientId(Session session) async {
    if (!_isGoogleProviderRegistered()) return null;
    try {
      final id = AuthServices.instance.googleIdp.config.clientSecret.clientId
          .trim();
      return id.isEmpty ? null : id;
    } catch (_) {
      return null;
    }
  }

  @override
  Future<AuthSuccess> login(
    Session session, {
    required String idToken,
    required String? accessToken,
  }) async {
    _requireConfigured();

    final trimmedIdToken = idToken.trim();
    if (trimmedIdToken.isEmpty) {
      throw SkillBridgeException(
        code: 'validation_error',
        message: 'Google sign-in token is missing. Please try again.',
        field: 'idToken',
        retryable: false,
      );
    }

    // Cryptographically verify the Google ID token before checking accounts.
    final details = await googleIdp.utils.fetchAccountDetails(
      session,
      idToken: trimmedIdToken,
      accessToken: accessToken,
    );
    await _guardAgainstDuplicateEmailAccount(session, details);

    return googleIdp.login(
      session,
      idToken: trimmedIdToken,
      accessToken: accessToken,
    );
  }

  @override
  Future<AuthSuccess> loginWithCode(
    Session session, {
    required String code,
    required String codeVerifier,
    required String redirectUri,
  }) async {
    _requireConfigured();

    final tokens = await googleIdp.utils.exchangeCodeForToken(
      session,
      code: code,
      codeVerifier: codeVerifier,
      redirectUri: redirectUri,
    );
    final details = await googleIdp.utils.fetchAccountDetails(
      session,
      idToken: tokens.idToken,
      accessToken: tokens.accessToken,
    );
    await _guardAgainstDuplicateEmailAccount(session, details);

    return googleIdp.login(
      session,
      idToken: tokens.idToken,
      accessToken: tokens.accessToken,
    );
  }

  @override
  Future<bool> hasAccount(Session session) async {
    if (!_isGoogleProviderRegistered()) return false;
    return super.hasAccount(session);
  }

  void _requireConfigured() {
    if (!_isGoogleProviderRegistered()) {
      throw SkillBridgeException(
        code: 'google_auth_not_configured',
        message:
            'Google Sign-In is not configured on this server yet. Please sign in with email and password.',
        retryable: false,
      );
    }
  }

  Future<void> _guardAgainstDuplicateEmailAccount(
    Session session,
    GoogleAccountDetails details,
  ) async {
    final existingGoogle = await GoogleAccount.db.findFirstRow(
      session,
      where: (t) => t.userIdentifier.equals(details.userIdentifier),
    );
    final normalizedEmail = details.email.trim().toLowerCase();
    final existingEmail = await EmailAccount.db.findFirstRow(
      session,
      where: (t) => t.email.equals(normalizedEmail),
    );

    if (GoogleAccountLinkPolicy.shouldRejectExistingEmail(
      hasExistingGoogleAccount: existingGoogle != null,
      hasExistingEmailAccount: existingEmail != null,
    )) {
      session.log(
        '[GoogleAuth] Blocked duplicate/unsafe auto-link for an existing email account.',
        level: LogLevel.info,
      );
      throw SkillBridgeException(
        code: 'account_exists_with_email',
        message:
            'An account with this email already exists. Please sign in with your email and password.',
        field: 'email',
        retryable: false,
      );
    }
  }
}
