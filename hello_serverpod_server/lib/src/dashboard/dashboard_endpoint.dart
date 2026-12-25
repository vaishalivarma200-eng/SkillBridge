import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import '../shared/skillbridge_auth.dart';
import 'dashboard_service.dart';

/// Authenticated endpoint powering SkillBridge's consolidated, evidence-aware
/// Dashboard Intelligence and explicit Gemini insight refresh.
class DashboardEndpoint extends Endpoint {
  static const DashboardService _service = DashboardService();

  @override
  bool get requireLogin => true;

  /// Returns consolidated real PostgreSQL context + latest persisted insight
  /// without calling Gemini AI. Uses a strictly user-isolated 60s cache unless
  /// [forceRefresh] is `true`.
  Future<DashboardSnapshot> getDashboardSnapshot(
    Session session, {
    bool? forceRefresh,
  }) {
    final authUserId = SkillBridgeAuth.requireAuthUserId(session);
    return _service.getSnapshot(
      session,
      authUserId: authUserId,
      forceRefresh: forceRefresh ?? false,
    );
  }

  /// Explicitly invokes server-side Gemini AI against latest real context,
  /// deduplicates by `contentHash`, and persists new insights in PostgreSQL.
  Future<DashboardInsight> refreshDashboardInsights(Session session) {
    final authUserId = SkillBridgeAuth.requireAuthUserId(session);
    return _service.refreshAiInsights(session, authUserId: authUserId);
  }

  /// Returns persisted dashboard insight history for the authenticated user.
  Future<List<DashboardInsight>> getInsightHistory(
    Session session, {
    int? limit,
  }) {
    final authUserId = SkillBridgeAuth.requireAuthUserId(session);
    return _service.getInsightHistory(
      session,
      authUserId: authUserId,
      limit: limit ?? 10,
    );
  }
}
