import 'dart:convert';
import 'dart:io';

import 'package:hello_serverpod_server/src/generated/protocol.dart';
import 'package:hello_serverpod_server/src/opportunity_intelligence/public_opportunity_adapters.dart';
import 'package:hello_serverpod_server/src/technology_intelligence/feed_http_client.dart';
import 'package:hello_serverpod_server/src/technology_intelligence/technology_url_utils.dart';
import 'package:test/test.dart';

class _MockTransport implements FeedHttpTransport {
  final Future<FeedHttpResponse> Function(Uri uri) handler;

  _MockTransport(this.handler);

  @override
  Future<FeedHttpResponse> getFeed({
    required Uri uri,
    required Duration timeout,
    required int maxResponseBytes,
  }) => handler(uri);
}

void main() {
  group('parseDevpostDateRange', () {
    test('parses cross-year, same-year, and same-month ranges', () {
      final cross = parseDevpostDateRange('Nov 11, 2026 - Jan 11, 2027');
      expect(cross.start, DateTime.utc(2026, 11, 11));
      expect(cross.end, DateTime.utc(2027, 1, 11, 23, 59));

      final sameMonth = parseDevpostDateRange('Feb 05 - 09, 2027');
      expect(sameMonth.start, DateTime.utc(2027, 2, 5));
      expect(sameMonth.end, DateTime.utc(2027, 2, 9, 23, 59));

      final invalid = parseDevpostDateRange('TBD');
      expect(invalid.start, isNull);
      expect(invalid.end, isNull);
    });
  });

  group('Public opportunity adapters', () {
    test(
      'DevpostHackathonAdapter parses real fields without inventing eligibility',
      () async {
        final fetcher = FeedFetcher(
          transport: _MockTransport(
            (_) async => FeedHttpResponse(
              statusCode: 200,
              body: jsonEncode({
                'hackathons': [
                  {
                    'title': 'Agentic Web Challenge',
                    'organization_name': 'ExampleOrg',
                    'url': 'https://agentic.devpost.com/?utm_source=feed',
                    'displayed_location': {'location': 'Online'},
                    'open_state': 'open',
                    'submission_period_dates': 'Nov 11, 2026 - Jan 11, 2027',
                    'themes': [
                      {'name': 'Machine Learning/AI'},
                    ],
                    'invite_only': false,
                  },
                ],
              }),
            ),
          ),
        );
        final items = await DevpostHackathonAdapter(
          fetcher: fetcher,
        ).fetchOpportunities();
        expect(items, hasLength(1));
        expect(items.first.opportunityKind, OpportunityKind.hackathon);
        expect(
          items.first.technologyDomain,
          TechnologyDomain.artificialIntelligence,
        );
        expect(items.first.locationMode, 'Online');
        expect(
          items.first.applicationDeadline,
          DateTime.utc(2027, 1, 11, 23, 59),
        );
        final norm = TechnologyUrlUtils.validateAndNormalize(
          items.first.sourceUrl,
        );
        expect(norm.normalizedUrl, 'https://agentic.devpost.com/');
      },
    );

    test(
      'ConfsTechAdapter preserves CFP deadline and online/hybrid location',
      () async {
        final fetcher = FeedFetcher(
          transport: _MockTransport(
            (_) async => FeedHttpResponse(
              statusCode: 200,
              body: jsonEncode([
                {
                  'name': 'M365 Con',
                  'url': 'https://m365con.net',
                  'startDate': '2027-01-11',
                  'endDate': '2027-01-21',
                  'online': true,
                  'cfpEndDate': '2026-12-31',
                },
              ]),
            ),
          ),
        );
        final items = await ConfsTechAdapter(
          categoryFile: 'general',
          defaultDomain: TechnologyDomain.softwareDevelopment,
          fetcher: fetcher,
        ).fetchOpportunities();
        expect(items, hasLength(1));
        expect(items.first.opportunityKind, OpportunityKind.conference);
        expect(items.first.locationMode, 'Online');
        expect(items.first.applicationDeadline, DateTime.utc(2026, 12, 31));
        expect(items.first.eventStartDate, DateTime.utc(2027, 1, 11));
      },
    );

    test(
      'GitHubGoodFirstIssueAdapter extracts repo owner and keeps deadline null',
      () async {
        final fetcher = FeedFetcher(
          transport: _MockTransport(
            (_) async => FeedHttpResponse(
              statusCode: 200,
              body: jsonEncode({
                'items': [
                  {
                    'title': 'Add docs test',
                    'html_url': 'https://github.com/org/repo/issues/12',
                    'repository_url': 'https://api.github.com/repos/org/repo',
                    'labels': [
                      {'name': 'good first issue'},
                    ],
                  },
                ],
              }),
            ),
          ),
        );
        final items = await GitHubGoodFirstIssueAdapter(
          language: 'dart',
          fetcher: fetcher,
        ).fetchOpportunities();
        expect(items, hasLength(1));
        expect(items.first.organization, 'org/repo');
        expect(items.first.applicationDeadline, isNull);
        expect(items.first.opportunityKind, OpportunityKind.openSourceProgram);
      },
    );

    test(
      'RemotiveInternshipAdapter strictly excludes senior full-time roles',
      () async {
        final fetcher = FeedFetcher(
          transport: _MockTransport(
            (_) async => FeedHttpResponse(
              statusCode: 200,
              body: jsonEncode({
                'jobs': [
                  {
                    'title': 'Senior React Engineer',
                    'company_name': 'BigCo',
                    'url': 'https://remotive.com/jobs/1',
                    'job_type': 'full_time',
                    'candidate_required_location': 'Worldwide',
                  },
                  {
                    'title': 'Software Engineering Intern',
                    'company_name': 'StartupCo',
                    'url': 'https://remotive.com/jobs/2',
                    'job_type': 'internship',
                    'candidate_required_location': 'Worldwide',
                  },
                ],
              }),
            ),
          ),
        );
        final items = await RemotiveInternshipAdapter(
          fetcher: fetcher,
        ).fetchOpportunities();
        expect(items, hasLength(1));
        expect(items.first.title, 'Software Engineering Intern');
        expect(items.first.applicationDeadline, isNull);
      },
    );

    test(
      'propagates HTTP error cleanly without returning fake records',
      () async {
        final fetcher = FeedFetcher(
          transport: _MockTransport(
            (_) async =>
                const FeedHttpResponse(statusCode: 404, body: 'missing'),
          ),
          maxRetries: 0,
        );
        await expectLater(
          () => DevpostHackathonAdapter(fetcher: fetcher).fetchOpportunities(),
          throwsA(isA<HttpException>()),
        );
      },
    );
  });
}
