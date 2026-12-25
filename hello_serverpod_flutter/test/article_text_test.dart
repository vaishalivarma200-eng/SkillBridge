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
}
