import 'package:hello_serverpod_client/hello_serverpod_client.dart';

import '../core/api_error.dart';

/// Thin repository wrapping authenticated `client.guidance` operations backed
/// by the deterministic rule-based provider on the server.
class GuidanceRepository {
  final Client _client;

  GuidanceRepository({required this._client});

  Future<List<GuidanceRecommendation>> getRecommendations({
    RecommendationStatus? status,
    RecommendationType? recommendationType,
    RecommendationPriority? priority,
  }) async {
    try {
      return await _client.guidance.getRecommendations(
        status: status,
        recommendationType: recommendationType,
        priority: priority,
      );
    } catch (e) {
      throw ApiError.from(e);
    }
  }

  Future<GuidanceRecommendation> getRecommendationById(int id) async {
    try {
      return await _client.guidance.getRecommendationById(id);
    } catch (e) {
      throw ApiError.from(e);
    }
  }

  Future<List<GuidanceRecommendation>> generateRecommendations() async {
    try {
      return await _client.guidance.generateRecommendations();
    } catch (e) {
      throw ApiError.from(e);
    }
  }

  Future<List<GuidanceRecommendation>> generateAiRecommendations() async {
    try {
      return await _client.guidance.generateAiRecommendations();
    } catch (e) {
      throw ApiError.from(e);
    }
  }

  Future<List<GuidanceRecommendation>> refreshRecommendations() async {
    try {
      return await _client.guidance.refreshRecommendations();
    } catch (e) {
      throw ApiError.from(e);
    }
  }

  Future<GuidanceRecommendation> updateStatus(
    int id,
    RecommendationStatus status,
  ) async {
    try {
      return await _client.guidance.updateRecommendationStatus(id, status);
    } catch (e) {
      throw ApiError.from(e);
    }
  }

  Future<GuidanceRecommendation> dismiss(int id) async {
    try {
      return await _client.guidance.dismissRecommendation(id);
    } catch (e) {
      throw ApiError.from(e);
    }
  }
}
