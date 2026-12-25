import '../generated/protocol.dart';
import 'feed_http_client.dart';
import 'rss_atom_parser.dart';
import 'technology_source_adapter.dart';

/// Descriptor for one verified official public RSS/Atom feed source.
class PublicFeedSpec {
  final String sourceId;
  final String sourceName;
  final String feedUrl;
  final TechnologyDomain technologyDomain;
  final int maxItemsPerSync;

  const PublicFeedSpec({
    required this.sourceId,
    required this.sourceName,
    required this.feedUrl,
    required this.technologyDomain,
    this.maxItemsPerSync = 5,
  });
}

/// Live RSS/Atom [TechnologySourceAdapter] backed by [FeedFetcher] and
/// [RssAtomParser].
class RssAtomFeedAdapter implements TechnologySourceAdapter {
  final PublicFeedSpec spec;
  final FeedFetcher fetcher;

  const RssAtomFeedAdapter({
    required this.spec,
    this.fetcher = const FeedFetcher(),
  });

  @override
  String get sourceId => spec.sourceId;

  @override
  String get sourceName => spec.sourceName;

  TechnologyDomain get technologyDomain => spec.technologyDomain;

  @override
  Future<List<RawTechnologyUpdate>> fetchUpdates({DateTime? since}) async {
    final uri = Uri.parse(spec.feedUrl);
    final xml = await fetcher.fetchText(uri);
    final parsed = RssAtomParser.parse(
      xml: xml,
      sourceName: spec.sourceName,
      technologyDomain: spec.technologyDomain,
      discoveredAtUtc: DateTime.now().toUtc(),
      maxItems: spec.maxItemsPerSync,
    );
    if (since == null) return parsed;
    return parsed.where((item) {
      final pub = item.publishedAt;
      return pub == null || pub.isAfter(since);
    }).toList();
  }
}

/// Verified official public RSS/Atom feeds covering all SkillBridge domains.
///
/// Every URL below was live-verified (`HTTP 200`, valid RSS/Atom XML, non-empty
/// real entries) during Phase 14 before integration.
class PublicFeedCatalog {
  const PublicFeedCatalog._();

  static const List<PublicFeedSpec> verifiedSources = <PublicFeedSpec>[
    // 1. Artificial Intelligence & Machine Learning
    PublicFeedSpec(
      sourceId: 'google_ai_blog',
      sourceName: 'Google AI Blog',
      feedUrl: 'https://blog.google/technology/ai/rss/',
      technologyDomain: TechnologyDomain.artificialIntelligence,
      maxItemsPerSync: 5,
    ),
    PublicFeedSpec(
      sourceId: 'openai_news',
      sourceName: 'OpenAI News',
      feedUrl: 'https://openai.com/news/rss.xml',
      technologyDomain: TechnologyDomain.artificialIntelligence,
      maxItemsPerSync: 5,
    ),
    // 2. Software Engineering & Developer Tools
    PublicFeedSpec(
      sourceId: 'github_blog',
      sourceName: 'GitHub Blog',
      feedUrl: 'https://github.blog/feed/',
      technologyDomain: TechnologyDomain.softwareDevelopment,
      maxItemsPerSync: 5,
    ),
    PublicFeedSpec(
      sourceId: 'google_developers',
      sourceName: 'Google Developers Blog',
      feedUrl: 'https://developers.googleblog.com/feeds/posts/default',
      technologyDomain: TechnologyDomain.softwareDevelopment,
      maxItemsPerSync: 5,
    ),
    // 3. Cybersecurity
    PublicFeedSpec(
      sourceId: 'ncsc_uk',
      sourceName: 'UK NCSC Advisories',
      feedUrl: 'https://www.ncsc.gov.uk/api/1/services/v1/all-rss-feed.xml',
      technologyDomain: TechnologyDomain.cybersecurity,
      maxItemsPerSync: 5,
    ),
    // 4. Cloud Computing & Infrastructure
    PublicFeedSpec(
      sourceId: 'aws_whats_new',
      sourceName: "AWS What's New",
      feedUrl: 'https://aws.amazon.com/about-aws/whats-new/recent/feed/',
      technologyDomain: TechnologyDomain.cloudComputing,
      maxItemsPerSync: 5,
    ),
    // 5. Data Science & Analytics
    PublicFeedSpec(
      sourceId: 'arxiv_stat_ml',
      sourceName: 'arXiv stat.ML',
      feedUrl:
          'https://export.arxiv.org/api/query?search_query=cat:stat.ML&sortBy=submittedDate&sortOrder=descending&max_results=10',
      technologyDomain: TechnologyDomain.dataScience,
      maxItemsPerSync: 5,
    ),
    PublicFeedSpec(
      sourceId: 'pytorch_blog',
      sourceName: 'PyTorch Blog',
      feedUrl: 'https://pytorch.org/blog/feed.xml',
      technologyDomain: TechnologyDomain.dataScience,
      maxItemsPerSync: 5,
    ),
    // 6. Robotics & Emerging Technologies
    PublicFeedSpec(
      sourceId: 'ieee_robotics',
      sourceName: 'IEEE Spectrum Robotics',
      feedUrl: 'https://spectrum.ieee.org/feeds/topic/robotics.rss',
      technologyDomain: TechnologyDomain.robotics,
      maxItemsPerSync: 5,
    ),
    PublicFeedSpec(
      sourceId: 'mit_tech_review',
      sourceName: 'MIT Technology Review',
      feedUrl: 'https://www.technologyreview.com/feed/',
      technologyDomain: TechnologyDomain.emergingTechnology,
      maxItemsPerSync: 5,
    ),
  ];

  static List<RssAtomFeedAdapter> createAdapters({
    FeedFetcher fetcher = const FeedFetcher(),
  }) {
    return verifiedSources
        .map((spec) => RssAtomFeedAdapter(spec: spec, fetcher: fetcher))
        .toList();
  }
}
