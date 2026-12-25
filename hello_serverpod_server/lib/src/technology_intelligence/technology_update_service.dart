import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import '../shared/skillbridge_auth.dart';
import 'technology_url_utils.dart';

/// Storage, validation, deduplication, and retrieval service for
/// [TechnologyUpdate] records.
///
/// Separated from [TechnologyUpdateEndpoint] and future
/// [TechnologySourceAdapter] collectors so ingestion, persistence, and future
/// AI analysis remain modular.
class TechnologyUpdateService {
  const TechnologyUpdateService();

  static const int _maxTitleLength = 200;
  static const int _maxSummaryLength = 1000;
  static const int _maxContentLength = 20000;
  static const int _maxSourceNameLength = 120;
  static const int _maxRelevanceLength = 1000;

  Future<TechnologyUpdate> create(
    Session session, {
    required String authUserId,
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
    bool allowTrustedVerification = false,
  }) async {
    final status = evidenceStatus ?? EvidenceStatus.sourceProvided;
    if (!allowTrustedVerification) {
      _rejectClientVerifiedStatus(status);
    }

    final cleanedTitle = SkillBridgeAuth.requireText(
      title,
      field: 'title',
      maxLength: _maxTitleLength,
    );
    final cleanedSummary = SkillBridgeAuth.requireText(
      summary,
      field: 'summary',
      maxLength: _maxSummaryLength,
    );
    final cleanedContent = SkillBridgeAuth.requireText(
      content,
      field: 'content',
      maxLength: _maxContentLength,
    );
    final cleanedSourceName = SkillBridgeAuth.requireText(
      sourceName,
      field: 'sourceName',
      maxLength: _maxSourceNameLength,
    );
    final normalizedUrl = TechnologyUrlUtils.validateAndNormalize(sourceUrl);
    final cleanedTags = SkillBridgeAuth.sanitizeStringList(
      tags ?? const [],
      field: 'tags',
    );
    final cleanedRelevance = _cleanOptional(
      relevanceDescription,
      field: 'relevanceDescription',
      maxLength: _maxRelevanceLength,
    );

    await _ensureNoDuplicate(
      session,
      authUserId: authUserId,
      normalizedSourceUrl: normalizedUrl.normalizedUrl,
    );

    final now = DateTime.now().toUtc();
    try {
      final created = await TechnologyUpdate.db.insertRow(
        session,
        TechnologyUpdate(
          authUserId: authUserId,
          title: cleanedTitle,
          summary: cleanedSummary,
          content: cleanedContent,
          sourceName: cleanedSourceName,
          sourceUrl: normalizedUrl.sourceUrl,
          normalizedSourceUrl: normalizedUrl.normalizedUrl,
          publishedAt: publishedAt?.toUtc(),
          discoveredAt: (discoveredAt ?? now).toUtc(),
          technologyDomain: technologyDomain,
          tags: cleanedTags,
          relevanceDescription: cleanedRelevance,
          evidenceStatus: status,
          createdAt: now,
          updatedAt: now,
        ),
      );
      session.log(
        'Created TechnologyUpdate #${created.id} (${created.technologyDomain.name})',
        level: LogLevel.info,
      );
      return created;
    } on DatabaseException catch (e, st) {
      if (_isUniqueViolation(e)) {
        throw _duplicateException(normalizedUrl.sourceUrl);
      }
      session.log(
        'Database error creating TechnologyUpdate',
        level: LogLevel.error,
        exception: e,
        stackTrace: st,
      );
      rethrow;
    }
  }

  Future<List<TechnologyUpdate>> list(
    Session session, {
    required String authUserId,
    TechnologyDomain? technologyDomain,
    EvidenceStatus? evidenceStatus,
    String? searchQuery,
    int? limit,
    int? offset,
  }) async {
    final safeLimit = limit == null
        ? null
        : (limit < 1 ? 1 : (limit > 200 ? 200 : limit));
    final safeOffset = offset == null ? null : (offset < 0 ? 0 : offset);
    final query = searchQuery?.trim().toLowerCase();
    final hasSearch = query != null && query.isNotEmpty;

    final rows = await TechnologyUpdate.db.find(
      session,
      where: (t) {
        Expression<dynamic> filter = t.authUserId.equals(authUserId);
        if (technologyDomain != null) {
          filter = filter & t.technologyDomain.equals(technologyDomain);
        }
        if (evidenceStatus != null) {
          filter = filter & t.evidenceStatus.equals(evidenceStatus);
        }
        return filter;
      },
      orderBy: (t) => t.discoveredAt.desc(),
      limit: hasSearch ? null : safeLimit,
      offset: hasSearch ? null : safeOffset,
    );

    if (!hasSearch) {
      return rows;
    }

    final filtered = rows.where((item) {
      if (item.title.toLowerCase().contains(query)) return true;
      if (item.summary.toLowerCase().contains(query)) return true;
      return item.tags.any((tag) => tag.toLowerCase().contains(query));
    });
    final skipped = safeOffset != null ? filtered.skip(safeOffset) : filtered;
    return (safeLimit != null ? skipped.take(safeLimit) : skipped).toList();
  }

  Future<TechnologyUpdate> getById(
    Session session, {
    required String authUserId,
    required int id,
  }) {
    return _requireOwned(session, authUserId: authUserId, id: id);
  }

  Future<TechnologyUpdate> update(
    Session session, {
    required String authUserId,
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
    bool allowTrustedVerification = false,
  }) async {
    final existing = await _requireOwned(
      session,
      authUserId: authUserId,
      id: id,
    );

    if (evidenceStatus != null && !allowTrustedVerification) {
      _rejectClientVerifiedStatus(evidenceStatus);
    }

    if (title != null) {
      existing.title = SkillBridgeAuth.requireText(
        title,
        field: 'title',
        maxLength: _maxTitleLength,
      );
    }
    if (summary != null) {
      existing.summary = SkillBridgeAuth.requireText(
        summary,
        field: 'summary',
        maxLength: _maxSummaryLength,
      );
    }

    var provenanceChanged = false;
    if (content != null) {
      final cleanedContent = SkillBridgeAuth.requireText(
        content,
        field: 'content',
        maxLength: _maxContentLength,
      );
      if (cleanedContent != existing.content) {
        provenanceChanged = true;
      }
      existing.content = cleanedContent;
    }
    if (sourceName != null) {
      final cleanedSourceName = SkillBridgeAuth.requireText(
        sourceName,
        field: 'sourceName',
        maxLength: _maxSourceNameLength,
      );
      if (cleanedSourceName != existing.sourceName) {
        provenanceChanged = true;
      }
      existing.sourceName = cleanedSourceName;
    }
    if (sourceUrl != null) {
      final normalizedUrl = TechnologyUrlUtils.validateAndNormalize(sourceUrl);
      if (normalizedUrl.normalizedUrl != existing.normalizedSourceUrl) {
        await _ensureNoDuplicate(
          session,
          authUserId: authUserId,
          normalizedSourceUrl: normalizedUrl.normalizedUrl,
          excludeId: existing.id,
        );
        existing.normalizedSourceUrl = normalizedUrl.normalizedUrl;
        provenanceChanged = true;
      }
      existing.sourceUrl = normalizedUrl.sourceUrl;
    }
    if (clearPublishedAt == true) {
      existing.publishedAt = null;
    } else if (publishedAt != null) {
      existing.publishedAt = publishedAt.toUtc();
    }
    if (technologyDomain != null) {
      existing.technologyDomain = technologyDomain;
    }
    if (tags != null) {
      existing.tags = SkillBridgeAuth.sanitizeStringList(tags, field: 'tags');
    }
    if (clearRelevanceDescription == true) {
      existing.relevanceDescription = null;
    } else if (relevanceDescription != null) {
      existing.relevanceDescription = _cleanOptional(
        relevanceDescription,
        field: 'relevanceDescription',
        maxLength: _maxRelevanceLength,
      );
    }

    if (evidenceStatus != null) {
      existing.evidenceStatus = evidenceStatus;
    } else if (provenanceChanged &&
        existing.evidenceStatus == EvidenceStatus.verified) {
      // Modifying source attribution or content invalidates prior server
      // verification until re-verified by a trusted server-side process.
      existing.evidenceStatus = EvidenceStatus.sourceProvided;
    }

    existing.updatedAt = DateTime.now().toUtc();

    try {
      final updated = await TechnologyUpdate.db.updateRow(session, existing);
      session.log(
        'Updated TechnologyUpdate #${updated.id}',
        level: LogLevel.info,
      );
      return updated;
    } on DatabaseException catch (e, st) {
      if (_isUniqueViolation(e)) {
        throw _duplicateException(existing.sourceUrl);
      }
      session.log(
        'Database error updating TechnologyUpdate #${existing.id}',
        level: LogLevel.error,
        exception: e,
        stackTrace: st,
      );
      rethrow;
    }
  }

  Future<TechnologyUpdate> delete(
    Session session, {
    required String authUserId,
    required int id,
  }) async {
    final existing = await _requireOwned(
      session,
      authUserId: authUserId,
      id: id,
    );
    final deleted = await TechnologyUpdate.db.deleteRow(session, existing);
    session.log(
      'Deleted TechnologyUpdate #${deleted.id}',
      level: LogLevel.info,
    );
    return deleted;
  }

  Future<TechnologyUpdate> _requireOwned(
    Session session, {
    required String authUserId,
    required int id,
  }) async {
    if (id <= 0) {
      throw SkillBridgeException(
        code: 'invalid_update_id',
        message: 'Technology update ID must be a positive integer.',
        field: 'id',
        retryable: false,
      );
    }

    final item = await TechnologyUpdate.db.findFirstRow(
      session,
      where: (t) => t.id.equals(id) & t.authUserId.equals(authUserId),
    );
    if (item == null) {
      throw SkillBridgeException(
        code: 'technology_update_not_found',
        message: 'No technology update found for ID $id.',
        field: 'id',
        retryable: false,
      );
    }
    return item;
  }

  Future<void> _ensureNoDuplicate(
    Session session, {
    required String authUserId,
    required String normalizedSourceUrl,
    int? excludeId,
  }) async {
    final duplicate = await TechnologyUpdate.db.findFirstRow(
      session,
      where: (t) {
        Expression<dynamic> filter =
            t.authUserId.equals(authUserId) &
            t.normalizedSourceUrl.equals(normalizedSourceUrl);
        if (excludeId != null) {
          filter = filter & t.id.notEquals(excludeId);
        }
        return filter;
      },
    );
    if (duplicate != null) {
      throw _duplicateException(normalizedSourceUrl);
    }
  }

  SkillBridgeException _duplicateException(String sourceUrl) {
    return SkillBridgeException(
      code: 'duplicate_source_url',
      message: 'A technology update for this source URL already exists.',
      field: 'sourceUrl',
      retryable: false,
    );
  }

  void _rejectClientVerifiedStatus(EvidenceStatus status) {
    if (status == EvidenceStatus.verified) {
      throw SkillBridgeException(
        code: 'forbidden_evidence_status',
        message:
            'EvidenceStatus.verified can only be assigned by a trusted server-side verification process.',
        field: 'evidenceStatus',
        retryable: false,
      );
    }
  }

  String? _cleanOptional(
    String? value, {
    required String field,
    required int maxLength,
  }) {
    if (value == null) return null;
    final cleaned = value.trim();
    if (cleaned.isEmpty) return null;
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

  bool _isUniqueViolation(DatabaseException exception) {
    final lower = exception.toString().toLowerCase();
    return lower.contains('unique') || lower.contains('23505');
  }
}
