import 'package:hello_serverpod_server/src/technology_intelligence/article_extractor.dart';
import 'package:test/test.dart';

void main() {
  group('ArticleContentExtractor', () {
    test('extracts paragraphs inside <article> while stripping noise', () {
      const html = '''
        <html>
          <head>
            <meta name="description" content="Summary meta fallback." />
            <script>console.log("ignore me");</script>
          </head>
          <body>
            <nav><a href="/">Home</a><a href="/pricing">Pricing</a></nav>
            <article>
              <h1>How Small Teams Ship Reliable Backends</h1>
              <p>Teams are replacing brittle cron scripts with typed job queues and structured observability across staging environments.</p>
              <p>We use cookies to improve your experience. Accept all cookies.</p>
              <p>In production benchmarks, reducing payload size &amp; removing duplicate polling cut latency by 38% across peak hours.</p>
            </article>
            <footer>Copyright 2026</footer>
          </body>
        </html>
      ''';

      final result = ArticleContentExtractor.extractFromHtml(html);
      expect(result, isNotNull);
      expect(result!.text, contains('typed job queues'));
      expect(result.text, contains('payload size & removing'));
      expect(result.text, isNot(contains('console.log')));
      expect(result.text, isNot(contains('Accept all cookies')));
      expect(result.text, isNot(contains('Copyright 2026')));
      expect(result.paragraphCount, equals(2));
    });

    test(
      'falls back to meta description when no readable paragraphs exist',
      () {
        const html = '''
        <html>
          <head>
            <meta property="og:description" content="A concise official summary explaining how vector indexes handle incremental updates." />
          </head>
          <body>
            <div class="paywall">Subscribe to continue reading.</div>
          </body>
        </html>
      ''';

        final result = ArticleContentExtractor.extractFromHtml(html);
        expect(result, isNotNull);
        expect(
          result!.metaDescription,
          contains('vector indexes handle incremental updates'),
        );
        expect(result.isSubstantialFullText, isFalse);
      },
    );

    test(
      'blocks private, loopback, and non-HTTP URLs without network I/O',
      () async {
        const extractor = ArticleContentExtractor();
        expect(
          await extractor.extractFromUrl('http://127.0.0.1/internal'),
          isNull,
        );
        expect(
          await extractor.extractFromUrl('http://localhost:8080/admin'),
          isNull,
        );
        expect(
          await extractor.extractFromUrl('ftp://example.com/file.html'),
          isNull,
        );
      },
    );
  });
}
