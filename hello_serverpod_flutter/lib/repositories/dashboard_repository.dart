import 'package:hello_serverpod_client/hello_serverpod_client.dart';

import '../core/api_error.dart';

/// Thin repository wrapping consolidated authenticated `client.dashboard` calls.
class DashboardRepository {
  final Client _client;

  DashboardRepository({required this._client});

  Future<DashboardSnapshot> getSnapshot() async {
    try {
      return await _client.dashboard.getDashboardSnapshot();
    } catch (e) {
      throw ApiError.from(e);
    }
  }

  Future<DashboardInsight> refreshAiInsights() async {
    try {
      return await _client.dashboard.refreshDashboardInsights();
    } catch (e) {
      throw ApiError.from(e);
    }
  }

  Future<List<DashboardInsight>> getInsightHistory({int limit = 10}) async {
    try {
      return await _client.dashboard.getInsightHistory(limit: limit);
    } catch (e) {
      throw ApiError.from(e);
    }
  }
}
