import 'dart:async';
import 'dart:io';

import 'package:hello_serverpod_server/src/generated/protocol.dart';
import 'package:hello_serverpod_server/src/technology_intelligence/feed_http_client.dart';
import 'package:hello_serverpod_server/src/technology_intelligence/public_feed_catalog.dart';
import 'package:hello_serverpod_server/src/technology_intelligence/rss_atom_parser.dart';
import 'package:hello_serverpod_server/src/technology_intelligence/technology_url_utils.dart';
import 'package:test/test.dart';

class _MockFeedTransport implements FeedHttpTransport {
  final Future<FeedHttpResponse> Function(Uri uri, int attempt) handler;
  int calls = 0;

  _MockFeedTransport(this.handler);

  @override
  Future<FeedHttpResponse> getFeed({
    required Uri uri,
    required Duration timeout,
    required int maxResponseBytes,
  }) {
    calls += 1;
    return handler(uri, calls);
  }
}

void main() {
  final discoveredAt = DateTime.utc(2026, 12, 24, 11, 30);

  group('RssAtomParser', () {
    test(
      'parses RSS 2.0 items with CDATA, HTML stripping, and RFC-822 date',
      () {
        const rss = '''
<?xml version="1.0" encoding="UTF-8"?>
<rss version="2.0">
  <channel>
    <title>Test Feed</title>
    <item>
      <title><![CDATA[Dart 3.12 &amp; Serverpod Notes]]></title>
      <link>https://example.com/posts/1?utm_source=rss&amp;id=7</link>
      <description><![CDATA[<p>Read the <b>latest</b> update.</p>]]></description>
      <pubDate>Thu, 24 Dec 2026 09:15:00 GMT</pubDate>
      <category>Dart</category>
      <category>Backend</category>
    </item>
  </channel>
</rss>
''';
        final items = RssAtomParser.parse(
          xml: rss,
          sourceName: 'Official Test Blog',
          technologyDomain: TechnologyDomain.softwareDevelopment,
          discoveredAtUtc: discoveredAt,
        );
        expect(items, hasLength(1));
        expect(items.first.title, 'Dart 3.12 & Serverpod Notes');
        expect(items.first.summary, 'Read the latest update.');
        expect(
          items.first.publishedAt,
          DateTime.utc(2026, 12, 24, 9, 15, 0),
        );
        expect(items.first.publishedAt, isNot(equals(discoveredAt)));
        expect(items.first.tags, containsAll(['Dart', 'Backend']));

        final norm = TechnologyUrlUtils.validateAndNormalize(
          items.first.sourceUrl,
        );
        expect(norm.normalizedUrl, 'https://example.com/posts/1?id=7');
      },
    );

    test('parses Atom 1.0 entries with ISO-8601 published date', () {
      const atom = '''
<?xml version="1.0" encoding="UTF-8"?>
<feed xmlns="http://www.w3.org/2005/Atom">
  <title>arXiv stat.ML</title>
  <entry>
    <title>Sparse Transformers Study</title>
    <link rel="alternate" type="text/html" href="https://arxiv.org/abs/2612.0001"/>
    <summary>Empirical comparison of sparse attention.</summary>
    <published>2026-12-23T18:00:00Z</published>
    <category term="stat.ML"/>
  </entry>
</feed>
''';
      final items = RssAtomParser.parse(
        xml: atom,
        sourceName: 'arXiv stat.ML',
        technologyDomain: TechnologyDomain.dataScience,
        discoveredAtUtc: discoveredAt,
      );
      expect(items, hasLength(1));
      expect(items.first.sourceUrl, 'https://arxiv.org/abs/2612.0001');
      expect(items.first.publishedAt, DateTime.utc(2026, 12, 23, 18, 0, 0));
      expect(items.first.tags, contains('stat.ML'));
    });

    test('keeps publishedAt null for missing or invalid dates', () {
      const rss = '''
<rss version="2.0"><channel>
  <item>
    <title>No date item</title>
    <link>https://example.com/no-date</link>
    <pubDate>not-a-real-date</pubDate>
  </item>
</channel></rss>
''';
      final items = RssAtomParser.parse(
        xml: rss,
        sourceName: 'Test',
        technologyDomain: TechnologyDomain.other,
        discoveredAtUtc: discoveredAt,
      );
      expect(items, hasLength(1));
      expect(items.first.publishedAt, isNull);
      expect(items.first.discoveredAt, discoveredAt);
    });

    test('throws FormatException for malformed non-feed HTML/text', () {
      expect(
        () => RssAtomParser.parse(
          xml: '<html><body>Error 500</body></html>',
          sourceName: 'Broken',
          technologyDomain: TechnologyDomain.other,
          discoveredAtUtc: discoveredAt,
        ),
        throwsFormatException,
      );
    });
  });

  group('FeedFetcher & catalog', () {
    test('retries once on transient 503 then succeeds', () async {
      final transport = _MockFeedTransport((_, attempt) async {
        if (attempt == 1) {
          return const FeedHttpResponse(statusCode: 503, body: 'busy');
        }
        return const FeedHttpResponse(statusCode: 200, body: '<rss></rss>');
      });
      final fetcher = FeedFetcher(
        transport: transport,
        maxRetries: 1,
        retryDelay: const Duration(milliseconds: 5),
      );
      final text = await fetcher.fetchText(Uri.parse('https://example.com/f'));
      expect(text, '<rss></rss>');
      expect(transport.calls, 2);
    });

    test('does not retry on 404 and propagates HttpException', () async {
      final transport = _MockFeedTransport(
        (_, _) async =>
            const FeedHttpResponse(statusCode: 404, body: 'not found'),
      );
      final fetcher = FeedFetcher(transport: transport, maxRetries: 1);
      await expectLater(
        () => fetcher.fetchText(Uri.parse('https://example.com/missing')),
        throwsA(isA<HttpException>()),
      );
      expect(transport.calls, 1);
    });

    test('propagates TimeoutException after bounded retry', () async {
      final transport = _MockFeedTransport(
        (_, _) => Future<FeedHttpResponse>.error(TimeoutException('timeout')),
      );
      final fetcher = FeedFetcher(
        transport: transport,
        maxRetries: 1,
        retryDelay: const Duration(milliseconds: 5),
      );
      await expectLater(
        () => fetcher.fetchText(Uri.parse('https://example.com/slow')),
        throwsA(isA<TimeoutException>()),
      );
      expect(transport.calls, 2);
    });

    test(
      'URL normalization deduplicates tracking params and trailing slash',
      () {
        final a = TechnologyUrlUtils.validateAndNormalize(
          'https://Example.com/post/?utm_source=x&b=2&a=1',
        );
        final b = TechnologyUrlUtils.validateAndNormalize(
          'https://example.com/post?a=1&b=2&ref=abc',
        );
        expect(a.normalizedUrl, b.normalizedUrl);
      },
    );

    test(
      'verified catalog covers AI, SE, security, cloud, data, robotics, emerging',
      () {
        final domains = PublicFeedCatalog.verifiedSources
            .map((s) => s.technologyDomain)
            .toSet();
        expect(
          domains,
          containsAll([
            TechnologyDomain.artificialIntelligence,
            TechnologyDomain.softwareDevelopment,
            TechnologyDomain.cybersecurity,
            TechnologyDomain.cloudComputing,
            TechnologyDomain.dataScience,
            TechnologyDomain.robotics,
            TechnologyDomain.emergingTechnology,
          ]),
        );
      },
    );
  });
}
