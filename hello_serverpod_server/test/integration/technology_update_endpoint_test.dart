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
  withServerpod('Given TechnologyUpdate endpoint', (
    sessionBuilder,
    endpoints,
  ) {
    final userA = UuidValue.fromString('11111111-1111-4111-8111-111111111111');
    final userB = UuidValue.fromString('22222222-2222-4222-8222-222222222222');

    test('rejects unauthenticated requests', () async {
      await expectLater(
        () => endpoints.technologyUpdate.getTechnologyUpdates(sessionBuilder),
        throwsA(isA<ServerpodUnauthenticatedException>()),
      );
    });

    test('validates required fields and source URLs', () async {
      final sessionA = _authenticated(sessionBuilder, userA);

      await expectLater(
        () => endpoints.technologyUpdate.createTechnologyUpdate(
          sessionA,
          title: '   ',
          summary: 'Summary',
          content: 'Content body',
          sourceName: 'Official Docs',
          sourceUrl: 'https://example.com/release',
          technologyDomain: TechnologyDomain.softwareDevelopment,
        ),
        throwsA(
          isA<SkillBridgeException>()
              .having((e) => e.code, 'code', 'validation_error')
              .having((e) => e.field, 'field', 'title'),
        ),
      );

      await expectLater(
        () => endpoints.technologyUpdate.createTechnologyUpdate(
          sessionA,
          title: 'Valid title',
          summary: 'Summary',
          content: 'Content body',
          sourceName: 'Official Docs',
          sourceUrl: 'ftp://example.com/not-http',
          technologyDomain: TechnologyDomain.cloudComputing,
        ),
        throwsA(
          isA<SkillBridgeException>()
              .having((e) => e.code, 'code', 'validation_error')
              .having((e) => e.field, 'field', 'sourceUrl'),
        ),
      );
    });

    test('blocks client assignment of EvidenceStatus.verified', () async {
      final sessionA = _authenticated(sessionBuilder, userA);

      await expectLater(
        () => endpoints.technologyUpdate.createTechnologyUpdate(
          sessionA,
          title: 'Security Advisory',
          summary: 'Important patch released.',
          content: 'Details of the advisory.',
          sourceName: 'Vendor Docs',
          sourceUrl: 'https://example.com/security/patch',
          technologyDomain: TechnologyDomain.cybersecurity,
          evidenceStatus: EvidenceStatus.verified,
        ),
        throwsA(
          isA<SkillBridgeException>()
              .having((e) => e.code, 'code', 'forbidden_evidence_status')
              .having((e) => e.field, 'field', 'evidenceStatus'),
        ),
      );

      final created = await endpoints.technologyUpdate.createTechnologyUpdate(
        sessionA,
        title: 'Security Advisory',
        summary: 'Important patch released.',
        content: 'Details of the advisory.',
        sourceName: 'Vendor Docs',
        sourceUrl: 'https://example.com/security/patch',
        technologyDomain: TechnologyDomain.cybersecurity,
      );
      expect(created.evidenceStatus, EvidenceStatus.sourceProvided);

      await expectLater(
        () => endpoints.technologyUpdate.updateTechnologyUpdate(
          sessionA,
          id: created.id!,
          evidenceStatus: EvidenceStatus.verified,
        ),
        throwsA(
          isA<SkillBridgeException>().having(
            (e) => e.code,
            'code',
            'forbidden_evidence_status',
          ),
        ),
      );
    });

    test(
      'prevents duplicates using normalized source URL per user',
      () async {
        final sessionA = _authenticated(sessionBuilder, userA);
        final sessionB = _authenticated(sessionBuilder, userB);

        final first = await endpoints.technologyUpdate.createTechnologyUpdate(
          sessionA,
          title: 'Release Notes',
          summary: 'New runtime release.',
          content: 'Full release summary.',
          sourceName: 'Project Blog',
          sourceUrl:
              'https://EXAMPLE.com/blog/release/?utm_source=rss&b=2&a=1#top',
          technologyDomain: TechnologyDomain.artificialIntelligence,
          tags: ['AI', 'ai', 'Runtime'],
        );
        expect(
          first.normalizedSourceUrl,
          'https://example.com/blog/release?a=1&b=2',
        );
        expect(first.tags, ['AI', 'Runtime']);

        // Same canonical URL for same user is rejected
        await expectLater(
          () => endpoints.technologyUpdate.createTechnologyUpdate(
            sessionA,
            title: 'Duplicate Release Notes',
            summary: 'Duplicate.',
            content: 'Duplicate body.',
            sourceName: 'Project Blog',
            sourceUrl: 'https://example.com/blog/release?a=1&b=2&fbclid=xyz',
            technologyDomain: TechnologyDomain.artificialIntelligence,
          ),
          throwsA(
            isA<SkillBridgeException>()
                .having((e) => e.code, 'code', 'duplicate_source_url')
                .having((e) => e.field, 'field', 'sourceUrl'),
          ),
        );

        // Another user may save the same URL independently
        final forB = await endpoints.technologyUpdate.createTechnologyUpdate(
          sessionB,
          title: 'User B Copy',
          summary: 'Independent record.',
          content: 'User B notes.',
          sourceName: 'Project Blog',
          sourceUrl: 'https://example.com/blog/release?a=1&b=2',
          technologyDomain: TechnologyDomain.artificialIntelligence,
        );
        expect(forB.authUserId, userB.toString());

        // Updating sourceUrl to collide with another record owned by user A fails
        final second = await endpoints.technologyUpdate.createTechnologyUpdate(
          sessionA,
          title: 'Other Update',
          summary: 'Different URL.',
          content: 'Body text.',
          sourceName: 'Docs',
          sourceUrl: 'https://example.com/docs/other',
          technologyDomain: TechnologyDomain.dataScience,
        );

        await expectLater(
          () => endpoints.technologyUpdate.updateTechnologyUpdate(
            sessionA,
            id: second.id!,
            sourceUrl: 'https://example.com/blog/release/?a=1&b=2',
          ),
          throwsA(
            isA<SkillBridgeException>().having(
              (e) => e.code,
              'code',
              'duplicate_source_url',
            ),
          ),
        );
      },
    );

    test(
      'filters by domain, evidence status, and searches title/summary/tags',
      () async {
        final sessionA = _authenticated(sessionBuilder, userA);

        final aiItem = await endpoints.technologyUpdate.createTechnologyUpdate(
          sessionA,
          title: 'Quantization Benchmark Study',
          summary: 'Compares Int4 and FP8 memory trade-offs.',
          content: 'Detailed benchmark notes.',
          sourceName: 'Research Archive',
          sourceUrl: 'https://example.com/research/quantization',
          technologyDomain: TechnologyDomain.artificialIntelligence,
          tags: ['quantization', 'edge'],
          evidenceStatus: EvidenceStatus.sourceProvided,
        );
        final secItem = await endpoints.technologyUpdate.createTechnologyUpdate(
          sessionA,
          title: 'Zero-Trust Guide',
          summary: 'Notes on service identity.',
          content: 'Full guide.',
          sourceName: 'Community Note',
          sourceUrl: 'https://example.com/security/zero-trust',
          technologyDomain: TechnologyDomain.cybersecurity,
          tags: ['identity'],
          evidenceStatus: EvidenceStatus.unverified,
        );

        final byDomain = await endpoints.technologyUpdate.getTechnologyUpdates(
          sessionA,
          technologyDomain: TechnologyDomain.cybersecurity,
        );
        expect(byDomain.map((e) => e.id), [secItem.id]);

        final byStatus = await endpoints.technologyUpdate.getTechnologyUpdates(
          sessionA,
          evidenceStatus: EvidenceStatus.unverified,
        );
        expect(byStatus.map((e) => e.id), [secItem.id]);

        final byTag = await endpoints.technologyUpdate.getTechnologyUpdates(
          sessionA,
          searchQuery: 'QUANTIZATION',
        );
        expect(byTag.map((e) => e.id), [aiItem.id]);

        final bySummary = await endpoints.technologyUpdate.getTechnologyUpdates(
          sessionA,
          searchQuery: 'service identity',
        );
        expect(bySummary.map((e) => e.id), [secItem.id]);
      },
    );

    test('enforces ownership isolation and handles delete safely', () async {
      final sessionA = _authenticated(sessionBuilder, userA);
      final sessionB = _authenticated(sessionBuilder, userB);

      final item = await endpoints.technologyUpdate.createTechnologyUpdate(
        sessionA,
        title: 'Robotics Update',
        summary: 'Control stack update.',
        content: 'Full content.',
        sourceName: 'Lab Notes',
        sourceUrl: 'https://example.com/robotics/control',
        technologyDomain: TechnologyDomain.robotics,
      );

      await expectLater(
        () => endpoints.technologyUpdate.getTechnologyUpdateById(
          sessionB,
          item.id!,
        ),
        throwsA(
          isA<SkillBridgeException>().having(
            (e) => e.code,
            'code',
            'technology_update_not_found',
          ),
        ),
      );
      await expectLater(
        () => endpoints.technologyUpdate.deleteTechnologyUpdate(
          sessionB,
          item.id!,
        ),
        throwsA(
          isA<SkillBridgeException>().having(
            (e) => e.code,
            'code',
            'technology_update_not_found',
          ),
        ),
      );

      final deleted = await endpoints.technologyUpdate.deleteTechnologyUpdate(
        sessionA,
        item.id!,
      );
      expect(deleted.id, item.id);
    });
  });
}
