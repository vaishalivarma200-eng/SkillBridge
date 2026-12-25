import '../generated/protocol.dart';

/// Raw technology update payload returned by future external source adapters
/// (e.g., RSS/Atom feeds, official documentation changelogs, research APIs).
///
/// Kept intentionally decoupled from Serverpod database persistence.
class RawTechnologyUpdate {
  final String title;
  final String summary;
  final String content;
  final String sourceName;
  final String sourceUrl;
  final DateTime? publishedAt;
  final DateTime discoveredAt;
  final TechnologyDomain technologyDomain;
  final List<String> tags;

  const RawTechnologyUpdate({
    required this.title,
    required this.summary,
    required this.content,
    required this.sourceName,
    required this.sourceUrl,
    this.publishedAt,
    required this.discoveredAt,
    required this.technologyDomain,
    this.tags = const [],
  });
}

/// Architectural boundary for future external source integrations.
///
/// Implementations will fetch raw records from verified external sources
/// without coupling collection logic to database storage or AI analysis.
/// No concrete network adapters or background jobs are implemented in Phase 3.
abstract interface class TechnologySourceAdapter {
  /// Stable identifier for the external source (e.g., `arxiv_cs_ai`).
  String get sourceId;

  /// Human-readable attribution name for the source.
  String get sourceName;

  /// Fetches updates published or discovered after [since], if provided.
  Future<List<RawTechnologyUpdate>> fetchUpdates({DateTime? since});
}
