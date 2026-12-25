import 'dart:io';

import 'package:serverpod/serverpod.dart';
import 'package:serverpod_auth_idp_server/providers/google.dart';

/// Pure, unit-testable rules for safe Google OAuth account resolution.
class GoogleAccountLinkPolicy {
  const GoogleAccountLinkPolicy._();

  /// Rejects creating a second SkillBridge account or silently auto-linking
  /// when a Google sign-in email matches an existing password-backed account.
  ///
  /// Returns `true` only when no existing Google account link exists for the
  /// verified Google `sub` AND an [EmailAccount] already owns that email.
  static bool shouldRejectExistingEmail({
    required bool hasExistingGoogleAccount,
    required bool hasExistingEmailAccount,
  }) {
    return !hasExistingGoogleAccount && hasExistingEmailAccount;
  }
}

/// Safe loader for Serverpod 4.2.0 [GoogleIdpConfig].
///
/// Reads Google Web OAuth client JSON strictly on the backend from:
/// 1. `GOOGLE_CLIENT_SECRET_JSON` environment variable, or
/// 2. `googleClientSecret` in `config/passwords.yaml`.
///
/// Returns `null` when missing or still set to a placeholder so existing
/// email/password authentication and local development continue uninterrupted.
/// Never logs or exposes client secrets.
class SkillBridgeGoogleAuthConfig {
  const SkillBridgeGoogleAuthConfig._();

  static const String envKey = 'GOOGLE_CLIENT_SECRET_JSON';
  static const String passwordKey = 'googleClientSecret';

  static GoogleIdpConfig? tryLoadFromPod(Serverpod pod) {
    final envJson = Platform.environment[envKey];
    final passwordJson = pod.getPassword(passwordKey);
    return tryParseConfig(envJson) ?? tryParseConfig(passwordJson);
  }

  /// Parses a Google Cloud Console Web OAuth JSON string into a
  /// [GoogleIdpConfig], or returns `null` if blank, placeholder, or invalid.
  static GoogleIdpConfig? tryParseConfig(String? rawJson) {
    final secret = tryParseClientSecret(rawJson);
    if (secret == null) return null;
    return GoogleIdpConfig(clientSecret: secret);
  }

  /// Exposed for unit testing credential validation without booting Serverpod.
  static GoogleClientSecret? tryParseClientSecret(String? rawJson) {
    if (rawJson == null) return null;
    final trimmed = rawJson.trim();
    if (trimmed.isEmpty ||
        trimmed.toUpperCase().startsWith('REPLACE_WITH_') ||
        trimmed.contains('REPLACE_WITH_')) {
      return null;
    }
    try {
      final parsed = GoogleClientSecret.fromJsonString(trimmed);
      if (parsed.clientId.trim().isEmpty ||
          parsed.clientSecret.trim().isEmpty) {
        return null;
      }
      return parsed;
    } on FormatException {
      return null;
    }
  }
}
