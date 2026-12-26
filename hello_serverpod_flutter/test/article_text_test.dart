import 'package:flutter_test/flutter_test.dart';
import 'package:hello_serverpod/core/article_text.dart';

void main() {
  group('resolveArticleDisplayText', () {
    test(
      'deduplicates exact match ignoring whitespace and punctuation spacing',
      () {
        final result = resolveArticleDisplayText(
          summary: 'OpenAI is opening an office in Toronto.',
          content: '  OpenAI   is opening an office in Toronto .  ',
        );
        expect(
          result.primary,
          equals('OpenAI is opening an office in Toronto.'),
        );
        expect(result.secondary, isNull);
      },
    );

    test('renders full content once when summary is truncated with ellipsis', () {
      final result = resolveArticleDisplayText(
        summary:
            'Humanoid robots are shifting toward wheeled bases for predictable e…',
        content:
            'Humanoid robots are shifting toward wheeled bases for predictable environments like factories and warehouses. Battery life and safety improve significantly.',
      );
      expect(result.secondary, isNull);
      expect(
        result.primary,
        contains('environments like factories and warehouses'),
      );
      expect(result.primary, contains('Battery life and safety'));
    });

    test(
      'shows full article once when content starts with full summary paragraph',
      () {
        const opening =
            'MIT Technology Review released the underlying surveillance dataset for public research.';
        const followUp =
            'Researchers can now inspect coordinates, timestamps, and incident notes directly.';
        final result = resolveArticleDisplayText(
          summary: opening,
          content: '$opening\n\n$followUp',
        );
        expect(result.primary, equals('$opening\n\n$followUp'));
        expect(result.secondary, isNull);
      },
    );

    test(
      'drops only duplicated leading paragraph when summary has distinct note',
      () {
        const opening =
            'MIT Technology Review released the underlying surveillance dataset for public research.';
        const summaryWithExtra = '$opening Read the full methodology below.';
        const followUp =
            'Researchers can now inspect coordinates, timestamps, and incident notes directly.';
        final result = resolveArticleDisplayText(
          summary: summaryWithExtra,
          content: '$opening\n\n$followUp',
        );
        expect(result.primary, equals(summaryWithExtra));
        expect(result.secondary, equals(followUp));
      },
    );

    test('preserves both summary and content when genuinely distinct', () {
      const summary = 'Short executive takeaway about Dart 4 performance.';
      const content =
          'Benchmarks show lower allocation rates in the compiler pipeline.';
      final result = resolveArticleDisplayText(
        summary: summary,
        content: content,
      );
      expect(result.primary, equals(summary));
      expect(result.secondary, equals(content));
    });

    test('handles empty content or summary cleanly', () {
      expect(
        resolveArticleDisplayText(summary: 'Only summary', content: '').primary,
        equals('Only summary'),
      );
      expect(
        resolveArticleDisplayText(summary: '', content: 'Only content').primary,
        equals('Only content'),
      );
    });
  });

  group('buildArticleIntelligence', () {
    test(
      'detects headlineOnly coverage when only short pointer is present',
      () {
        expect(
          detectArticleCoverage(
            title: 'New WebGPU Draft Spec',
            summary: 'Published by W3C.',
            content: '',
          ),
          equals(ArticleCoverageLevel.headlineOnly),
        );
      },
    );

    test('parses structured Gemini sections faithfully', () {
      const geminiOutput =
          '[Gemini AI summary (gemini-2.5-flash)]\n\n'
          'Summary: Dart 3.10 introduces faster JSON decoding in web builds.\n'
          'Why it matters: Web apps loading large feeds see quicker startup times.\n'
          'Who should care: Flutter Web developers handling JSON payloads.\n'
          'What you can learn: Try profiling jsonDecode vs streaming parsers.\n'
          'Coverage note: Generated from extracted article text.';

      final breakdown = buildArticleIntelligence(
        title: 'Dart 3.10 Web JSON Improvements',
        summary: 'Short summary.',
        content: 'Full article body with more than 400 characters ' * 12,
        sourceName: 'Dart Blog',
        domainLabel: 'Software Development',
        tags: const ['dart', 'flutter'],
        relevanceDescription: geminiOutput,
      );

      expect(breakdown.isAiGenerated, isTrue);
      expect(breakdown.coverageLevel, equals(ArticleCoverageLevel.fullExtract));
      expect(breakdown.aiSummary, contains('faster JSON decoding'));
      expect(breakdown.whoShouldCare, contains('Flutter Web developers'));
      expect(breakdown.whatToLearn, contains('streaming parsers'));
    });

    test('produces article-specific non-identical fallback explanations', () {
      final roboticsBreakdown = buildArticleIntelligence(
        title: 'Open-Source Warehouse Gripper Kinematics Release',
        summary:
            'Published by Robotics Weekly on compliant tendon-driven grippers for fragile warehouse sorting.',
        content:
            'Compliant tendon-driven grippers reduce crush damage in automated warehouse picking lines.',
        sourceName: 'Robotics Weekly',
        domainLabel: 'Robotics',
        tags: const ['kinematics', 'actuators'],
      );
      final securityBreakdown = buildArticleIntelligence(
        title: 'Post-Quantum TLS Handshake Overhead Study',
        summary:
            'Cloudflare published latency benchmarks for ML-KEM hybrid key exchange in production proxies.',
        content:
            'Hybrid key exchange benchmarks show packet fragmentation risks on legacy middleboxes.',
        sourceName: 'Security Dispatch',
        domainLabel: 'Cybersecurity',
        tags: const ['tls', 'cryptography'],
      );

      expect(
        roboticsBreakdown.whoShouldCare,
        isNot(equals(securityBreakdown.whoShouldCare)),
      );
      expect(
        roboticsBreakdown.whatToLearn,
        isNot(equals(securityBreakdown.whatToLearn)),
      );
      expect(
        roboticsBreakdown.coverageLevel,
        equals(ArticleCoverageLevel.headlineOnly),
      );
    });
  });
}
