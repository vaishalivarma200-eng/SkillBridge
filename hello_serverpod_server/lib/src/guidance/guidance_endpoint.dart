import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import '../shared/skillbridge_auth.dart';
import 'guidance_service.dart';

/// Authenticated endpoint exposing personalised, explainable SkillBridge
/// recommendations backed by deterministic rules in [GuidanceService].
///
/// Clients can never specify another user's ID and never mutate profiles or
/// learning goals implicitly through this endpoint.
class GuidanceEndpoint extends Endpoint {
  static const GuidanceService _service = GuidanceService();

  @override
  bool get requireLogin => true;

  /// Returns recommendation history for the authenticated user, with optional
  /// filters for [status], [recommendationType], and [priority].
  Future<List<GuidanceRecommendation>> getRecommendations(
    Session session, {
    RecommendationStatus? status,
    RecommendationType? recommendationType,
    RecommendationPriority? priority,
  }) {
    final authUserId = SkillBridgeAuth.requireAuthUserId(session);
    return _service.listForUser(
      session,
      authUserId: authUserId,
      status: status,
      recommendationType: recommendationType,
      priority: priority,
    );
  }

  /// Fetches a single recommendation owned by the authenticated user.
  Future<GuidanceRecommendation> getRecommendationById(
    Session session,
    int id,
  ) {
    final authUserId = SkillBridgeAuth.requireAuthUserId(session);
    return _service.getById(session, authUserId: authUserId, id: id);
  }

  /// Runs the deterministic guidance provider against the caller's actual
  /// records and stores only newly generated non-duplicate recommendations.
  Future<List<GuidanceRecommendation>> generateRecommendations(
    Session session,
  ) {
    final authUserId = SkillBridgeAuth.requireAuthUserId(session);
    return _service.generateForUser(session, authUserId: authUserId);
  }

  /// Generates recommendations using the server-configured Google Gemini AI
  /// model against the caller's actual profile, skills, goals, updates, and
  /// projects. Never silently falls back to rule-based output.
  Future<List<GuidanceRecommendation>> generateAiRecommendations(
    Session session,
  ) {
    final authUserId = SkillBridgeAuth.requireAuthUserId(session);
    return _service.generateAiForUser(session, authUserId: authUserId);
  }

  /// Re-evaluates guidance while preserving full history (never recreating
  /// dismissed or completed rules for unchanged data) and returns all rows.
  Future<List<GuidanceRecommendation>> refreshRecommendations(
    Session session,
  ) {
    final authUserId = SkillBridgeAuth.requireAuthUserId(session);
    return _service.refreshForUser(session, authUserId: authUserId);
  }

  /// Transitions a recommendation's status following valid lifecycle rules:
  /// `suggested` -> `accepted` | `dismissed`,
  /// `accepted` -> `completed` | `dismissed`.
  Future<GuidanceRecommendation> updateRecommendationStatus(
    Session session,
    int id,
    RecommendationStatus status,
  ) {
    final authUserId = SkillBridgeAuth.requireAuthUserId(session);
    return _service.updateStatus(
      session,
      authUserId: authUserId,
      id: id,
      nextStatus: status,
    );
  }

  /// Convenience method to dismiss a recommendation via validated transitions.
  Future<GuidanceRecommendation> dismissRecommendation(
    Session session,
    int id,
  ) {
    final authUserId = SkillBridgeAuth.requireAuthUserId(session);
    return _service.updateStatus(
      session,
      authUserId: authUserId,
      id: id,
      nextStatus: RecommendationStatus.dismissed,
    );
  }
}
