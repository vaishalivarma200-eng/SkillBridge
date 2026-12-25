import '../generated/protocol.dart';

/// Raw opportunity record returned by future external opportunity collectors.
/// Kept completely decoupled from database storage and matching logic.
class RawOpportunity {
  final String title;
  final String organization;
  final String description;
  final OpportunityKind opportunityKind;
  final TechnologyDomain technologyDomain;
  final String sourceName;
  final String sourceUrl;
  final DateTime? applicationDeadline;
  final DateTime? eventStartDate;
  final DateTime? eventEndDate;
  final List<String> eligibilityCriteria;
  final List<String> requiredSkills;
  final String? locationMode;

  const RawOpportunity({
    required this.title,
    required this.organization,
    required this.description,
    required this.opportunityKind,
    required this.technologyDomain,
    required this.sourceName,
    required this.sourceUrl,
    this.applicationDeadline,
    this.eventStartDate,
    this.eventEndDate,
    this.eligibilityCriteria = const [],
    this.requiredSkills = const [],
    this.locationMode,
  });
}

/// Future-only external data-source boundary for opportunity ingestion.
/// No concrete scrapers, API integrations, or background jobs in Phase 7.
abstract interface class OpportunitySourceAdapter {
  String get sourceId;
  String get sourceName;

  Future<List<RawOpportunity>> fetchOpportunities({DateTime? since});
}
