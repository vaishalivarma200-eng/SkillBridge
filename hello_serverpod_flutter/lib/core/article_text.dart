/// Pure-Dart display helper that prevents duplicate opening paragraphs when an
/// RSS/Atom article's `summary` and `content` match or overlap, while always
/// preserving the complete original text and any genuinely distinct details.
class ArticleDisplayText {
  final String primary;
  final String? secondary;

  const ArticleDisplayText({
    required this.primary,
    this.secondary,
  });
}

/// Resolves non-duplicated display sections from raw [summary] and [content]
/// without mutating stored source records.
ArticleDisplayText resolveArticleDisplayText({
  required String summary,
  required String content,
}) {
  final cleanSummary = summary.trim();
  final cleanContent = content.trim();

  if (cleanContent.isEmpty) {
    return ArticleDisplayText(primary: cleanSummary);
  }
  if (cleanSummary.isEmpty) {
    return ArticleDisplayText(primary: cleanContent);
  }

  final normSummary = _normalizeForCompare(cleanSummary);
  final normContent = _normalizeForCompare(cleanContent);

  // Exact match after whitespace/punctuation normalization.
  if (normSummary == normContent) {
    return ArticleDisplayText(primary: cleanSummary);
  }

  // Summary is a truncated excerpt (e.g. ending in `…` or `...`) or exact
  // opening prefix of the fuller `content` — render only the full original
  // article so zero words are lost and the opening never repeats.
  final summaryStem = _stripTrailingEllipsis(normSummary);
  if (summaryStem.isNotEmpty && normContent.startsWith(summaryStem)) {
    return ArticleDisplayText(primary: cleanContent);
  }

  // Conversely, if `content` is merely a shorter prefix of `summary`, keep
  // only the fuller `summary`.
  final contentStem = _stripTrailingEllipsis(normContent);
  if (contentStem.isNotEmpty && normSummary.startsWith(contentStem)) {
    return ArticleDisplayText(primary: cleanSummary);
  }

  // Paragraph-level overlap check: drop only leading paragraphs in `content`
  // whose normalized text already appears verbatim inside `summary`.
  final paragraphs = cleanContent
      .split(RegExp(r'\r?\n\s*\r?\n'))
      .map((p) => p.trim())
      .where((p) => p.isNotEmpty)
      .toList();

  if (paragraphs.length > 1) {
    var firstUnique = 0;
    while (firstUnique < paragraphs.length) {
      final normParagraph = _normalizeForCompare(paragraphs[firstUnique]);
      final isDuplicate =
          normParagraph.isNotEmpty &&
          (normSummary == normParagraph ||
              normSummary.startsWith(normParagraph) ||
              normParagraph.startsWith(summaryStem) &&
                  summaryStem.length >= 40);
      if (isDuplicate) {
        firstUnique++;
      } else {
        break;
      }
    }
    if (firstUnique >= paragraphs.length) {
      return ArticleDisplayText(primary: cleanSummary);
    }
    if (firstUnique > 0) {
      return ArticleDisplayText(
        primary: cleanSummary,
        secondary: paragraphs.sublist(firstUnique).join('\n\n'),
      );
    }
  }

  // Genuinely distinct summary and content — preserve both completely.
  return ArticleDisplayText(
    primary: cleanSummary,
    secondary: cleanContent,
  );
}

String _normalizeForCompare(String raw) {
  return raw
      .toLowerCase()
      .replaceAll('\u00A0', ' ')
      .replaceAll(RegExp(r'\s+'), ' ')
      .replaceAllMapped(RegExp(r'\s+([.,!?;:])'), (m) => m[1]!)
      .trim();
}

String _stripTrailingEllipsis(String normalized) {
  return normalized.replaceFirst(RegExp(r'(\.{2,}|…)+$'), '').trim();
}
