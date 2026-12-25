import 'package:serverpod/serverpod.dart';

import '../diagnostics/metrics_registry.dart';
import '../generated/protocol.dart';
import '../opportunity_intelligence/opportunity_source_adapter.dart';
import '../opportunity_intelligence/public_opportunity_adapters.dart';
import '../technology_intelligence/public_feed_catalog.dart';
import '../technology_intelligence/technology_source_adapter.dart';
import '../technology_intelligence/technology_url_utils.dart';
import 'rate_limiter.dart';

/// Strictly read-only, unauthenticated endpoint for **Guest Mode** exploration.
///
/// Security guarantees:
/// - Reads ONLY verified public RSS/Atom feeds and public opportunity APIs.
/// - Never creates fake accounts or persists guest data in PostgreSQL.
/// - Never reads or exposes any user's private records.
/// - Caches public results in memory briefly (5 min) to stay fast and respectful
///   of upstream public APIs.
class PublicExploreEndpoint extends Endpoint {
  static const Duration _cacheTtl = Duration(minutes: 5);
  static final SlidingWindowRateLimiter _rateLimiter = SlidingWindowRateLimiter(
    maxRequests: 60,
    window: const Duration(minutes: 1),
  );

  static DateTime? _techCachedAt;
  static List<TechnologyUpdate> _techCache = const [];
  static DateTime? _oppCachedAt;
  static List<OpportunityItem> _oppCache = const [];

  @override
  bool get requireLogin => false;

  /// Returns recent public technology updates without touching user DB tables.
  Future<List<TechnologyUpdate>> getPublicTechUpdates(
    Session session, {
    TechnologyDomain? technologyDomain,
    String? searchQuery,
  }) async {
    _enforcePublicRateLimit(session, 'publicExplore.getPublicTechUpdates');
    final now = DateTime.now().toUtc();
    if (_techCachedAt == null ||
        now.difference(_techCachedAt!) >= _cacheTtl ||
        _techCache.isEmpty) {
      final fetched = <TechnologyUpdate>[];
      final seenUrls = <String>{};
      final adapters = PublicFeedCatalog.createAdapters();
      // Fetch public RSS/Atom sources concurrently with independent failure
      // isolation to minimize cold Guest Mode latency.
      final batches = await Future.wait(
        adapters.map((adapter) async {
          try {
            return await adapter.fetchUpdates();
          } catch (e) {
            session.log(
              'PublicExplore feed skipped (${adapter.sourceId}): ${e.runtimeType}',
              level: LogLevel.warning,
            );
            return const <RawTechnologyUpdate>[];
          }
        }),
      );
      for (final items in batches) {
        for (final raw in items) {
          final normalized = TechnologyUrlUtils.validateAndNormalize(
            raw.sourceUrl,
          );
          if (!seenUrls.add(normalized.normalizedUrl)) continue;
          fetched.add(
            TechnologyUpdate(
              authUserId: 'public',
              title: raw.title,
              summary: raw.summary,
              content: raw.content,
              sourceName: raw.sourceName,
              sourceUrl: normalized.sourceUrl,
              normalizedSourceUrl: normalized.normalizedUrl,
              publishedAt: raw.publishedAt,
              discoveredAt: raw.discoveredAt,
              technologyDomain: raw.technologyDomain,
              tags: raw.tags,
              evidenceStatus: EvidenceStatus.sourceProvided,
              createdAt: now,
              updatedAt: now,
            ),
          );
        }
      }
      fetched.sort((a, b) {
        final da = a.publishedAt ?? a.discoveredAt;
        final db = b.publishedAt ?? b.discoveredAt;
        return db.compareTo(da);
      });
      if (fetched.isNotEmpty) {
        _techCache = fetched;
        _techCachedAt = now;
      }
    }

    var results = _techCache;
    if (technologyDomain != null) {
      results = results
          .where((e) => e.technologyDomain == technologyDomain)
          .toList();
    }
    final q = searchQuery?.trim().toLowerCase() ?? '';
    if (q.isNotEmpty) {
      results = results
          .where(
            (e) =>
                e.title.toLowerCase().contains(q) ||
                e.summary.toLowerCase().contains(q) ||
                e.tags.any((t) => t.toLowerCase().contains(q)),
          )
          .toList();
    }
    return results;
  }

  /// Returns current public opportunities without touching user DB tables.
  Future<List<OpportunityItem>> getPublicOpportunities(
    Session session, {
    OpportunityKind? opportunityKind,
    TechnologyDomain? technologyDomain,
    bool? upcomingOnly,
  }) async {
    _enforcePublicRateLimit(session, 'publicExplore.getPublicOpportunities');
    final now = DateTime.now().toUtc();
    if (_oppCachedAt == null ||
        now.difference(_oppCachedAt!) >= _cacheTtl ||
        _oppCache.isEmpty) {
      final fetched = <OpportunityItem>[];
      final seenUrls = <String>{};
      final adapters = PublicOpportunityCatalog.createAdapters();
      final batches = await Future.wait(
        adapters.map((adapter) async {
          try {
            return await adapter.fetchOpportunities();
          } catch (e) {
            session.log(
              'PublicExplore opportunity skipped (${adapter.sourceId}): ${e.runtimeType}',
              level: LogLevel.warning,
            );
            return const <RawOpportunity>[];
          }
        }),
      );
      for (final items in batches) {
        for (final raw in items) {
          final normalized = TechnologyUrlUtils.validateAndNormalize(
            raw.sourceUrl,
          );
          if (!seenUrls.add(normalized.normalizedUrl)) continue;
          final expired =
              raw.applicationDeadline != null &&
              raw.applicationDeadline!.toUtc().isBefore(now);
          fetched.add(
            OpportunityItem(
              authUserId: 'public',
              title: raw.title,
              organization: raw.organization,
              description: raw.description,
              opportunityKind: raw.opportunityKind,
              technologyDomain: raw.technologyDomain,
              sourceName: raw.sourceName,
              sourceUrl: normalized.sourceUrl,
              normalizedSourceUrl: normalized.normalizedUrl,
              applicationDeadline: raw.applicationDeadline,
              eventStartDate: raw.eventStartDate,
              eventEndDate: raw.eventEndDate,
              eligibilityCriteria: raw.eligibilityCriteria,
              requiredSkills: raw.requiredSkills,
              locationMode: raw.locationMode,
              status: expired
                  ? OpportunityStatus.expired
                  : OpportunityStatus.discovered,
              verificationStatus: EvidenceStatus.sourceProvided,
              createdAt: now,
              updatedAt: now,
            ),
          );
        }
      }
      if (fetched.isNotEmpty) {
        _oppCache = fetched;
        _oppCachedAt = now;
      }
    }

    var results = _oppCache;
    if (opportunityKind != null) {
      results = results
          .where((e) => e.opportunityKind == opportunityKind)
          .toList();
    }
    if (technologyDomain != null) {
      results = results
          .where((e) => e.technologyDomain == technologyDomain)
          .toList();
    }
    if (upcomingOnly == true) {
      results = results.where((e) {
        final d = e.applicationDeadline?.toUtc();
        return d == null || !d.isBefore(now);
      }).toList();
    }
    return results;
  }

  void _enforcePublicRateLimit(Session session, String endpointLabel) {
    MetricsRegistry.instance.recordApiRequest(endpointLabel);
    final key = (session.method == null || session.method!.isEmpty)
        ? 'public'
        : 'public:${session.method}';
    if (!_rateLimiter.allow(key)) {
      MetricsRegistry.instance.recordRateLimitRejected();
      MetricsRegistry.instance.recordApiError(endpointLabel, 'rate_limited');
      throw SkillBridgeException(
        code: 'rate_limited',
        message: 'Too many requests. Please wait a moment and try again.',
        retryable: true,
      );
    }
  }
}
