import 'dart:io';

import 'feed_http_client.dart';

/// Result returned by [ArticleContentExtractor.extractFromUrl].
class ArticleExtractionResult {
  final String text;
  final String? metaDescription;
  final int paragraphCount;
  final bool isSubstantialFullText;

  const ArticleExtractionResult({
    required this.text,
    this.metaDescription,
    required this.paragraphCount,
    required this.isSubstantialFullText,
  });
}

/// Safely fetches an article's `http`/`https` page (when permitted by the source)
/// and extracts clean, non-boilerplate readable paragraphs without inventing
/// missing content.
class ArticleContentExtractor {
  final FeedFetcher fetcher;

  const ArticleContentExtractor({
    this.fetcher = const FeedFetcher(
      timeout: Duration(seconds: 8),
      maxResponseBytes: 1024 * 1024,
      maxRetries: 0,
    ),
  });

  static final RegExp _noiseBlockPattern = RegExp(
    r'<(script|style|noscript|svg|nav|header|footer|aside|form|iframe)\b[^>]*>[\s\S]*?</\1>',
    caseSensitive: false,
  );
  static final RegExp _articlePattern = RegExp(
    r'<article\b[^>]*>([\s\S]*?)</article>',
    caseSensitive: false,
  );
  static final RegExp _mainPattern = RegExp(
    r'<main\b[^>]*>([\s\S]*?)</main>',
    caseSensitive: false,
  );
  static final RegExp _paragraphPattern = RegExp(
    r'<(p|h2|h3|li)\b[^>]*>([\s\S]*?)</\1>',
    caseSensitive: false,
  );
  static final RegExp _metaPattern = RegExp(
    r'<meta\b[^>]*?(?:name|property)\s*=\s*["\x27](?:description|og:description|twitter:description)["\x27][^>]*?>',
    caseSensitive: false,
  );
  static final RegExp _contentAttrPattern = RegExp(
    r'content\s*=\s*"([^"]*)"|content\s*=\s*\x27([^\x27]*)\x27',
    caseSensitive: false,
  );
  static final RegExp _tagPattern = RegExp(r'<[^>]+>');
  static final RegExp _whitespacePattern = RegExp(r'\s+');

  /// Fetches and extracts readable text from [rawUrl]. Returns `null` if the
  /// URL is unsafe, blocked, timed out, or yields no readable text.
  Future<ArticleExtractionResult?> extractFromUrl(String rawUrl) async {
    final uri = Uri.tryParse(rawUrl.trim());
    if (uri == null ||
        (uri.scheme != 'http' && uri.scheme != 'https') ||
        uri.host.isEmpty ||
        _isPrivateOrLoopbackHost(uri.host)) {
      return null;
    }

    try {
      final html = await fetcher.fetchText(uri);
      return extractFromHtml(html);
    } on HttpException {
      return null;
    } on FormatException {
      return null;
    } catch (_) {
      return null;
    }
  }

  /// Pure HTML extraction entry point exposed for offline unit testing.
  static ArticleExtractionResult? extractFromHtml(String html) {
    if (html.trim().isEmpty) return null;

    final metaDesc = _extractMetaDescription(html);
    final strippedNoise = html.replaceAll(_noiseBlockPattern, ' ');

    final scope =
        _articlePattern.firstMatch(strippedNoise)?.group(1) ??
        _mainPattern.firstMatch(strippedNoise)?.group(1) ??
        strippedNoise;

    final paragraphs = <String>[];
    final seen = <String>{};

    for (final m in _paragraphPattern.allMatches(scope)) {
      final raw = m.group(2) ?? '';
      final cleaned = _cleanSegment(raw);
      if (cleaned == null) continue;
      // Skip ultra-short UI nav scraps like "Share", "Menu", "Subscribe".
      if (cleaned.length < 36) continue;
      if (_looksLikeBoilerplate(cleaned)) continue;
      final norm = cleaned.toLowerCase();
      if (seen.add(norm)) {
        paragraphs.add(cleaned);
        if (paragraphs.length >= 28) break;
      }
    }

    var combined = paragraphs.join('\n\n');
    if (combined.isEmpty && metaDesc != null && metaDesc.length >= 40) {
      combined = metaDesc;
    }
    if (combined.isEmpty) return null;

    if (combined.length > 6000) {
      combined = '${combined.substring(0, 5997).trimRight()}…';
    }

    final isSubstantial = combined.length >= 380 && paragraphs.length >= 2;
    return ArticleExtractionResult(
      text: combined,
      metaDescription: metaDesc,
      paragraphCount: paragraphs.length,
      isSubstantialFullText: isSubstantial,
    );
  }

  static String? _extractMetaDescription(String html) {
    for (final m in _metaPattern.allMatches(html)) {
      final tag = m.group(0) ?? '';
      final contentMatch = _contentAttrPattern.firstMatch(tag);
      final raw = contentMatch?.group(1) ?? contentMatch?.group(2);
      final cleaned = _cleanSegment(raw);
      if (cleaned != null && cleaned.length >= 30) {
        return cleaned;
      }
    }
    return null;
  }

  static String? _cleanSegment(String? raw) {
    if (raw == null) return null;
    final text = _decodeEntities(
      raw.replaceAll(_tagPattern, ' '),
    ).replaceAll(_whitespacePattern, ' ').trim();
    return text.isEmpty ? null : text;
  }

  static bool _looksLikeBoilerplate(String text) {
    final lower = text.toLowerCase();
    return lower.contains('accept all cookies') ||
        lower.contains('cookie policy') ||
        lower.contains('privacy policy') ||
        lower.contains('subscribe to our newsletter') ||
        lower.contains('all rights reserved') ||
        lower.startsWith('copyright ©');
  }

  static bool _isPrivateOrLoopbackHost(String host) {
    final lower = host.toLowerCase();
    if (lower == 'localhost' ||
        lower == '127.0.0.1' ||
        lower == '::1' ||
        lower == '0.0.0.0' ||
        lower.endsWith('.local')) {
      return true;
    }
    final ipv4 = RegExp(
      r'^(\d{1,3})\.(\d{1,3})\.(\d{1,3})\.(\d{1,3})$',
    ).firstMatch(lower);
    if (ipv4 != null) {
      final a = int.parse(ipv4.group(1)!);
      final b = int.parse(ipv4.group(2)!);
      if (a == 10 ||
          a == 127 ||
          (a == 172 && b >= 16 && b <= 31) ||
          (a == 192 && b == 168) ||
          (a == 169 && b == 254)) {
        return true;
      }
    }
    return false;
  }

  static String _decodeEntities(String input) {
    return input
        .replaceAll('&nbsp;', ' ')
        .replaceAll('&amp;', '&')
        .replaceAll('&lt;', '<')
        .replaceAll('&gt;', '>')
        .replaceAll('&quot;', '"')
        .replaceAll('&#39;', "'")
        .replaceAll('&apos;', "'")
        .replaceAll('&mdash;', '—')
        .replaceAll('&ndash;', '–')
        .replaceAll('&rsquo;', '’')
        .replaceAll('&lsquo;', '‘')
        .replaceAll('&rdquo;', '”')
        .replaceAll('&ldquo;', '“')
        .replaceAllMapped(RegExp(r'&#(\d+);'), (m) {
          final code = int.tryParse(m.group(1)!);
          return (code != null && code > 0 && code <= 0x10FFFF)
              ? String.fromCharCode(code)
              : m.group(0)!;
        })
        .replaceAllMapped(RegExp(r'&#x([0-9a-fA-F]+);'), (m) {
          final code = int.tryParse(m.group(1)!, radix: 16);
          return (code != null && code > 0 && code <= 0x10FFFF)
              ? String.fromCharCode(code)
              : m.group(0)!;
        });
  }
}
