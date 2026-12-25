import 'dart:convert';

import 'package:serverpod/serverpod.dart';

import '../ai/ai_request_guard.dart';
import '../ai/gemini_config.dart';
import '../ai/gemini_http_client.dart';
import '../dashboard/dashboard_service.dart';
import '../generated/protocol.dart';
import '../notifications/sync_notification_bridge.dart';
import '../shared/source_health_store.dart';
import '../technology_intelligence/technology_url_utils.dart';
import 'opportunity_service.dart';
import 'opportunity_source_adapter.dart';
import 'public_opportunity_adapters.dart';

/// Orchestrates real public opportunity ingestion, URL deduplication,
/// per-source failure isolation, overlap/cooldown guards, persisted source
/// health diagnostics, dashboard cache invalidation, realtime alerts, and
/// optional Gemini personalization explanations.
class OpportunitySyncService {
  static const OpportunityService _service = OpportunityService();
  static const SourceHealthStore _healthStore = SourceHealthStore();
  static const SyncNotificationBridge _notifyBridge = SyncNotificationBridge();
  static const String jobName = 'syncOpportunities';
  static const String feedKind = 'opportunity';
  static const Duration _manualCooldown = Duration(seconds: 30);

  static final Set<String> _activeUsers = <String>{};
  static final Map<String, DateTime> _lastUserSyncAt = <String, DateTime>{};
  static final Map<String, List<OpportunitySyncSourceResult>> _lastResults =
      <String, List<OpportunitySyncSourceResult>>{};
  static final AiRequestGuard _aiGuard = AiRequestGuard();

  const OpportunitySyncService();

  Future<OpportunitySyncSummary> getStatus(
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
                (h) => OpportunitySyncSourceResult(
                  sourceId: h.sourceId,
                  sourceName: h.sourceName,
                  succeeded: h.lastSucceeded,
                  fetchedCount: h.lastFetchedCount,
                  insertedCount: h.lastInsertedCount,
                  skippedDuplicates: h.lastSkippedCount,
                  errorSummary: h.lastErrorSummary,
                  syncedAt: h.lastAttemptAt,
                ),
              )
              .toList()
        : (_lastResults[authUserId] ?? const <OpportunitySyncSourceResult>[]);

    return OpportunitySyncSummary(
      lastSyncedAt: latestRun?.finishedAt ?? latestRun?.startedAt,
      inProgress: _activeUsers.contains(authUserId),
      totalFetched: latestRun?.itemsProcessed ?? 0,
      totalInserted: latestRun?.itemsCreated ?? 0,
      totalSkippedDuplicates: latestRun?.itemsSkipped ?? 0,
      sourcesSucceeded: results.where((r) => r.succeeded).length,
      sourcesFailed: results.where((r) => !r.succeeded).length,
      sourceResults: results,
    );
  }

  /// Synchronizes verified public opportunity sources into [OpportunityItem]
  /// records scoped to [authUserId]. Preserves all existing user statuses,
  /// notes, links, and assessments (duplicates are skipped cleanly).
  Future<OpportunitySyncSummary> syncForUser(
    Session session, {
    required String authUserId,
    List<OpportunitySourceAdapter>? adapters,
    bool ignoreCooldown = false,
  }) async {
    if (_activeUsers.contains(authUserId)) {
      throw SkillBridgeException(
        code: 'opportunity_sync_in_progress',
        message: 'An opportunity sync is already running.',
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
        code: 'opportunity_sync_cooldown',
        message:
            'Please wait ${wait < 1 ? 1 : wait}s before syncing opportunities again.',
        retryable: true,
      );
    }

    _activeUsers.add(authUserId);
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

      final existingRows = await OpportunityItem.db.find(
        session,
        where: (t) => t.authUserId.equals(authUserId),
      );
      final knownNormalizedUrls = existingRows
          .map((e) => e.normalizedSourceUrl)
          .toSet();

      final sources = adapters ?? PublicOpportunityCatalog.createAdapters();
      final results = <OpportunitySyncSourceResult>[];
      final insertedItems = <OpportunityItem>[];
      var totalFetched = 0;
      var totalInserted = 0;
      var totalSkipped = 0;
      var okCount = 0;
      var failCount = 0;

      for (final adapter in sources) {
        final sNow = DateTime.now().toUtc();
        final sSw = Stopwatch()..start();
        var fetched = 0;
        var inserted = 0;
        var skipped = 0;
        try {
          final items = await adapter.fetchOpportunities();
          fetched = items.length;
          totalFetched += fetched;

          for (final raw in items) {
            final saved = await _insertIfNew(
              session,
              authUserId: authUserId,
              raw: raw,
              knownUrls: knownNormalizedUrls,
            );
            if (saved != null) {
              insertedItems.add(saved);
              inserted++;
              totalInserted++;
            } else {
              skipped++;
              totalSkipped++;
            }
          }

          sSw.stop();
          okCount++;
          results.add(
            OpportunitySyncSourceResult(
              sourceId: adapter.sourceId,
              sourceName: adapter.sourceName,
              succeeded: true,
              fetchedCount: fetched,
              insertedCount: inserted,
              skippedDuplicates: skipped,
              syncedAt: sNow,
            ),
          );
          await _healthStore.recordOutcome(
            session,
            feedKind: feedKind,
            sourceId: adapter.sourceId,
            sourceName: adapter.sourceName,
            domainName: 'opportunities',
            succeeded: true,
            fetchedCount: fetched,
            insertedCount: inserted,
            skippedCount: skipped,
            durationMs: sSw.elapsedMilliseconds,
            attemptedAt: sNow,
          );
        } catch (e) {
          sSw.stop();
          failCount++;
          final errSummary = _safeError(e);
          results.add(
            OpportunitySyncSourceResult(
              sourceId: adapter.sourceId,
              sourceName: adapter.sourceName,
              succeeded: false,
              fetchedCount: fetched,
              insertedCount: inserted,
              skippedDuplicates: skipped,
              errorSummary: errSummary,
              syncedAt: sNow,
            ),
          );
          await _healthStore.recordOutcome(
            session,
            feedKind: feedKind,
            sourceId: adapter.sourceId,
            sourceName: adapter.sourceName,
            domainName: 'opportunities',
            succeeded: false,
            fetchedCount: fetched,
            insertedCount: inserted,
            skippedCount: skipped,
            durationMs: sSw.elapsedMilliseconds,
            errorSummary: errSummary,
            attemptedAt: sNow,
          );
          session.log(
            'Opportunity sync failed for ${adapter.sourceId}: $errSummary',
            level: LogLevel.warning,
          );
        }
      }

      final finishedAt = DateTime.now().toUtc();
      _lastUserSyncAt[authUserId] = finishedAt;
      _lastResults[authUserId] = results;

      jobRun.status = failCount == sources.length && sources.isNotEmpty
          ? BackgroundJobStatus.failed
          : BackgroundJobStatus.succeeded;
      jobRun.itemsProcessed = totalFetched;
      jobRun.itemsCreated = totalInserted;
      jobRun.itemsSkipped = totalSkipped;
      jobRun.errorSummary = failCount > 0
          ? '$failCount/${sources.length} source(s) failed'
          : null;
      jobRun.durationMs = finishedAt.difference(now).inMilliseconds;
      jobRun.finishedAt = finishedAt;
      await BackgroundJobRun.db.updateRow(session, jobRun);

      if (insertedItems.isNotEmpty) {
        DashboardService.invalidateUser(authUserId);
        await _notifyBridge.notifyNewOpportunities(
          session,
          authUserId: authUserId,
          inserted: insertedItems,
        );
      }

      session.log(
        'Opportunity sync complete: fetched=$totalFetched inserted=$totalInserted skipped=$totalSkipped failedSources=$failCount durationMs=${jobRun.durationMs}',
        level: LogLevel.info,
      );

      return OpportunitySyncSummary(
        lastSyncedAt: finishedAt,
        inProgress: false,
        totalFetched: totalFetched,
        totalInserted: totalInserted,
        totalSkippedDuplicates: totalSkipped,
        sourcesSucceeded: okCount,
        sourcesFailed: failCount,
        sourceResults: results,
      );
    } catch (e) {
      if (jobRun != null) {
        final failedAt = DateTime.now().toUtc();
        jobRun.status = BackgroundJobStatus.failed;
        jobRun.errorSummary = _safeError(e);
        jobRun.durationMs = failedAt.difference(now).inMilliseconds;
        jobRun.finishedAt = failedAt;
        await BackgroundJobRun.db.updateRow(session, jobRun);
      }
      rethrow;
    } finally {
      _activeUsers.remove(authUserId);
    }
  }

  /// Uses Gemini AI to generate a transparent, grounded relevance explanation
  /// for one stored [OpportunityItem] using the caller's real profile, skills
  /// (noting verification status), interests, and goals. Stores output in
  /// `applicationNotes` labeled `[Gemini AI explanation — <model>]` without
  /// modifying source fields or ever auto-applying.
  Future<OpportunityItem> explainWithGemini(
    Session session, {
    required String authUserId,
    required int opportunityId,
    GeminiHttpTransport? transport,
  }) {
    return _aiGuard.run(
      authUserId: authUserId,
      featureKey: 'opportunity_ai:$opportunityId',
      action: () async {
        final opp = await _service.getById(
          session,
          authUserId: authUserId,
          id: opportunityId,
        );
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
        final skills = await UserSkill.db.find(
          session,
          where: (t) => t.authUserId.equals(authUserId),
          limit: 15,
        );
        final goals = await LearningGoal.db.find(
          session,
          where: (t) => t.authUserId.equals(authUserId),
          limit: 10,
        );

        final payload = <String, dynamic>{
          'opportunity': <String, dynamic>{
            'title': opp.title,
            'organization': opp.organization,
            'kind': opp.opportunityKind.name,
            'domain': opp.technologyDomain.name,
            'description': opp.description,
            'locationMode': opp.locationMode,
            'applicationDeadline': opp.applicationDeadline?.toIso8601String(),
            'eligibilityCriteria': opp.eligibilityCriteria,
            'requiredSkills': opp.requiredSkills,
            'verificationStatus': opp.verificationStatus.name,
          },
          'learnerProfile': profile == null
              ? null
              : <String, dynamic>{
                  'experienceLevel': profile.experienceLevel.name,
                  'areasOfInterest': profile.areasOfInterest.take(8).toList(),
                },
          'skills': skills
              .map(
                (s) => <String, dynamic>{
                  'name': s.skillName,
                  'category': s.technologyCategory,
                  'verificationStatus': s.verificationStatus.name,
                },
              )
              .toList(),
          'goals': goals
              .map(
                (g) => <String, dynamic>{
                  'title': g.title,
                  'category': g.category,
                },
              )
              .toList(),
        };

        const systemInstruction = '''
You are SkillBridge's transparent opportunity advisor.
Explain why this specific stored opportunity may or may not fit the learner.

STRICT INTEGRITY RULES:
1. Use ONLY the provided opportunity and learner JSON. Never invent eligibility rules, prizes, deadlines, or URLs.
2. Explicitly separate CONFIRMED alignment facts from UNKNOWN eligibility items that must be checked on the original source link.
3. Distinguish self-reported skills from independently evidenced skills.
4. Keep concise (3-5 sentences total). Never claim to submit an application automatically.
''';

        const schema = <String, dynamic>{
          'type': 'OBJECT',
          'properties': <String, dynamic>{
            'relevance': <String, dynamic>{'type': 'STRING'},
            'unknownsToVerify': <String, dynamic>{'type': 'STRING'},
          },
          'required': <String>['relevance', 'unknownsToVerify'],
        };

        final json = await gemini.generateJson(
          systemInstruction: systemInstruction,
          userPrompt:
              'Explain fit and unknowns honestly:\n${jsonEncode(payload)}',
          responseSchema: schema,
          temperature: 0.2,
          maxOutputTokens: 700,
        );

        final relevance = (json['relevance'] is String)
            ? (json['relevance'] as String).trim()
            : '';
        final unknowns = (json['unknownsToVerify'] is String)
            ? (json['unknownsToVerify'] as String).trim()
            : '';
        if (relevance.isEmpty || unknowns.isEmpty) {
          throw SkillBridgeException(
            code: 'ai_invalid_response',
            message: 'Gemini returned an incomplete opportunity explanation.',
            retryable: true,
          );
        }

        final note =
            '[Gemini AI explanation — ${config.model}]\n$relevance\n\nVerify on source: $unknowns';
        final capped = note.length <= 1950
            ? note
            : '${note.substring(0, 1947)}…';

        return _service.update(
          session,
          authUserId: authUserId,
          id: opportunityId,
          applicationNotes: capped,
        );
      },
    );
  }

  Future<OpportunityItem?> _insertIfNew(
    Session session, {
    required String authUserId,
    required RawOpportunity raw,
    required Set<String> knownUrls,
  }) async {
    final normalized = TechnologyUrlUtils.validateAndNormalize(raw.sourceUrl);
    if (knownUrls.contains(normalized.normalizedUrl)) {
      return null;
    }
    final isExpired =
        raw.applicationDeadline != null &&
        raw.applicationDeadline!.toUtc().isBefore(DateTime.now().toUtc());
    try {
      final created = await _service.create(
        session,
        authUserId: authUserId,
        title: raw.title,
        organization: raw.organization,
        description: raw.description,
        opportunityKind: raw.opportunityKind,
        technologyDomain: raw.technologyDomain,
        sourceName: raw.sourceName,
        sourceUrl: normalized.sourceUrl,
        applicationDeadline: raw.applicationDeadline,
        eventStartDate: raw.eventStartDate,
        eventEndDate: raw.eventEndDate,
        eligibilityCriteria: raw.eligibilityCriteria,
        requiredSkills: raw.requiredSkills,
        locationMode: raw.locationMode,
        status: isExpired
            ? OpportunityStatus.expired
            : OpportunityStatus.discovered,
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

  String _safeError(Object error) {
    final text = error.toString();
    if (text.contains('TimeoutException')) return 'Request timed out';
    if (text.contains('HTTP ')) {
      final m = RegExp(r'HTTP \d{3}').firstMatch(text);
      if (m != null) return m.group(0)!;
    }
    if (text.contains('FormatException')) return 'Malformed response payload';
    if (text.contains('size limit')) return 'Response exceeded 2 MB limit';
    if (text.contains('SocketException')) return 'Network connection error';
    return 'Source temporarily unavailable';
  }
}
