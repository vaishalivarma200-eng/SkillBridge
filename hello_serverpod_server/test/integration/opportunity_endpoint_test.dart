import 'package:hello_serverpod_server/src/generated/protocol.dart';
import 'package:serverpod/serverpod.dart';
import 'package:test/test.dart';

import 'test_tools/serverpod_test_tools.dart';

TestSessionBuilder _authenticated(TestSessionBuilder base, UuidValue userId) {
  return base.copyWith(
    authentication: AuthenticationOverride.authenticationInfo(
      userId.toString(),
      <Scope>{},
    ),
  );
}

void main() {
  withServerpod('Given Opportunity endpoint', (sessionBuilder, endpoints) {
    final userA = UuidValue.fromString('11111111-1111-4111-8111-111111111111');
    final userB = UuidValue.fromString('22222222-2222-4222-8222-222222222222');

    test('rejects unauthenticated requests', () async {
      await expectLater(
        () => endpoints.opportunity.getOpportunities(sessionBuilder),
        throwsA(isA<ServerpodUnauthenticatedException>()),
      );
    });

    test(
      'validates URLs, dates, duplicates, and cross-user isolation',
      () async {
        final sessionA = _authenticated(sessionBuilder, userA);
        final sessionB = _authenticated(sessionBuilder, userB);

        // Chronological date validation.
        await expectLater(
          () => endpoints.opportunity.createOpportunity(
            sessionA,
            title: 'Invalid Date Hackathon',
            organization: 'Test Org',
            description: 'End before start.',
            opportunityKind: OpportunityKind.hackathon,
            technologyDomain: TechnologyDomain.artificialIntelligence,
            sourceName: 'Official Site',
            sourceUrl: 'https://example.com/hack/dates',
            eventStartDate: DateTime.utc(2027, 5, 10),
            eventEndDate: DateTime.utc(2027, 5, 8),
          ),
          throwsA(
            isA<SkillBridgeException>()
                .having((e) => e.code, 'code', 'validation_error')
                .having((e) => e.field, 'field', 'eventEndDate'),
          ),
        );

        final created = await endpoints.opportunity.createOpportunity(
          sessionA,
          title: 'Open Systems Fellowship',
          organization: 'Systems Collective',
          description: 'Remote applied systems fellowship.',
          opportunityKind: OpportunityKind.fellowship,
          technologyDomain: TechnologyDomain.softwareDevelopment,
          sourceName: 'Official Portal',
          sourceUrl: 'https://EXAMPLE.com/fellowship/?utm_source=feed#apply',
          applicationDeadline: DateTime.utc(2027, 2, 1),
          eligibilityCriteria: [
            'Must be currently enrolled in university',
            'Advanced distributed systems background',
          ],
          requiredSkills: ['Dart', 'Rust'],
        );
        expect(created.verificationStatus, EvidenceStatus.sourceProvided);
        expect(
          created.normalizedSourceUrl,
          'https://example.com/fellowship',
        );

        // Duplicate canonical URL for same user rejected.
        await expectLater(
          () => endpoints.opportunity.createOpportunity(
            sessionA,
            title: 'Duplicate Fellowship',
            organization: 'Systems Collective',
            description: 'Duplicate URL.',
            opportunityKind: OpportunityKind.fellowship,
            technologyDomain: TechnologyDomain.softwareDevelopment,
            sourceName: 'Official Portal',
            sourceUrl: 'https://example.com/fellowship?ref=twitter',
          ),
          throwsA(
            isA<SkillBridgeException>().having(
              (e) => e.code,
              'code',
              'duplicate_source_url',
            ),
          ),
        );

        // User B cannot read or delete User A's opportunity.
        await expectLater(
          () => endpoints.opportunity.getOpportunityById(sessionB, created.id!),
          throwsA(
            isA<SkillBridgeException>().having(
              (e) => e.code,
              'code',
              'opportunity_not_found',
            ),
          ),
        );
      },
    );

    test(
      'distinguishes missing eligibility checks from unmet eligibility notes',
      () async {
        final sessionA = _authenticated(sessionBuilder, userA);

        await endpoints.profile.createOrGetProfile(
          sessionA,
          displayName: 'Maya Rao',
          experienceLevel: ExperienceLevel.beginner,
          preferredTechDomains: ['software development'],
        );
        await endpoints.skill.addSkill(
          sessionA,
          skillName: 'Dart',
          technologyCategory: 'Software Development',
          proficiencyDescription: 'Builds Serverpod backend services.',
        );

        final opp = await endpoints.opportunity.createOpportunity(
          sessionA,
          title: 'Systems Fellowship',
          organization: 'Open Systems',
          description: 'Applied systems mentorship.',
          opportunityKind: OpportunityKind.fellowship,
          technologyDomain: TechnologyDomain.softwareDevelopment,
          sourceName: 'Official Site',
          sourceUrl: 'https://example.com/open-systems/fellowship',
          eligibilityCriteria: [
            'Currently enrolled student',
            'Advanced systems experience preferred',
          ],
          requiredSkills: ['Dart', 'Rust'],
        );

        final assessment = await endpoints.opportunity
            .assessOpportunityAlignment(sessionA, opp.id!);

        expect(assessment.selfReportedMatches, ['Dart']);
        expect(assessment.evidencedMatches, isEmpty);
        expect(assessment.missingRequiredSkills, ['Rust']);
        expect(assessment.unmetEligibilityNotes, isNotEmpty);
        expect(assessment.missingEligibilityChecks, isNotEmpty);
      },
    );
  });
}
