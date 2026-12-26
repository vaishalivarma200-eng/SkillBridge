/// Pure-Dart display helper that prevents duplicate opening paragraphs when an
/// RSS/Atom article's `summary` and `content` match or overlap, detects how
/// much real article text is available (full extract vs excerpt vs headline),
/// and parses structured Gemini or article-specific beginner explanations.
class ArticleDisplayText {
  final String primary;
  final String? secondary;

  const ArticleDisplayText({
    required this.primary,
    this.secondary,
  });
}

enum ArticleCoverageLevel {
  headlineOnly,
  shortExcerpt,
  fullExtract,
}

class ArticleIntelligenceBreakdown {
  final String? aiSummary;
  final String? whyItMatters;
  final String whoShouldCare;
  final String whatToLearn;
  final String coverageNote;
  final ArticleCoverageLevel coverageLevel;
  final bool isAiGenerated;

  const ArticleIntelligenceBreakdown({
    this.aiSummary,
    this.whyItMatters,
    required this.whoShouldCare,
    required this.whatToLearn,
    required this.coverageNote,
    required this.coverageLevel,
    required this.isAiGenerated,
  });
}

/// Detects whether an update holds a substantial article extract, a short RSS
/// excerpt, or only a headline + boilerplate pointer.
ArticleCoverageLevel detectArticleCoverage({
  required String title,
  required String summary,
  required String content,
}) {
  final s = summary.trim();
  final c = content.trim();
  final combined = c.length >= s.length ? c : s;

  if (combined.isEmpty ||
      s.startsWith('Published by ') && c.length < 180 ||
      combined.length < 95 ||
      _normalizeForCompare(combined) == _normalizeForCompare(title)) {
    return ArticleCoverageLevel.headlineOnly;
  }
  if (combined.length < 400) {
    return ArticleCoverageLevel.shortExcerpt;
  }
  return ArticleCoverageLevel.fullExtract;
}

/// Parses structured Gemini article intelligence when present in
/// [relevanceDescription], or builds an honest, article-specific breakdown
/// grounded strictly in the retrieved [title], [summary], [content], and [tags].
ArticleIntelligenceBreakdown buildArticleIntelligence({
  required String title,
  required String summary,
  required String content,
  required String sourceName,
  required String domainLabel,
  required List<String> tags,
  String? relevanceDescription,
}) {
  final coverage = detectArticleCoverage(
    title: title,
    summary: summary,
    content: content,
  );
  final defaultCoverageNote = switch (coverage) {
    ArticleCoverageLevel.headlineOnly =>
      'Only the headline and source link were supplied by $sourceName. Full article text was not retrieved here — open the original link to read the complete piece.',
    ArticleCoverageLevel.shortExcerpt =>
      'Only a short RSS excerpt (${(content.length > summary.length ? content : summary).trim().length} characters) from $sourceName is stored right now.',
    ArticleCoverageLevel.fullExtract =>
      'Based on extracted article text retrieved from $sourceName.',
  };

  final rawRel = relevanceDescription?.trim() ?? '';
  final isAi = rawRel.startsWith('[Gemini AI summary');

  if (isAi) {
    final parsed = _parseStructuredAiText(rawRel);
    if (parsed.whoShouldCare != null && parsed.whatToLearn != null) {
      return ArticleIntelligenceBreakdown(
        aiSummary: parsed.summary,
        whyItMatters: parsed.whyItMatters,
        whoShouldCare: parsed.whoShouldCare!,
        whatToLearn: parsed.whatToLearn!,
        coverageNote: parsed.coverageNote ?? defaultCoverageNote,
        coverageLevel: coverage,
        isAiGenerated: true,
      );
    }
  }

  final fallback = _deriveSpecificFallback(
    title: title,
    summary: summary,
    content: content,
    sourceName: sourceName,
    domainLabel: domainLabel,
    tags: tags,
    coverage: coverage,
  );

  return ArticleIntelligenceBreakdown(
    aiSummary: isAi ? rawRel : null,
    whyItMatters: rawRel.isNotEmpty && !isAi ? rawRel : fallback.whyItMatters,
    whoShouldCare: fallback.whoShouldCare,
    whatToLearn: fallback.whatToLearn,
    coverageNote: defaultCoverageNote,
    coverageLevel: coverage,
    isAiGenerated: isAi,
  );
}

({
  String? summary,
  String? whyItMatters,
  String? whoShouldCare,
  String? whatToLearn,
  String? coverageNote,
})
_parseStructuredAiText(String raw) {
  final lines = raw.split('\n');
  final bodyBuffer = StringBuffer();
  String? why;
  String? who;
  String? learn;
  String? coverage;
  var section = 'summary';

  for (final rawLine in lines) {
    final line = rawLine.trim();
    if (line.startsWith('[Gemini AI summary')) continue;
    if (line.startsWith('Why it matters:')) {
      section = 'why';
      why = line.substring('Why it matters:'.length).trim();
    } else if (line.startsWith('Who should care:')) {
      section = 'who';
      who = line.substring('Who should care:'.length).trim();
    } else if (line.startsWith('What you can learn:')) {
      section = 'learn';
      learn = line.substring('What you can learn:'.length).trim();
    } else if (line.startsWith('Source coverage:')) {
      section = 'coverage';
      coverage = line.substring('Source coverage:'.length).trim();
    } else if (line.isNotEmpty) {
      switch (section) {
        case 'why':
          why = '${why ?? ''} $line'.trim();
        case 'who':
          who = '${who ?? ''} $line'.trim();
        case 'learn':
          learn = '${learn ?? ''} $line'.trim();
        case 'coverage':
          coverage = '${coverage ?? ''} $line'.trim();
        default:
          if (bodyBuffer.isNotEmpty) bodyBuffer.write(' ');
          bodyBuffer.write(line);
      }
    }
  }

  final s = bodyBuffer.toString().trim();
  return (
    summary: s.isEmpty ? null : s,
    whyItMatters: (why == null || why.isEmpty) ? null : why,
    whoShouldCare: (who == null || who.isEmpty) ? null : who,
    whatToLearn: (learn == null || learn.isEmpty) ? null : learn,
    coverageNote: (coverage == null || coverage.isEmpty) ? null : coverage,
  );
}

({String? whyItMatters, String whoShouldCare, String whatToLearn})
_deriveSpecificFallback({
  required String title,
  required String summary,
  required String content,
  required String sourceName,
  required String domainLabel,
  required List<String> tags,
  required ArticleCoverageLevel coverage,
}) {
  final corpus = '$title $summary $content'.toLowerCase();
  final formattedTags = tags
      .map(_humanizeTag)
      .where((t) => t.isNotEmpty)
      .toList();
  final focusKeywords = _extractDistinctTitleKeywords(title, formattedTags);
  final topicText = focusKeywords.isNotEmpty
      ? focusKeywords.take(3).join(', ')
      : domainLabel;

  final whoParts = <String>[];
  if (_containsAny(corpus, const [
    'cve',
    'advisory',
    'vulnerability',
    'patch',
    'breach',
    'security',
  ])) {
    whoParts.add(
      'Developers, IT admins, and security learners responsible for patching or hardening systems against "$title"',
    );
  } else if (_containsAny(corpus, const [
    'paper',
    'arxiv',
    'theorem',
    'empirical',
    'benchmark',
    'ablation',
    'dataset',
  ])) {
    whoParts.add(
      'Students and ML practitioners evaluating research methods around $topicText',
    );
  } else if (_containsAny(corpus, const [
    'sdk',
    'release',
    'api',
    'version',
    'framework',
    'cli',
    'github',
    'developer',
  ])) {
    whoParts.add(
      'App and backend builders using $topicText workflows featured by $sourceName',
    );
  } else if (_containsAny(corpus, const [
    'aws',
    'cloud',
    'kubernetes',
    'serverless',
    'region',
    'container',
    'iam',
  ])) {
    whoParts.add(
      'Cloud engineers and beginners deploying services related to $topicText',
    );
  } else if (_containsAny(corpus, const [
    'robot',
    'hardware',
    'actuator',
    'sensor',
    'autonomous',
  ])) {
    whoParts.add(
      'Robotics builders and embedded learners exploring $topicText',
    );
  } else {
    whoParts.add(
      'Learners and builders tracking $sourceName updates on $topicText',
    );
  }

  final learnSuffix = coverage == ArticleCoverageLevel.headlineOnly
      ? ' Because only the headline was provided by the feed, read the original $sourceName article or run "Fetch Full Article & Explain" first.'
      : '';

  final whatToLearn = formattedTags.isNotEmpty
      ? 'Look up the concepts behind $topicText (${formattedTags.take(3).join(', ')}) as covered in "$title", and note how $sourceName frames its practical use.$learnSuffix'
      : 'Study the core terms in "$title" ($topicText) from $sourceName and note one small experiment you could build in your roadmap.$learnSuffix';

  String? why;
  if (coverage != ArticleCoverageLevel.headlineOnly) {
    final firstSentence = _firstMeaningfulSentence(
      content.length > summary.length ? content : summary,
    );
    if (firstSentence != null &&
        _normalizeForCompare(firstSentence) != _normalizeForCompare(title)) {
      why = 'Key signal from $sourceName: $firstSentence';
    }
  }

  return (
    whyItMatters: why,
    whoShouldCare: whoParts.join(' '),
    whatToLearn: whatToLearn,
  );
}

String _humanizeTag(String raw) {
  final cleaned = raw.trim();
  if (cleaned.isEmpty) return '';
  return switch (cleaned) {
    'artificialIntelligence' => 'AI',
    'softwareDevelopment' => 'software development',
    'cloudComputing' => 'cloud computing',
    'dataScience' => 'data science',
    'emergingTechnology' => 'emerging technology',
    _ => cleaned,
  };
}

List<String> _extractDistinctTitleKeywords(String title, List<String> tags) {
  const stopWords = <String>{
    'the',
    'and',
    'for',
    'with',
    'from',
    'into',
    'your',
    'that',
    'this',
    'what',
    'how',
    'why',
    'new',
    'announcing',
    'introducing',
    'now',
    'using',
    'over',
    'more',
  };
  final results = <String>[];
  final seen = <String>{};
  for (final tag in tags) {
    final clean = tag.trim();
    if (clean.length >= 2 && seen.add(clean.toLowerCase())) {
      results.add(clean);
    }
  }
  for (final raw in title.split(RegExp(r'[^A-Za-z0-9.+#-]+'))) {
    final clean = raw.trim();
    if (clean.length >= 4 &&
        !stopWords.contains(clean.toLowerCase()) &&
        seen.add(clean.toLowerCase())) {
      results.add(clean);
      if (results.length >= 5) break;
    }
  }
  return results;
}

bool _containsAny(String corpus, List<String> needles) {
  for (final n in needles) {
    if (corpus.contains(n)) return true;
  }
  return false;
}

String? _firstMeaningfulSentence(String text) {
  final cleaned = text.replaceAll(RegExp(r'\s+'), ' ').trim();
  if (cleaned.length < 24) return null;
  final m = RegExp(r'^(.{25,220}?[.!?])(?:\s|$)').firstMatch(cleaned);
  return m?.group(1)?.trim();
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
