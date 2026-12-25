import 'dart:convert';
import 'dart:typed_data';

import 'package:hello_serverpod_server/src/attachments/attachment_validation_policy.dart';
import 'package:hello_serverpod_server/src/diagnostics/diagnostics_service.dart';
import 'package:hello_serverpod_server/src/notifications/sync_notification_bridge.dart';
import 'package:hello_serverpod_server/src/shared/user_scoped_cache.dart';
import 'package:test/test.dart';

void main() {
  group('AttachmentValidationPolicy', () {
    test('sanitizes safe names and blocks traversal', () {
      expect(
        AttachmentValidationPolicy.sanitizeFileName(
          'My Project Report (v2).pdf',
        ),
        equals('My_Project_Report_v2_.pdf'),
      );
      expect(
        () => AttachmentValidationPolicy.sanitizeFileName('../secret.pdf'),
        throwsFormatException,
      );
      expect(
        () => AttachmentValidationPolicy.sanitizeFileName(r'dir\file.pdf'),
        throwsFormatException,
      );
      expect(
        () => AttachmentValidationPolicy.sanitizeFileName('.hidden.pdf'),
        throwsFormatException,
      );
    });

    test('validates extension allowlist and MIME compatibility', () {
      expect(
        AttachmentValidationPolicy.validateExtensionAndMime(
          sanitizedFileName: 'cert.pdf',
          suppliedMimeType: 'application/pdf',
        ),
        equals('application/pdf'),
      );
      expect(
        AttachmentValidationPolicy.validateExtensionAndMime(
          sanitizedFileName: 'shot.png',
          suppliedMimeType: 'application/octet-stream',
        ),
        equals('image/png'),
      );
      expect(
        () => AttachmentValidationPolicy.validateExtensionAndMime(
          sanitizedFileName: 'malware.exe',
        ),
        throwsFormatException,
      );
      expect(
        () => AttachmentValidationPolicy.validateExtensionAndMime(
          sanitizedFileName: 'script.sh',
        ),
        throwsFormatException,
      );
      expect(
        () => AttachmentValidationPolicy.validateExtensionAndMime(
          sanitizedFileName: 'fake.pdf',
          suppliedMimeType: 'image/png',
        ),
        throwsFormatException,
      );
    });

    test('enforces inline (256 KB) and direct (10 MB) size limits', () {
      AttachmentValidationPolicy.validateSizeBytes(1024, inline: true);
      AttachmentValidationPolicy.validateSizeBytes(
        AttachmentValidationPolicy.maxDirectFileSizeBytes,
        inline: false,
      );
      expect(
        () => AttachmentValidationPolicy.validateSizeBytes(0, inline: true),
        throwsFormatException,
      );
      expect(
        () => AttachmentValidationPolicy.validateSizeBytes(
          AttachmentValidationPolicy.maxInlineFileSizeBytes + 1,
          inline: true,
        ),
        throwsFormatException,
      );
      expect(
        () => AttachmentValidationPolicy.validateSizeBytes(
          AttachmentValidationPolicy.maxDirectFileSizeBytes + 1,
          inline: false,
        ),
        throwsFormatException,
      );
    });

    test('builds and enforces user-isolated storage paths', () {
      final pathA = AttachmentValidationPolicy.buildStoragePath(
        authUserId: 'user-a',
        entityTypeName: 'projectWorkspace',
        entityId: 42,
        uniqueToken: 'abc123',
        sanitizedFileName: 'design.pdf',
      );
      expect(
        pathA,
        equals('skillbridge/user-a/projectWorkspace/42/abc123_design.pdf'),
      );
      expect(
        AttachmentValidationPolicy.isStoragePathOwnedByUser(
          storagePath: pathA,
          authUserId: 'user-a',
        ),
        isTrue,
      );
      expect(
        AttachmentValidationPolicy.isStoragePathOwnedByUser(
          storagePath: pathA,
          authUserId: 'user-b',
        ),
        isFalse,
      );
      expect(
        AttachmentValidationPolicy.isStoragePathOwnedByUser(
          storagePath: 'skillbridge/user-a/../user-b/file.pdf',
          authUserId: 'user-a',
        ),
        isFalse,
      );
    });

    test('computes standard FIPS 180-4 SHA-256 digest', () {
      final digest = AttachmentValidationPolicy.sha256Hex(
        Uint8List.fromList(utf8.encode('abc')),
      );
      expect(
        digest,
        equals(
          'ba7816bf8f01cfea414140de5dae2223b00361a396177a9cb410ff61f20015ad',
        ),
      );
    });
  });

  group('UserScopedCache', () {
    test('isolates users, tracks hits/misses, and invalidates selectively', () {
      var now = DateTime.utc(2026, 12, 24, 10, 0);
      final cache = UserScopedCache<String>(
        ttl: const Duration(seconds: 60),
        maxEntries: 2,
        clock: () => now,
      );

      expect(cache.get('user-a'), isNull);
      cache.set('user-a', 'snapshot-a');
      cache.set('user-b', 'snapshot-b');

      expect(cache.get('user-a'), equals('snapshot-a'));
      expect(cache.get('user-b'), equals('snapshot-b'));

      cache.invalidate('user-a');
      expect(cache.get('user-a'), isNull);
      expect(cache.get('user-b'), equals('snapshot-b'));

      now = now.add(const Duration(seconds: 61));
      expect(cache.get('user-b'), isNull);

      final stats = cache.stats();
      expect(stats.hits, equals(3));
      expect(stats.misses, equals(3));
      expect(stats.invalidations, equals(1));
      expect(stats.entries, equals(0));
    });

    test('evicts oldest entry when maxEntries is exceeded', () {
      final cache = UserScopedCache<int>(maxEntries: 2);
      cache.set('u1', 1);
      cache.set('u2', 2);
      cache.set('u3', 3);

      expect(cache.get('u1'), isNull);
      expect(cache.get('u2'), equals(2));
      expect(cache.get('u3'), equals(3));
    });
  });

  group('FeedNotificationMatcher', () {
    test('matches domain/title/tags and falls back when terms empty', () {
      final terms = FeedNotificationMatcher.normalizeTerms([
        'Flutter',
        'Robotics',
      ]);
      expect(
        FeedNotificationMatcher.isRelevant(
          userTerms: terms,
          domainName: 'robotics',
          title: 'Wheeled robots',
        ),
        isTrue,
      );
      expect(
        FeedNotificationMatcher.isRelevant(
          userTerms: terms,
          domainName: 'artificialIntelligence',
          title: 'Building Dart & Flutter agents',
        ),
        isTrue,
      );
      expect(
        FeedNotificationMatcher.isRelevant(
          userTerms: terms,
          domainName: 'cybersecurity',
          title: 'Kernel advisory',
        ),
        isFalse,
      );
      expect(
        FeedNotificationMatcher.isRelevant(
          userTerms: const {},
          domainName: 'cybersecurity',
          title: 'Kernel advisory',
        ),
        isTrue,
      );
    });

    test('builds distinct deterministic dedup keys per user and batch', () {
      final k1 = FeedNotificationMatcher.buildSyncBatchDedupKey(
        authUserId: 'user-a',
        kind: 'tech_sync',
        itemKey: '2026-12-24-51',
      );
      final k2 = FeedNotificationMatcher.buildSyncBatchDedupKey(
        authUserId: 'user-b',
        kind: 'tech_sync',
        itemKey: '2026-12-24-51',
      );
      expect(k1, isNot(equals(k2)));
      expect(
        k1,
        equals(
          FeedNotificationMatcher.buildSyncBatchDedupKey(
            authUserId: 'user-a',
            kind: 'tech_sync',
            itemKey: '2026-12-24-51',
          ),
        ),
      );
    });
  });

  group('BackgroundJobDiagnostics', () {
    test('flags only long-running active jobs as stale', () {
      final now = DateTime.utc(2026, 12, 24, 12, 0);
      expect(
        BackgroundJobDiagnostics.isStaleRunning(
          isRunning: true,
          startedAt: now.subtract(const Duration(minutes: 10)),
          nowUtc: now,
        ),
        isFalse,
      );
      expect(
        BackgroundJobDiagnostics.isStaleRunning(
          isRunning: true,
          startedAt: now.subtract(const Duration(minutes: 31)),
          nowUtc: now,
        ),
        isTrue,
      );
      expect(
        BackgroundJobDiagnostics.isStaleRunning(
          isRunning: false,
          startedAt: now.subtract(const Duration(hours: 5)),
          nowUtc: now,
        ),
        isFalse,
      );
    });
  });
}
