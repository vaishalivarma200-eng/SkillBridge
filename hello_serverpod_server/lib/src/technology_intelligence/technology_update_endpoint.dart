import 'package:serverpod/serverpod.dart';

import '../dashboard/dashboard_service.dart';
import '../generated/protocol.dart';
import '../shared/skillbridge_auth.dart';
import 'feed_sync_service.dart';
import 'technology_update_service.dart';

/// Authenticated endpoint for storing, organizing, filtering, and searching
/// [TechnologyUpdate] records.
///
/// Delegates validation, URL normalization, duplicate checking, and storage to
/// [TechnologyUpdateService] so future source adapters and AI analysis modules
/// remain cleanly separated.
class TechnologyUpdateEndpoint extends Endpoint {
  static const TechnologyUpdateService _service = TechnologyUpdateService();
  static const FeedSyncService _feedSync = FeedSyncService();

  @override
  bool get requireLogin => true;

  /// Creates and stores a [TechnologyUpdate] scoped to the current user.
  ///
  /// Client requests cannot assign [EvidenceStatus.verified].
  Future<TechnologyUpdate> createTechnologyUpdate(
    Session session, {
    required String title,
    required String summary,
    required String content,
    required String sourceName,
    required String sourceUrl,
    DateTime? publishedAt,
    DateTime? discoveredAt,
    required TechnologyDomain technologyDomain,
    List<String>? tags,
    String? relevanceDescription,
    EvidenceStatus? evidenceStatus,
  }) async {
    final authUserId = SkillBridgeAuth.requireAuthUserId(session);
    final created = await _service.create(
      session,
      authUserId: authUserId,
      title: title,
      summary: summary,
      content: content,
      sourceName: sourceName,
      sourceUrl: sourceUrl,
      publishedAt: publishedAt,
      discoveredAt: discoveredAt,
      technologyDomain: technologyDomain,
      tags: tags,
      relevanceDescription: relevanceDescription,
      evidenceStatus: evidenceStatus,
      allowTrustedVerification: false,
    );
    DashboardService.invalidateUser(authUserId);
    return created;
  }

  /// Retrieves technology updates owned by the current user, with optional
  /// filters for [technologyDomain], [evidenceStatus], [searchQuery], and
  /// pagination ([limit], [offset]).
  Future<List<TechnologyUpdate>> getTechnologyUpdates(
    Session session, {
    TechnologyDomain? technologyDomain,
    EvidenceStatus? evidenceStatus,
    String? searchQuery,
    int? limit,
    int? offset,
  }) {
    final authUserId = SkillBridgeAuth.requireAuthUserId(session);
    return _service.list(
      session,
      authUserId: authUserId,
      technologyDomain: technologyDomain,
      evidenceStatus: evidenceStatus,
      searchQuery: searchQuery,
      limit: limit,
      offset: offset,
    );
  }

  /// Fetches a single [TechnologyUpdate] owned by the current user.
  Future<TechnologyUpdate> getTechnologyUpdateById(Session session, int id) {
    final authUserId = SkillBridgeAuth.requireAuthUserId(session);
    return _service.getById(session, authUserId: authUserId, id: id);
  }

  /// Updates an existing [TechnologyUpdate] while preserving omitted fields.
  ///
  /// Recalculates `normalizedSourceUrl` and checks for duplicates before saving
  /// whenever [sourceUrl] changes. Client requests cannot assign
  /// [EvidenceStatus.verified].
  Future<TechnologyUpdate> updateTechnologyUpdate(
    Session session, {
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
  }) {
    final authUserId = SkillBridgeAuth.requireAuthUserId(session);
    return _service.update(
      session,
      authUserId: authUserId,
      id: id,
      title: title,
      summary: summary,
      content: content,
      sourceName: sourceName,
      sourceUrl: sourceUrl,
      publishedAt: publishedAt,
      clearPublishedAt: clearPublishedAt,
      technologyDomain: technologyDomain,
      tags: tags,
      relevanceDescription: relevanceDescription,
      clearRelevanceDescription: clearRelevanceDescription,
      evidenceStatus: evidenceStatus,
      allowTrustedVerification: false,
    );
  }

  /// Deletes a [TechnologyUpdate] owned by the current user.
  Future<TechnologyUpdate> deleteTechnologyUpdate(
    Session session,
    int id,
  ) async {
    final authUserId = SkillBridgeAuth.requireAuthUserId(session);
    final deleted = await _service.delete(
      session,
      authUserId: authUserId,
      id: id,
    );
    DashboardService.invalidateUser(authUserId);
    return deleted;
  }

  /// Fetches real updates from the verified public RSS/Atom feed catalog and
  /// stores non-duplicate items for the authenticated user as `sourceProvided`.
  Future<FeedSyncSummary> syncPublicFeeds(Session session) {
    final authUserId = SkillBridgeAuth.requireAuthUserId(session);
    return _feedSync.syncForUser(session, authUserId: authUserId);
  }

  /// Returns latest persisted sync status without triggering external fetches.
  Future<FeedSyncSummary> getFeedSyncStatus(Session session) {
    final authUserId = SkillBridgeAuth.requireAuthUserId(session);
    return _feedSync.getStatus(session, authUserId: authUserId);
  }

  /// Generates a Gemini AI summary strictly from a single stored update owned
  /// by the authenticated user. Preserves source URL, date, and evidence status.
  Future<TechnologyUpdate> summarizeTechnologyUpdateWithAi(
    Session session,
    int id,
  ) {
    final authUserId = SkillBridgeAuth.requireAuthUserId(session);
    return _feedSync.summarizeWithGemini(
      session,
      authUserId: authUserId,
      updateId: id,
    );
  }
}
