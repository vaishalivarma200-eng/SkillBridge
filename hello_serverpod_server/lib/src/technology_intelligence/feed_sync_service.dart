import 'dart:convert';

import 'package:serverpod/serverpod.dart';

import '../ai/ai_request_guard.dart';
import '../ai/gemini_config.dart';
import '../ai/gemini_http_client.dart';
import '../dashboard/dashboard_service.dart';
import '../generated/protocol.dart';
import '../notifications/sync_notification_bridge.dart';
import '../shared/source_health_store.dart';
import 'article_extractor.dart';
import 'public_feed_catalog.dart';
import 'technology_source_adapter.dart';
import 'technology_update_service.dart';
import 'technology_url_utils.dart';

/// Orchestrates real RSS/Atom feed ingestion into PostgreSQL, deduplication,
/// per-source failure isolation, overlap protection, persisted source health
/// diagnostics, dashboard cache invalidation, realtime sync notifications, and
/// optional Gemini summarization of stored feed items.
class FeedSyncService {
  static const TechnologyUpdateService _updateService =
      TechnologyUpdateService();
  static const SourceHealthStore _healthStore = SourceHealthStore();
  static const SyncNotificationBridge _notifyBridge = SyncNotificationBridge();
  static const ArticleContentExtractor _articleExtractor =
      ArticleContentExtractor();
  static const String jobName = 'syncTechFeeds';
  static const String feedKind = 'technology';
  static const Duration _manualCooldown = Duration(seconds: 30);

  static final Set<String> _activeUserSyncs = <String>{};
  static final Map<String, DateTime> _lastUserSyncAt = <String, DateTime>{};
  static final Map<String, List<FeedSyncSourceResult>> _lastSourceResults =
      <String, List<FeedSyncSourceResult>>{};
  static final AiRequestGuard _summaryGuard = AiRequestGuard();

  const FeedSyncService();

  /// Returns latest persisted sync timestamp and per-source health diagnostics
  /// directly from PostgreSQL (survives server restarts) without external calls.
  Future<FeedSyncSummary> getStatus(
    Session session, {
    required String authUserId,
  }) async {
    final latestRun = await BackgroundJobRun.db.findFirstRow(
      session,
      where: (t) => t.jobName.equals(jobName),
      orderBy: (t) => t.startedAt.desc(),
    );
    final persisted = await _healthStore.listByKind(session, feedKind);
    final results = persisted.isNotEmpty
        ? persisted
              .map(
                (h) => FeedSyncSourceResult(
                  sourceId: h.sourceId,
                  sourceName: h.sourceName,
                  domain: _parseDomain(h.domainName),
                  succeeded: h.lastSucceeded,
                  fetchedCount: h.lastFetchedCount,
                  insertedCount: h.lastInsertedCount,
                  skippedDuplicates: h.lastSkippedCount,
                  errorSummary: h.lastErrorSummary,
                  syncedAt: h.lastAttemptAt,
                ),
              )
              .toList()
        : (_lastSourceResults[authUserId] ?? const <FeedSyncSourceResult>[]);

    final succeeded = results.where((r) => r.succeeded).length;
    final failed = results.where((r) => !r.succeeded).length;

    return FeedSyncSummary(
      lastSyncedAt: latestRun?.finishedAt ?? latestRun?.startedAt,
      inProgress: _activeUserSyncs.contains(authUserId),
      totalFetched: latestRun?.itemsProcessed ?? 0,
      totalInserted: latestRun?.itemsCreated ?? 0,
      totalSkippedDuplicates: latestRun?.itemsSkipped ?? 0,
      sourcesSucceeded: succeeded,
      sourcesFailed: failed,
      sourceResults: results,
    );
  }

  /// Synchronizes verified public RSS/Atom feeds into [TechnologyUpdate] rows
  /// owned by [authUserId].
  ///
  /// Each source fails independently; valid updates are persisted with
  /// [EvidenceStatus.sourceProvided] (never `verified`), actual publication
  /// dates (nullable when absent), and canonical URL deduplication.
  Future<FeedSyncSummary> syncForUser(
    Session session, {
    required String authUserId,
    List<RssAtomFeedAdapter>? adapters,
    bool ignoreCooldown = false,
  }) async {
    if (_activeUserSyncs.contains(authUserId)) {
      throw SkillBridgeException(
        code: 'feed_sync_in_progress',
        message: 'A technology feed sync is already running.',
        retryable: true,
      );
    }

    final now = DateTime.now().toUtc();
    final last = _lastUserSyncAt[authUserId];
    if (!ignoreCooldown &&
        last != null &&
        now.difference(last) < _manualCooldown) {
      final wait = _manualCooldown.inSeconds - now.difference(last).inSeconds;
      throw SkillBridgeException(
        code: 'feed_sync_cooldown',
        message:
            'Please wait ${wait < 1 ? 1 : wait}s before syncing public feeds again.',
        retryable: true,
      );
    }

    _activeUserSyncs.add(authUserId);
    final runKey = '$authUserId|${now.toIso8601String()}';
    BackgroundJobRun? jobRun;
    try {
      jobRun = await BackgroundJobRun.db.insertRow(
        session,
        BackgroundJobRun(
          jobName: jobName,
          runKey: runKey,
          status: BackgroundJobStatus.running,
          itemsProcessed: 0,
          itemsCreated: 0,
          itemsSkipped: 0,
          startedAt: now,
        ),
      );

      final existingRows = await TechnologyUpdate.db.find(
        session,
        where: (t) => t.authUserId.equals(authUserId),
      );
      final knownNormalizedUrls = existingRows
          .map((e) => e.normalizedSourceUrl)
          .toSet();

      final sources = adapters ?? PublicFeedCatalog.createAdapters();
      final sourceResults = <FeedSyncSourceResult>[];
      final insertedItems = <TechnologyUpdate>[];
      var totalFetched = 0;
      var totalInserted = 0;
      var totalSkipped = 0;
      var succeededCount = 0;
      var failedCount = 0;

      for (final adapter in sources) {
        final sourceNow = DateTime.now().toUtc();
        final sourceSw = Stopwatch()..start();
        var fetchedCount = 0;
        var insertedCount = 0;
        var skippedCount = 0;
        try {
          final items = await adapter.fetchUpdates();
          fetchedCount = items.length;
          totalFetched += fetchedCount;

          for (final raw in items) {
            final saved = await _insertIfNew(
              session,
              authUserId: authUserId,
              raw: raw,
              knownUrls: knownNormalizedUrls,
            );
            if (saved != null) {
              insertedItems.add(saved);
              insertedCount++;
              totalInserted++;
            } else {
              skippedCount++;
              totalSkipped++;
            }
          }

          sourceSw.stop();
          succeededCount++;
          sourceResults.add(
            FeedSyncSourceResult(
              sourceId: adapter.sourceId,
              sourceName: adapter.sourceName,
              domain: adapter.technologyDomain,
              succeeded: true,
              fetchedCount: fetchedCount,
              insertedCount: insertedCount,
              skippedDuplicates: skippedCount,
              syncedAt: sourceNow,
            ),
          );
          await _healthStore.recordOutcome(
            session,
            feedKind: feedKind,
            sourceId: adapter.sourceId,
            sourceName: adapter.sourceName,
            domainName: adapter.technologyDomain.name,
            succeeded: true,
            fetchedCount: fetchedCount,
            insertedCount: insertedCount,
            skippedCount: skippedCount,
            durationMs: sourceSw.elapsedMilliseconds,
            attemptedAt: sourceNow,
          );
        } catch (e) {
          sourceSw.stop();
          failedCount++;
          final errSummary = _safeErrorSummary(e);
          sourceResults.add(
            FeedSyncSourceResult(
              sourceId: adapter.sourceId,
              sourceName: adapter.sourceName,
              domain: adapter.technologyDomain,
              succeeded: false,
              fetchedCount: fetchedCount,
              insertedCount: insertedCount,
              skippedDuplicates: skippedCount,
              errorSummary: errSummary,
              syncedAt: sourceNow,
            ),
          );
          await _healthStore.recordOutcome(
            session,
            feedKind: feedKind,
            sourceId: adapter.sourceId,
            sourceName: adapter.sourceName,
            domainName: adapter.technologyDomain.name,
            succeeded: false,
            fetchedCount: fetchedCount,
            insertedCount: insertedCount,
            skippedCount: skippedCount,
            durationMs: sourceSw.elapsedMilliseconds,
            errorSummary: errSummary,
            attemptedAt: sourceNow,
          );
          session.log(
            'Feed sync failed for ${adapter.sourceId}: $errSummary',
            level: LogLevel.warning,
          );
        }
      }

      final finishedAt = DateTime.now().toUtc();
      _lastUserSyncAt[authUserId] = finishedAt;
      _lastSourceResults[authUserId] = sourceResults;

      jobRun.status = failedCount == sources.length && sources.isNotEmpty
          ? BackgroundJobStatus.failed
          : BackgroundJobStatus.succeeded;
      jobRun.itemsProcessed = totalFetched;
      jobRun.itemsCreated = totalInserted;
      jobRun.itemsSkipped = totalSkipped;
      jobRun.errorSummary = failedCount > 0
          ? '$failedCount/${sources.length} source(s) failed'
          : null;
      jobRun.durationMs = finishedAt.difference(now).inMilliseconds;
      jobRun.finishedAt = finishedAt;
      await BackgroundJobRun.db.updateRow(session, jobRun);

      if (insertedItems.isNotEmpty) {
        DashboardService.invalidateUser(authUserId);
        await _notifyBridge.notifyNewTechUpdates(
          session,
          authUserId: authUserId,
          inserted: insertedItems,
        );
      }

      session.log(
        'Feed sync complete: fetched=$totalFetched inserted=$totalInserted skipped=$totalSkipped failedSources=$failedCount durationMs=${jobRun.durationMs}',
        level: LogLevel.info,
      );

      return FeedSyncSummary(
        lastSyncedAt: finishedAt,
        inProgress: false,
        totalFetched: totalFetched,
        totalInserted: totalInserted,
        totalSkippedDuplicates: totalSkipped,
        sourcesSucceeded: succeededCount,
        sourcesFailed: failedCount,
        sourceResults: sourceResults,
      );
    } catch (e) {
      if (jobRun != null) {
        final failedAt = DateTime.now().toUtc();
        jobRun.status = BackgroundJobStatus.failed;
        jobRun.errorSummary = _safeErrorSummary(e);
        jobRun.durationMs = failedAt.difference(now).inMilliseconds;
        jobRun.finishedAt = failedAt;
        await BackgroundJobRun.db.updateRow(session, jobRun);
      }
      rethrow;
    } finally {
      _activeUserSyncs.remove(authUserId);
    }
  }

  /// Generates a Gemini AI relevance breakdown strictly from a single stored
  /// [TechnologyUpdate] owned by [authUserId]. When only a short RSS excerpt is
  /// stored, safely fetches readable text from [TechnologyUpdate.sourceUrl]
  /// once and caches it on the record so subsequent reads do not re-fetch or
  /// re-call Gemini unnecessarily. Never touches `sourceUrl`, `publishedAt`,
  /// or `evidenceStatus`.
  Future<TechnologyUpdate> summarizeWithGemini(
    Session session, {
    required String authUserId,
    required int updateId,
    GeminiHttpTransport? transport,
    ArticleContentExtractor? extractor,
  }) {
    return _summaryGuard.run(
      authUserId: authUserId,
      featureKey: 'tech_summary_ai:$updateId',
      action: () async {
        var existing = await _updateService.getById(
          session,
          authUserId: authUserId,
          id: updateId,
        );

        // Return cached structured AI intelligence directly unless missing new
        // structured sections, preventing repeated Gemini & HTTP fetches.
        final cachedRel = existing.relevanceDescription ?? '';
        if (cachedRel.startsWith('[Gemini AI summary') &&
            cachedRel.contains('Who should care:') &&
            cachedRel.contains('What you can learn:')) {
          return existing;
        }

        // Enrich excerpt-only RSS items with real readable text from sourceUrl
        // when permitted by the publisher (bounded, once-cached in PostgreSQL).
        var extractedFullText =
            existing.content.length >= 420 &&
            existing.content.trim() != existing.summary.trim();
        if (!extractedFullText) {
          final extracted = await (extractor ?? _articleExtractor)
              .extractFromUrl(existing.sourceUrl);
          if (extracted != null &&
              extracted.text.length > existing.content.length + 60) {
            final cleanNextSummary =
                existing.summary.startsWith('Published by ') &&
                    extracted.metaDescription != null
                ? extracted.metaDescription!
                : null;
            existing = await _updateService.update(
              session,
              authUserId: authUserId,
              id: updateId,
              summary: cleanNextSummary,
              content: extracted.text,
            );
            extractedFullText = extracted.isSubstantialFullText;
          }
        }

        final config = GeminiConfig.fromSession(session);
        config.requireApiKey();
        final gemini = GeminiJsonClient(
          config: config,
          transport: transport ?? const DartIoGeminiHttpTransport(),
        );

        final profile = await LearnerProfile.db.findFirstRow(
          session,
          where: (t) => t.authUserId.equals(authUserId),
        );

        final coverage = extractedFullText
            ? 'full_or_substantial_article_text'
            : (existing.content.length >= 140
                  ? 'short_rss_excerpt_only'
                  : 'headline_or_minimal_snippet_only');

        final payload = <String, dynamic>{
          'title': existing.title,
          'summary': existing.summary,
          'content': existing.content.length > 3600
              ? existing.content.substring(0, 3600)
              : existing.content,
          'contentCoverage': coverage,
          'sourceName': existing.sourceName,
          'publishedAt': existing.publishedAt?.toIso8601String(),
          'domain': existing.technologyDomain.name,
          'tags': existing.tags.take(6).toList(),
          'evidenceStatus': existing.evidenceStatus.name,
          'learnerInterests': profile?.areasOfInterest.take(6).toList() ?? [],
        };

        const systemInstruction = '''
You are SkillBridge's technical article intelligence explainer.
Analyze ONLY the supplied article JSON.

STRICT RULES:
1. Do NOT fabricate facts, quotes, benchmarks, or details missing from the text.
2. Check `contentCoverage`: if it is `short_rss_excerpt_only` or `headline_or_minimal_snippet_only`, explicitly note in `coverageNote` (and do not extrapolate beyond what the headline/excerpt says).
3. `summary`: 2-4 plain-English sentences explaining specifically what this article reports.
4. `whyItMatters`: 1-2 sentences on why this specific update matters practically right now.
5. `whoShouldCare`: specific roles or learners directly relevant to THIS article's concrete topic (never generic phrases like "anyone interested in technology").
6. `whatToLearn`: 1-2 sentences listing concrete concepts, tools, or skills mentioned or directly implied by this article that a learner can study next.
7. Acknowledge `evidenceStatus` honestly (never call `sourceProvided` independently verified).
''';

        const schema = <String, dynamic>{
          'type': 'OBJECT',
          'properties': <String, dynamic>{
            'summary': <String, dynamic>{'type': 'STRING'},
            'whyItMatters': <String, dynamic>{'type': 'STRING'},
            'whoShouldCare': <String, dynamic>{'type': 'STRING'},
            'whatToLearn': <String, dynamic>{'type': 'STRING'},
            'coverageNote': <String, dynamic>{'type': 'STRING'},
          },
          'required': <String>[
            'summary',
            'whyItMatters',
            'whoShouldCare',
            'whatToLearn',
            'coverageNote',
          ],
        };

        final json = await gemini.generateJson(
          systemInstruction: systemInstruction,
          userPrompt:
              'Analyze this specific technology article strictly from the retrieved text:\n${jsonEncode(payload)}',
          responseSchema: schema,
          temperature: 0.2,
          maxOutputTokens: 900,
        );

        final aiSummary = (json['summary'] is String)
            ? (json['summary'] as String).trim()
            : '';
        final why = (json['whyItMatters'] is String)
            ? (json['whyItMatters'] as String).trim()
            : '';
        final who = (json['whoShouldCare'] is String)
            ? (json['whoShouldCare'] as String).trim()
            : '';
        final learn = (json['whatToLearn'] is String)
            ? (json['whatToLearn'] as String).trim()
            : '';
        final note = (json['coverageNote'] is String)
            ? (json['coverageNote'] as String).trim()
            : '';
        if (aiSummary.isEmpty || why.isEmpty || who.isEmpty || learn.isEmpty) {
          throw SkillBridgeException(
            code: 'ai_invalid_response',
            message:
                'Gemini did not return a valid structured article analysis.',
            retryable: true,
          );
        }

        final combined = [
          '[Gemini AI summary — ${config.model}]',
          aiSummary,
          '',
          'Why it matters: $why',
          '',
          'Who should care: $who',
          '',
          'What you can learn: $learn',
          if (note.isNotEmpty) ...['', 'Source coverage: $note'],
        ].join('\n');
        final capped = combined.length <= 2750
            ? combined
            : '${combined.substring(0, 2747)}…';

        return _updateService.update(
          session,
          authUserId: authUserId,
          id: updateId,
          relevanceDescription: capped,
        );
      },
    );
  }

  Future<TechnologyUpdate?> _insertIfNew(
    Session session, {
    required String authUserId,
    required RawTechnologyUpdate raw,
    required Set<String> knownUrls,
  }) async {
    final normalized = TechnologyUrlUtils.validateAndNormalize(raw.sourceUrl);
    if (knownUrls.contains(normalized.normalizedUrl)) {
      return null;
    }
    try {
      final created = await _updateService.create(
        session,
        authUserId: authUserId,
        title: raw.title,
        summary: raw.summary,
        content: raw.content,
        sourceName: raw.sourceName,
        sourceUrl: normalized.sourceUrl,
        publishedAt: raw.publishedAt,
        discoveredAt: raw.discoveredAt,
        technologyDomain: raw.technologyDomain,
        tags: raw.tags,
        evidenceStatus: EvidenceStatus.sourceProvided,
        allowTrustedVerification: false,
      );
      knownUrls.add(normalized.normalizedUrl);
      return created;
    } on SkillBridgeException catch (e) {
      if (e.code == 'duplicate_source_url') {
        knownUrls.add(normalized.normalizedUrl);
        return null;
      }
      rethrow;
    }
  }

  TechnologyDomain _parseDomain(String raw) {
    for (final value in TechnologyDomain.values) {
      if (value.name == raw) return value;
    }
    return TechnologyDomain.other;
  }

  String _safeErrorSummary(Object error) {
    final text = error.toString();
    if (text.contains('TimeoutException')) return 'Request timed out';
    if (text.contains('HTTP ')) {
      final m = RegExp(r'HTTP \d{3}').firstMatch(text);
      if (m != null) return m.group(0)!;
    }
    if (text.contains('FormatException') ||
        text.contains('not a valid RSS or Atom')) {
      return 'Malformed or unsupported feed format';
    }
    if (text.contains('size limit')) return 'Response exceeded 2 MB limit';
    if (text.contains('SocketException')) return 'Network connection error';
    return 'Source temporarily unavailable';
  }
}
