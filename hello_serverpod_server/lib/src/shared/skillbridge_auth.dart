import 'package:serverpod/serverpod.dart';
import 'package:serverpod_auth_idp_server/core.dart';

import '../generated/protocol.dart';

/// Shared authorization and validation helpers for SkillBridge endpoints.
///
/// Always derives identity from the verified Serverpod [Session] — never from
/// a client-supplied user ID.
class SkillBridgeAuth {
  const SkillBridgeAuth._();

  /// Returns the verified authenticated user's UUID string, or throws a typed
  /// [SkillBridgeException] if the request is unauthenticated or malformed.
  static String requireAuthUserId(Session session) {
    final authInfo = session.authenticated;
    if (authInfo == null) {
      throw SkillBridgeException(
        code: 'unauthenticated',
        message: 'Authentication is required to access this resource.',
        retryable: false,
      );
    }

    try {
      return authInfo.authUserId.toString();
    } catch (_) {
      throw SkillBridgeException(
        code: 'invalid_auth_identity',
        message: 'Authenticated user identity is invalid.',
        retryable: false,
      );
    }
  }

  /// Loads the [LearnerProfile] belonging to the authenticated user.
  static Future<LearnerProfile> requireOwnedProfile(Session session) async {
    final authUserId = requireAuthUserId(session);
    final profile = await LearnerProfile.db.findFirstRow(
      session,
      where: (t) => t.authUserId.equals(authUserId),
    );
    if (profile == null) {
      throw SkillBridgeException(
        code: 'profile_not_found',
        message: 'Please create a learner profile before continuing.',
        retryable: false,
      );
    }
    return profile;
  }

  /// Validates and trims a required non-empty string field.
  static String requireText(
    String value, {
    required String field,
    required int maxLength,
  }) {
    final cleaned = value.trim();
    if (cleaned.isEmpty) {
      throw SkillBridgeException(
        code: 'validation_error',
        message: 'The $field field cannot be empty.',
        field: field,
        retryable: false,
      );
    }
    if (cleaned.length > maxLength) {
      throw SkillBridgeException(
        code: 'validation_error',
        message: 'The $field field must be $maxLength characters or fewer.',
        field: field,
        retryable: false,
      );
    }
    return cleaned;
  }

  /// Normalizes a list of tags/interests by trimming, removing empties, and
  /// deduplicating case-insensitively while preserving original order.
  static List<String> sanitizeStringList(
    List<String> values, {
    required String field,
    int maxItems = 30,
    int maxItemLength = 80,
  }) {
    final seen = <String>{};
    final result = <String>[];
    for (final raw in values) {
      final cleaned = raw.trim();
      if (cleaned.isEmpty) continue;
      if (cleaned.length > maxItemLength) {
        throw SkillBridgeException(
          code: 'validation_error',
          message:
              'Each item in $field must be $maxItemLength characters or fewer.',
          field: field,
          retryable: false,
        );
      }
      final key = cleaned.toLowerCase();
      if (seen.add(key)) {
        result.add(cleaned);
      }
    }
    if (result.length > maxItems) {
      throw SkillBridgeException(
        code: 'validation_error',
        message: 'The $field field can contain at most $maxItems items.',
        field: field,
        retryable: false,
      );
    }
    return result;
  }
}
