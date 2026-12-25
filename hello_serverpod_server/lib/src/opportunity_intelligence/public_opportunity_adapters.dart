import 'dart:convert';

import '../generated/protocol.dart';
import '../technology_intelligence/feed_http_client.dart';
import '../technology_intelligence/rss_atom_parser.dart';
import 'opportunity_source_adapter.dart';

/// Parses human-readable Devpost submission date ranges like
/// `"Nov 11, 2026 - Jan 11, 2027"` or `"Jan 05 - 08, 2027"` into UTC
/// `(start, deadline)`. Returns `(null, null)` when ambiguous or missing.
({DateTime? start, DateTime? end}) parseDevpostDateRange(String? raw) {
  if (raw == null || raw.trim().isEmpty) return (start: null, end: null);
  const months = <String, int>{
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

  final text = raw.trim();
  // Case 1: "Nov 11, 2026 - Jan 11, 2027"
  final full = RegExp(
    r'^([A-Za-z]{3,9})\s+(\d{1,2}),?\s+(\d{4})\s*-\s*([A-Za-z]{3,9})\s+(\d{1,2}),?\s+(\d{4})$',
  ).firstMatch(text);
  if (full != null) {
    final m1 = months[full.group(1)!.substring(0, 3).toLowerCase()];
    final d1 = int.tryParse(full.group(2)!);
    final y1 = int.tryParse(full.group(3)!);
    final m2 = months[full.group(4)!.substring(0, 3).toLowerCase()];
    final d2 = int.tryParse(full.group(5)!);
    final y2 = int.tryParse(full.group(6)!);
    if (m1 != null &&
        d1 != null &&
        y1 != null &&
        m2 != null &&
        d2 != null &&
        y2 != null) {
      return (
        start: DateTime.utc(y1, m1, d1),
        end: DateTime.utc(y2, m2, d2, 23, 59),
      );
    }
  }

  // Case 2: "Jan 05 - Jan 12, 2027"
  final sameYear = RegExp(
    r'^([A-Za-z]{3,9})\s+(\d{1,2})\s*-\s*([A-Za-z]{3,9})\s+(\d{1,2}),?\s+(\d{4})$',
  ).firstMatch(text);
  if (sameYear != null) {
    final m1 = months[sameYear.group(1)!.substring(0, 3).toLowerCase()];
    final d1 = int.tryParse(sameYear.group(2)!);
    final m2 = months[sameYear.group(3)!.substring(0, 3).toLowerCase()];
    final d2 = int.tryParse(sameYear.group(4)!);
    final y = int.tryParse(sameYear.group(5)!);
    if (m1 != null && d1 != null && m2 != null && d2 != null && y != null) {
      return (
        start: DateTime.utc(y, m1, d1),
        end: DateTime.utc(y, m2, d2, 23, 59),
      );
    }
  }

  // Case 3: "Jan 05 - 08, 2027"
  final sameMonth = RegExp(
    r'^([A-Za-z]{3,9})\s+(\d{1,2})\s*-\s*(\d{1,2}),?\s+(\d{4})$',
  ).firstMatch(text);
  if (sameMonth != null) {
    final m = months[sameMonth.group(1)!.substring(0, 3).toLowerCase()];
    final d1 = int.tryParse(sameMonth.group(2)!);
    final d2 = int.tryParse(sameMonth.group(3)!);
    final y = int.tryParse(sameMonth.group(4)!);
    if (m != null && d1 != null && d2 != null && y != null) {
      return (
        start: DateTime.utc(y, m, d1),
        end: DateTime.utc(y, m, d2, 23, 59),
      );
    }
  }

  return (start: null, end: null);
}

TechnologyDomain _inferDomain(String text) {
  final lower = text.toLowerCase();
  if (lower.contains('security') ||
      lower.contains('cyber') ||
      lower.contains('privacy')) {
    return TechnologyDomain.cybersecurity;
  }
  if (lower.contains('robot') ||
      lower.contains('hardware') ||
      lower.contains('iot')) {
    return TechnologyDomain.robotics;
  }
  if (lower.contains('cloud') ||
      lower.contains('aws') ||
      lower.contains('kubernetes') ||
      lower.contains('devops')) {
    return TechnologyDomain.cloudComputing;
  }
  if (lower.contains('data') ||
      lower.contains('analytics') ||
      lower.contains('database')) {
    return TechnologyDomain.dataScience;
  }
  if (lower.contains('ai') ||
      lower.contains('machine learning') ||
      lower.contains('ml') ||
      lower.contains('llm') ||
      lower.contains('agentic')) {
    return TechnologyDomain.artificialIntelligence;
  }
  if (lower.contains('web') ||
      lower.contains('mobile') ||
      lower.contains('flutter') ||
      lower.contains('dart') ||
      lower.contains('android') ||
      lower.contains('software')) {
    return TechnologyDomain.softwareDevelopment;
  }
  return TechnologyDomain.emergingTechnology;
}

/// Official Devpost public JSON API adapter for open & upcoming hackathons.
class DevpostHackathonAdapter implements OpportunitySourceAdapter {
  final String statusFilter;
  final FeedFetcher fetcher;
  final int maxItems;

  const DevpostHackathonAdapter({
    this.statusFilter = 'open',
    this.fetcher = const FeedFetcher(),
    this.maxItems = 8,
  });

  @override
  String get sourceId => 'devpost_$statusFilter';

  @override
  String get sourceName => 'Devpost Hackathons ($statusFilter)';

  @override
  Future<List<RawOpportunity>> fetchOpportunities({DateTime? since}) async {
    final uri = Uri.parse(
      'https://devpost.com/api/hackathons?status[]=$statusFilter&per_page=$maxItems',
    );
    final raw = await fetcher.fetchText(uri);
    final decoded = jsonDecode(raw);
    if (decoded is! Map<String, dynamic>) {
      throw const FormatException('Unexpected Devpost JSON envelope.');
    }
    final list = decoded['hackathons'];
    if (list is! List) return const [];

    final out = <RawOpportunity>[];
    for (final entry in list.take(maxItems)) {
      if (entry is! Map<String, dynamic>) continue;
      final title = _clean(entry['title'], 175);
      final url = _clean(entry['url'], 2000);
      if (title == null || url == null || !_isHttpUrl(url)) continue;

      final org =
          _clean(entry['organization_name'], 135) ?? 'Devpost Organizer';
      final locObj = entry['displayed_location'];
      final location = locObj is Map<String, dynamic>
          ? _clean(locObj['location'], 130)
          : null;

      final dateRange = parseDevpostDateRange(
        entry['submission_period_dates'] is String
            ? entry['submission_period_dates'] as String
            : null,
      );

      final themeNames = <String>[];
      final themes = entry['themes'];
      if (themes is List) {
        for (final t in themes.take(5)) {
          if (t is Map<String, dynamic>) {
            final name = _clean(t['name'], 60);
            if (name != null) themeNames.add(name);
          }
        }
      }

      final eligibility = <String>[];
      if (entry['invite_only'] == true) {
        final inviteDesc = _clean(
          entry['eligibility_requirement_invite_only_description'],
          200,
        );
        eligibility.add(
          inviteDesc ?? 'Invite-only (verify directly on Devpost)',
        );
      } else {
        eligibility.add('Check full eligibility rules on Devpost page');
      }

      final openState = _clean(entry['open_state'], 40) ?? statusFilter;
      final descParts = <String>[
        'Hackathon hosted by $org (status: $openState).',
        if (entry['submission_period_dates'] is String)
          'Submission period: ${entry['submission_period_dates']}.',
        if (themeNames.isNotEmpty) 'Themes: ${themeNames.join(', ')}.',
        'Verify rules, prizes, and exact submission cutoff on the original Devpost link.',
      ];

      out.add(
        RawOpportunity(
          title: title,
          organization: org,
          description: descParts.join(' '),
          opportunityKind: OpportunityKind.hackathon,
          technologyDomain: _inferDomain('$title ${themeNames.join(' ')}'),
          sourceName: 'Devpost',
          sourceUrl: url,
          applicationDeadline: dateRange.end,
          eventStartDate: dateRange.start,
          eventEndDate: dateRange.end,
          eligibilityCriteria: eligibility,
          requiredSkills: themeNames,
          locationMode: location,
        ),
      );
    }
    return out;
  }
}

/// Community-maintained MIT open-source developer conference dataset
/// (`tech-conferences/conference-data`).
class ConfsTechAdapter implements OpportunitySourceAdapter {
  final String categoryFile;
  final int year;
  final TechnologyDomain defaultDomain;
  final FeedFetcher fetcher;
  final int maxItems;

  const ConfsTechAdapter({
    required this.categoryFile,
    required this.defaultDomain,
    this.year = 2027,
    this.fetcher = const FeedFetcher(),
    this.maxItems = 5,
  });

  @override
  String get sourceId => 'confs_tech_${year}_$categoryFile';

  @override
  String get sourceName => 'Confs.tech ($categoryFile $year)';

  @override
  Future<List<RawOpportunity>> fetchOpportunities({DateTime? since}) async {
    final uri = Uri.parse(
      'https://raw.githubusercontent.com/tech-conferences/conference-data/main/conferences/$year/$categoryFile.json',
    );
    final raw = await fetcher.fetchText(uri);
    final decoded = jsonDecode(raw);
    if (decoded is! List) {
      throw const FormatException('Unexpected Confs.tech JSON array.');
    }

    final out = <RawOpportunity>[];
    for (final entry in decoded) {
      if (out.length >= maxItems) break;
      if (entry is! Map<String, dynamic>) continue;
      final title = _clean(entry['name'], 175);
      final url = _clean(entry['url'], 2000);
      if (title == null || url == null || !_isHttpUrl(url)) continue;

      final startDate = _parseIsoDate(entry['startDate']);
      final endDate = _parseIsoDate(entry['endDate']);
      final cfpEndDate = _parseIsoDate(entry['cfpEndDate']);

      final isOnline = entry['online'] == true;
      final city = _clean(entry['city'], 60);
      final country = _clean(entry['country'], 60);
      final loc = isOnline
          ? (city != null ? 'Hybrid ($city)' : 'Online')
          : [city, country].whereType<String>().join(', ');

      final cfpUrl = _clean(entry['cfpUrl'], 400);
      final descParts = <String>[
        'Developer conference listed in Confs.tech ($year $categoryFile).',
        if (startDate != null)
          'Starts ${_fmtDate(startDate)}${endDate != null ? ' to ${_fmtDate(endDate)}' : ''}.',
        if (cfpEndDate != null)
          'Call for Papers deadline: ${_fmtDate(cfpEndDate)}.',
        if (cfpUrl != null && _isHttpUrl(cfpUrl)) 'CFP: $cfpUrl',
      ];

      out.add(
        RawOpportunity(
          title: title,
          organization: title,
          description: descParts.join(' '),
          opportunityKind: OpportunityKind.conference,
          technologyDomain: defaultDomain,
          sourceName: 'Confs.tech',
          sourceUrl: url,
          applicationDeadline: cfpEndDate,
          eventStartDate: startDate,
          eventEndDate:
              endDate != null &&
                  (startDate == null || !endDate.isBefore(startDate))
              ? endDate
              : startDate,
          eligibilityCriteria: const [],
          requiredSkills: [categoryFile],
          locationMode: loc.isEmpty ? null : loc,
        ),
      );
    }
    return out;
  }
}

/// Public GitHub REST Search API adapter for active open-source
/// `"good first issue"` contributions. Never invents deadlines.
class GitHubGoodFirstIssueAdapter implements OpportunitySourceAdapter {
  final String language;
  final FeedFetcher fetcher;
  final int maxItems;

  const GitHubGoodFirstIssueAdapter({
    required this.language,
    this.fetcher = const FeedFetcher(),
    this.maxItems = 5,
  });

  @override
  String get sourceId => 'github_gfi_$language';

  @override
  String get sourceName => 'GitHub Good First Issues ($language)';

  @override
  Future<List<RawOpportunity>> fetchOpportunities({DateTime? since}) async {
    final q = Uri.encodeQueryComponent(
      'label:"good first issue" state:open language:$language',
    );
    final uri = Uri.parse(
      'https://api.github.com/search/issues?q=$q&sort=updated&per_page=$maxItems',
    );
    final raw = await fetcher.fetchText(uri);
    final decoded = jsonDecode(raw);
    if (decoded is! Map<String, dynamic>) {
      throw const FormatException('Unexpected GitHub Search JSON envelope.');
    }
    final items = decoded['items'];
    if (items is! List) return const [];

    final out = <RawOpportunity>[];
    for (final entry in items.take(maxItems)) {
      if (entry is! Map<String, dynamic>) continue;
      final title = _clean(entry['title'], 175);
      final url = _clean(entry['html_url'], 2000);
      if (title == null || url == null || !_isHttpUrl(url)) continue;

      final repoUrl = _clean(entry['repository_url'], 400) ?? '';
      final repoName = repoUrl.contains('/repos/')
          ? repoUrl.split('/repos/').last
          : 'GitHub Open Source';

      final labels = <String>[];
      final rawLabels = entry['labels'];
      if (rawLabels is List) {
        for (final l in rawLabels.take(5)) {
          if (l is Map<String, dynamic>) {
            final name = _clean(l['name'], 40);
            if (name != null) labels.add(name);
          }
        }
      }
      final skills = <String>[language, ...labels.take(3)];

      out.add(
        RawOpportunity(
          title: title,
          organization: repoName,
          description:
              'Open-source contributor issue in $repoName (language: $language). No fixed deadline listed; verify issue status on GitHub before contributing.',
          opportunityKind: OpportunityKind.openSourceProgram,
          technologyDomain: _inferDomain(
            '$language $title ${labels.join(' ')}',
          ),
          sourceName: 'GitHub Open Source',
          sourceUrl: url,
          applicationDeadline: null,
          eligibilityCriteria: const [],
          requiredSkills: skills,
          locationMode: 'Remote / Open Source',
        ),
      );
    }
    return out;
  }
}

/// Remotive public remote-jobs API adapter strictly filtered for internships,
/// fellowships, entry-level, or graduate roles (never mislabels senior roles).
class RemotiveInternshipAdapter implements OpportunitySourceAdapter {
  final FeedFetcher fetcher;
  final int maxItems;

  const RemotiveInternshipAdapter({
    this.fetcher = const FeedFetcher(),
    this.maxItems = 8,
  });

  static final RegExp _internPattern = RegExp(
    r'\b(intern|internship|fellowship|apprentice|graduate|trainee|junior)\b',
    caseSensitive: false,
  );

  @override
  String get sourceId => 'remotive_internships';

  @override
  String get sourceName => 'Remotive (Intern/Junior Software)';

  @override
  Future<List<RawOpportunity>> fetchOpportunities({DateTime? since}) async {
    final uri = Uri.parse(
      'https://remotive.com/api/remote-jobs?category=software-dev&limit=25',
    );
    final raw = await fetcher.fetchText(uri);
    final decoded = jsonDecode(raw);
    if (decoded is! Map<String, dynamic>) {
      throw const FormatException('Unexpected Remotive JSON envelope.');
    }
    final jobs = decoded['jobs'];
    if (jobs is! List) return const [];

    final out = <RawOpportunity>[];
    for (final entry in jobs) {
      if (out.length >= maxItems) break;
      if (entry is! Map<String, dynamic>) continue;
      final title = _clean(entry['title'], 175);
      final jobType = _clean(entry['job_type'], 60) ?? '';
      if (title == null) continue;
      if (!_internPattern.hasMatch(title) &&
          !_internPattern.hasMatch(jobType)) {
        continue;
      }

      final url = _clean(entry['url'], 2000);
      if (url == null || !_isHttpUrl(url)) continue;
      final company = _clean(entry['company_name'], 135) ?? 'Remotive Employer';
      final loc = _clean(entry['candidate_required_location'], 130) ?? 'Remote';
      final pub = _parseIsoDate(entry['publication_date']);

      final tags = <String>[];
      final rawTags = entry['tags'];
      if (rawTags is List) {
        for (final t in rawTags.take(5)) {
          final cleaned = _clean(t, 40);
          if (cleaned != null) tags.add(cleaned);
        }
      }

      out.add(
        RawOpportunity(
          title: title,
          organization: company,
          description:
              'Remote early-career role posted by $company ($jobType).${pub != null ? ' Posted ${_fmtDate(pub)}.' : ''} Confirm eligibility, location restrictions, and closing date on the original listing.',
          opportunityKind: OpportunityKind.internship,
          technologyDomain: _inferDomain('$title ${tags.join(' ')}'),
          sourceName: 'Remotive',
          sourceUrl: url,
          applicationDeadline: null,
          eligibilityCriteria: [
            if (loc.isNotEmpty) 'Location eligibility: $loc',
          ],
          requiredSkills: tags,
          locationMode: 'Remote ($loc)',
        ),
      );
    }
    return out;
  }
}

/// Official arXiv Atom API adapter surfacing recent open-access AI research
/// reading/exploration opportunities honestly (never invents deadlines).
class ArxivResearchAdapter implements OpportunitySourceAdapter {
  final FeedFetcher fetcher;
  final int maxItems;

  const ArxivResearchAdapter({
    this.fetcher = const FeedFetcher(),
    this.maxItems = 5,
  });

  @override
  String get sourceId => 'arxiv_cs_ai_research';

  @override
  String get sourceName => 'arXiv AI Research (cs.AI)';

  @override
  Future<List<RawOpportunity>> fetchOpportunities({DateTime? since}) async {
    final uri = Uri.parse(
      'https://export.arxiv.org/api/query?search_query=cat:cs.AI&sortBy=submittedDate&sortOrder=descending&max_results=$maxItems',
    );
    final xml = await fetcher.fetchText(uri);
    final parsed = RssAtomParser.parse(
      xml: xml,
      sourceName: 'arXiv (cs.AI)',
      technologyDomain: TechnologyDomain.artificialIntelligence,
      discoveredAtUtc: DateTime.now().toUtc(),
      maxItems: maxItems,
    );
    return parsed
        .map(
          (item) => RawOpportunity(
            title: item.title,
            organization: 'arXiv (cs.AI)',
            description: item.summary,
            opportunityKind: OpportunityKind.other,
            technologyDomain: TechnologyDomain.artificialIntelligence,
            sourceName: 'arXiv Research',
            sourceUrl: item.sourceUrl,
            applicationDeadline: null,
            eventStartDate: item.publishedAt,
            eligibilityCriteria: const [],
            requiredSkills: item.tags,
            locationMode: 'Online / Open Access',
          ),
        )
        .toList();
  }
}

class PublicOpportunityCatalog {
  const PublicOpportunityCatalog._();

  static List<OpportunitySourceAdapter> createAdapters({
    FeedFetcher fetcher = const FeedFetcher(),
  }) {
    return <OpportunitySourceAdapter>[
      DevpostHackathonAdapter(
        statusFilter: 'open',
        fetcher: fetcher,
        maxItems: 6,
      ),
      DevpostHackathonAdapter(
        statusFilter: 'upcoming',
        fetcher: fetcher,
        maxItems: 4,
      ),
      ConfsTechAdapter(
        categoryFile: 'general',
        defaultDomain: TechnologyDomain.softwareDevelopment,
        fetcher: fetcher,
        maxItems: 4,
      ),
      ConfsTechAdapter(
        categoryFile: 'data',
        defaultDomain: TechnologyDomain.dataScience,
        fetcher: fetcher,
        maxItems: 4,
      ),
      ConfsTechAdapter(
        categoryFile: 'security',
        defaultDomain: TechnologyDomain.cybersecurity,
        fetcher: fetcher,
        maxItems: 3,
      ),
      GitHubGoodFirstIssueAdapter(
        language: 'dart',
        fetcher: fetcher,
        maxItems: 4,
      ),
      RemotiveInternshipAdapter(fetcher: fetcher, maxItems: 5),
      ArxivResearchAdapter(fetcher: fetcher, maxItems: 4),
    ];
  }
}

String? _clean(Object? raw, int maxLen) {
  if (raw is! String) return null;
  final trimmed = raw.replaceAll(RegExp(r'\s+'), ' ').trim();
  if (trimmed.isEmpty) return null;
  if (trimmed.length <= maxLen) return trimmed;
  return '${trimmed.substring(0, maxLen - 1).trimRight()}…';
}

bool _isHttpUrl(String raw) {
  final uri = Uri.tryParse(raw);
  return uri != null &&
      (uri.scheme == 'http' || uri.scheme == 'https') &&
      uri.host.isNotEmpty;
}

DateTime? _parseIsoDate(Object? raw) {
  if (raw is! String) return null;
  final trimmed = raw.trim();
  if (RegExp(r'^\d{4}-\d{2}-\d{2}$').hasMatch(trimmed)) {
    final y = int.tryParse(trimmed.substring(0, 4));
    final m = int.tryParse(trimmed.substring(5, 7));
    final d = int.tryParse(trimmed.substring(8, 10));
    if (y != null && m != null && d != null) {
      return DateTime.utc(y, m, d);
    }
  }
  final dt = DateTime.tryParse(trimmed);
  return dt?.toUtc();
}

String _fmtDate(DateTime dt) {
  final m = dt.month.toString().padLeft(2, '0');
  final d = dt.day.toString().padLeft(2, '0');
  return '${dt.year}-$m-$d';
}
