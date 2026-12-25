import 'package:hello_serverpod_client/hello_serverpod_client.dart';

import '../core/api_error.dart';

/// Thin repository wrapping authenticated `client.technologyUpdate` operations.
///
/// Mirrors server-side rules: clients may never assign
/// [EvidenceStatus.verified] directly.
class TechnologyRepository {
  final Client _client;

  TechnologyRepository({required this._client});

  Future<List<TechnologyUpdate>> getUpdates({
    TechnologyDomain? domain,
    EvidenceStatus? evidenceStatus,
    String? searchQuery,
  }) async {
    try {
      return await _client.technologyUpdate.getTechnologyUpdates(
        technologyDomain: domain,
        evidenceStatus: evidenceStatus,
        searchQuery: _emptyToNull(searchQuery),
      );
    } catch (e) {
      throw ApiError.from(e);
    }
  }

  Future<TechnologyUpdate> getUpdateById(int id) async {
    try {
      return await _client.technologyUpdate.getTechnologyUpdateById(id);
    } catch (e) {
      throw ApiError.from(e);
    }
  }

  Future<TechnologyUpdate> createUpdate({
    required String title,
    required String summary,
    required String content,
    required String sourceName,
    required String sourceUrl,
    DateTime? publishedAt,
    required TechnologyDomain technologyDomain,
    List<String>? tags,
    String? relevanceDescription,
    EvidenceStatus? evidenceStatus,
  }) async {
    _rejectClientVerified(evidenceStatus);
    try {
      return await _client.technologyUpdate.createTechnologyUpdate(
        title: title.trim(),
        summary: summary.trim(),
        content: content.trim(),
        sourceName: sourceName.trim(),
        sourceUrl: sourceUrl.trim(),
        publishedAt: publishedAt,
        technologyDomain: technologyDomain,
        tags: tags,
        relevanceDescription: _emptyToNull(relevanceDescription),
        evidenceStatus: evidenceStatus,
      );
    } catch (e) {
      throw ApiError.from(e);
    }
  }

  Future<TechnologyUpdate> updateUpdate({
    required int id,
    String? title,
    String? summary,
    String? content,
    String? sourceName,
    String? sourceUrl,
    DateTime? publishedAt,
    bool? clearPublishedAt,
    TechnologyDomain? technologyDomain,
    List<String>? tags,
    String? relevanceDescription,
    bool? clearRelevanceDescription,
    EvidenceStatus? evidenceStatus,
  }) async {
    _rejectClientVerified(evidenceStatus);
    try {
      return await _client.technologyUpdate.updateTechnologyUpdate(
        id: id,
        title: title?.trim(),
        summary: summary?.trim(),
        content: content?.trim(),
        sourceName: sourceName?.trim(),
        sourceUrl: sourceUrl?.trim(),
        publishedAt: publishedAt,
        clearPublishedAt: clearPublishedAt,
        technologyDomain: technologyDomain,
        tags: tags,
        relevanceDescription: _emptyToNull(relevanceDescription),
        clearRelevanceDescription: clearRelevanceDescription,
        evidenceStatus: evidenceStatus,
      );
    } catch (e) {
      throw ApiError.from(e);
    }
  }

  Future<TechnologyUpdate> deleteUpdate(int id) async {
    try {
      return await _client.technologyUpdate.deleteTechnologyUpdate(id);
    } catch (e) {
      throw ApiError.from(e);
    }
  }

  Future<FeedSyncSummary> syncPublicFeeds() async {
    try {
      return await _client.technologyUpdate.syncPublicFeeds();
    } catch (e) {
      throw ApiError.from(e);
    }
  }

  Future<FeedSyncSummary> getFeedSyncStatus() async {
    try {
      return await _client.technologyUpdate.getFeedSyncStatus();
    } catch (e) {
      throw ApiError.from(e);
    }
  }

  Future<TechnologyUpdate> summarizeWithAi(int id) async {
    try {
      return await _client.technologyUpdate.summarizeTechnologyUpdateWithAi(id);
    } catch (e) {
      throw ApiError.from(e);
    }
  }

  void _rejectClientVerified(EvidenceStatus? status) {
    if (status == EvidenceStatus.verified) {
      throw const ApiError(
        kind: ApiErrorKind.unauthorized,
        code: 'forbidden_verification_status',
        message: 'Verified status is reserved for trusted server verification.',
      );
    }
  }

  String? _emptyToNull(String? value) {
    final trimmed = value?.trim();
    if (trimmed == null || trimmed.isEmpty) return null;
    return trimmed;
  }
}
