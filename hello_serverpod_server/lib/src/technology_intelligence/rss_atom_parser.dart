import '../generated/protocol.dart';
import 'technology_source_adapter.dart';

/// Dependency-free parser for public RSS 2.0 and Atom 1.0 feeds.
///
/// Strictly preserves actual publication dates (`pubDate`, `published`,
/// `updated`, `dc:date`). Never substitutes retrieval time for `publishedAt` —
/// missing or unparseable dates remain `null`.
class RssAtomParser {
  const RssAtomParser._();

  static final RegExp _itemPattern = RegExp(
    r'<item(?:\s[^>]*)?>([\s\S]*?)</item>',
    caseSensitive: false,
  );
  static final RegExp _entryPattern = RegExp(
    r'<entry(?:\s[^>]*)?>([\s\S]*?)</entry>',
    caseSensitive: false,
  );
  static final RegExp _cdataPattern = RegExp(
    r'<!\[CDATA\[([\s\S]*?)\]\]>',
    caseSensitive: false,
  );
  static final RegExp _htmlTagPattern = RegExp(r'<[^>]*>');
  static final RegExp _whitespacePattern = RegExp(r'\s+');
  static final RegExp _atomLinkPattern = RegExp(
    r'<link\b([^>]*)/?>',
    caseSensitive: false,
  );
  static final RegExp _hrefAttrPattern = RegExp(
    r'href\s*=\s*"([^"]+)"|'
    "href\\s*=\\s*'([^']+)'",
    caseSensitive: false,
  );
  static final RegExp _relAttrPattern = RegExp(
    r'rel\s*=\s*"([^"]+)"|'
    "rel\\s*=\\s*'([^']+)'",
    caseSensitive: false,
  );
  static final RegExp _categoryPattern = RegExp(
    r'<category(?:\s+term\s*=\s*"([^"]+)"[^>]*|[^>]*)>([\s\S]*?)</category>|<category[^>]*term\s*=\s*"([^"]+)"[^>]*/>',
    caseSensitive: false,
  );

  static const Map<String, int> _months = <String, int>{
    'jan': 1,
    'feb': 2,
    'mar': 3,
    'apr': 4,
    'may': 5,
    'jun': 6,
    'jul': 7,
    'aug': 8,
    'sep': 9,
    'oct': 10,
    'nov': 11,
    'dec': 12,
  };

  /// Parses an RSS 2.0 or Atom 1.0 XML string into validated
  /// [RawTechnologyUpdate] records. Throws [FormatException] if the document
  /// does not look like RSS or Atom XML.
  static List<RawTechnologyUpdate> parse({
    required String xml,
    required String sourceName,
    required TechnologyDomain technologyDomain,
    required DateTime discoveredAtUtc,
    int maxItems = 10,
  }) {
    final trimmed = xml.trim();
    final isRss =
        trimmed.contains(RegExp(r'<rss[\s>]', caseSensitive: false)) ||
        trimmed.contains(RegExp(r'<channel[\s>]', caseSensitive: false)) ||
        trimmed.contains(RegExp(r'<item[\s>]', caseSensitive: false));
    final isAtom =
        trimmed.contains(RegExp(r'<feed[\s>]', caseSensitive: false)) ||
        trimmed.contains(RegExp(r'<entry[\s>]', caseSensitive: false));

    if (!isRss && !isAtom) {
      throw const FormatException('Document is not a valid RSS or Atom feed.');
    }

    final blocks = isAtom && _entryPattern.hasMatch(trimmed)
        ? _entryPattern.allMatches(trimmed)
        : _itemPattern.allMatches(trimmed);

    final results = <RawTechnologyUpdate>[];
    for (final match in blocks) {
      if (results.length >= maxItems) break;
      final block = match.group(1) ?? '';

      final title = _cleanText(_extractTag(block, 'title'), maxLen: 195);
      final link = _extractLink(block, isAtom: isAtom);
      if (title == null || link == null) continue;

      final uri = Uri.tryParse(link);
      if (uri == null ||
          (uri.scheme != 'http' && uri.scheme != 'https') ||
          uri.host.isEmpty) {
        continue;
      }

      final rawSummary =
          _extractTag(block, 'description') ??
          _extractTag(block, 'summary') ??
          _extractTag(block, 'content:encoded') ??
          _extractTag(block, 'content');
      final rawContent =
          _extractTag(block, 'content:encoded') ??
          _extractTag(block, 'content') ??
          rawSummary;

      final summary =
          _cleanText(rawSummary, maxLen: 950) ??
          'Published by $sourceName. Open the original source link to read the full update.';
      final content = _cleanText(rawContent, maxLen: 4000) ?? summary;

      final rawDate =
          _extractTag(block, 'pubDate') ??
          _extractTag(block, 'published') ??
          _extractTag(block, 'dc:date') ??
          _extractTag(block, 'updated');
      final publishedAt = parseFeedDate(rawDate);

      final tags = _extractTags(block, technologyDomain);

      results.add(
        RawTechnologyUpdate(
          title: title,
          summary: summary,
          content: content,
          sourceName: sourceName,
          sourceUrl: link,
          publishedAt: publishedAt,
          discoveredAt: discoveredAtUtc,
          technologyDomain: technologyDomain,
          tags: tags,
        ),
      );
    }

    return results;
  }

  /// Parses ISO-8601 (Atom) and RFC-822 / RFC-1123 (RSS) timestamps into UTC.
  /// Returns `null` when missing or invalid (never falls back to `DateTime.now()`).
  static DateTime? parseFeedDate(String? raw) {
    if (raw == null) return null;
    final cleaned = _stripCdataAndEntities(raw).trim();
    if (cleaned.isEmpty) return null;

    // 1. ISO-8601 (e.g. 2026-12-24T10:15:00Z, 2026-12-24)
    final iso = DateTime.tryParse(cleaned);
    if (iso != null) return iso.toUtc();

    // 2. RFC-822 / RFC-1123 (e.g. "Thu, 24 Dec 2026 10:15:00 GMT" or "+0000")
    final rfc = RegExp(
      r'^(?:[A-Za-z]{3},\s+)?(\d{1,2})\s+([A-Za-z]{3,})\s+(\d{4})\s+(\d{2}):(\d{2})(?::(\d{2}))?(?:\s+(GMT|UTC|Z|EST|EDT|CST|CDT|MST|MDT|PST|PDT|[+-]\d{4}))?$',
      caseSensitive: false,
    ).firstMatch(cleaned);
    if (rfc != null) {
      final day = int.tryParse(rfc.group(1)!);
      final monthKey = rfc.group(2)!.toLowerCase();
      final month = monthKey.length >= 3
          ? _months[monthKey.substring(0, 3)]
          : null;
      final year = int.tryParse(rfc.group(3)!);
      final hour = int.tryParse(rfc.group(4)!);
      final minute = int.tryParse(rfc.group(5)!);
      final second = int.tryParse(rfc.group(6) ?? '0');
      if (day == null ||
          month == null ||
          year == null ||
          hour == null ||
          minute == null ||
          second == null ||
          day < 1 ||
          day > 31 ||
          hour > 23 ||
          minute > 59 ||
          second > 59) {
        return null;
      }

      var dt = DateTime.utc(year, month, day, hour, minute, second);
      if (dt.month != month || dt.day != day) return null;

      final tz = (rfc.group(7) ?? 'UTC').toUpperCase();
      final offsetMinutes = _tzOffsetMinutes(tz);
      if (offsetMinutes != 0) {
        dt = dt.subtract(Duration(minutes: offsetMinutes));
      }
      return dt;
    }

    return null;
  }

  static int _tzOffsetMinutes(String tz) {
    switch (tz) {
      case 'GMT':
      case 'UTC':
      case 'Z':
        return 0;
      case 'EDT':
        return -240;
      case 'EST':
      case 'CDT':
        return -300;
      case 'CST':
      case 'MDT':
        return -360;
      case 'MST':
      case 'PDT':
        return -420;
      case 'PST':
        return -480;
    }
    if (RegExp(r'^[+-]\d{4}$').hasMatch(tz)) {
      final sign = tz.startsWith('-') ? -1 : 1;
      final h = int.parse(tz.substring(1, 3));
      final m = int.parse(tz.substring(3, 5));
      return sign * (h * 60 + m);
    }
    return 0;
  }

  static String? _extractTag(String block, String tag) {
    final pattern = RegExp(
      '<$tag(?:\\s[^>]*)?>([\\s\\S]*?)</$tag>',
      caseSensitive: false,
    );
    final m = pattern.firstMatch(block);
    return m?.group(1);
  }

  static String? _extractLink(String block, {required bool isAtom}) {
    // Atom `<link rel="alternate" href="..." />`
    String? fallback;
    for (final m in _atomLinkPattern.allMatches(block)) {
      final attrs = m.group(1) ?? '';
      final hrefMatch = _hrefAttrPattern.firstMatch(attrs);
      final href = hrefMatch?.group(1) ?? hrefMatch?.group(2);
      if (href == null || href.trim().isEmpty) continue;
      final relMatch = _relAttrPattern.firstMatch(attrs);
      final rel = (relMatch?.group(1) ?? relMatch?.group(2) ?? '')
          .toLowerCase();
      if (rel == 'alternate' || (isAtom && rel.isEmpty)) {
        return _decodeEntities(href.trim());
      }
      fallback ??= _decodeEntities(href.trim());
    }

    // RSS `<link>https://...</link>`
    final textLink = _extractTag(block, 'link');
    if (textLink != null) {
      final cleaned = _stripCdataAndEntities(textLink).trim();
      if (cleaned.startsWith('http://') || cleaned.startsWith('https://')) {
        return cleaned;
      }
    }

    // Fallback `<guid isPermaLink="true">` if URL
    final guid = _extractTag(block, 'guid');
    if (guid != null) {
      final cleaned = _stripCdataAndEntities(guid).trim();
      if (cleaned.startsWith('http://') || cleaned.startsWith('https://')) {
        return cleaned;
      }
    }

    return fallback;
  }

  static List<String> _extractTags(String block, TechnologyDomain domain) {
    final seen = <String>{};
    final out = <String>[];
    for (final m in _categoryPattern.allMatches(block)) {
      final raw = m.group(1) ?? m.group(2) ?? m.group(3);
      final cleaned = _cleanText(raw, maxLen: 40);
      if (cleaned != null && seen.add(cleaned.toLowerCase())) {
        out.add(cleaned);
        if (out.length >= 6) break;
      }
    }
    if (out.isEmpty) {
      out.add(domain.name);
    }
    return out;
  }

  static String? _cleanText(String? raw, {required int maxLen}) {
    if (raw == null) return null;
    final stripped = _stripCdataAndEntities(raw)
        .replaceAll(_htmlTagPattern, ' ')
        .replaceAll(_whitespacePattern, ' ')
        .trim();
    if (stripped.isEmpty) return null;
    if (stripped.length <= maxLen) return stripped;
    return '${stripped.substring(0, maxLen - 1).trimRight()}…';
  }

  static String _stripCdataAndEntities(String input) {
    final unwrapped = input.replaceAllMapped(
      _cdataPattern,
      (m) => m.group(1) ?? '',
    );
    return _decodeEntities(unwrapped);
  }

  static String _decodeEntities(String input) {
    return input
        .replaceAll('&amp;', '&')
        .replaceAll('&lt;', '<')
        .replaceAll('&gt;', '>')
        .replaceAll('&quot;', '"')
        .replaceAll('&#39;', "'")
        .replaceAll('&apos;', "'")
        .replaceAll('&nbsp;', ' ')
        .replaceAllMapped(RegExp(r'&#(\d+);'), (m) {
          final code = int.tryParse(m.group(1)!);
          if (code == null || code < 32 || code > 1114111) return ' ';
          return String.fromCharCode(code);
        })
        .replaceAllMapped(RegExp(r'&#x([0-9A-Fa-f]+);'), (m) {
          final code = int.tryParse(m.group(1)!, radix: 16);
          if (code == null || code < 32 || code > 1114111) return ' ';
          return String.fromCharCode(code);
        });
  }
}
