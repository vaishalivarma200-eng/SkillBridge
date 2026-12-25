import 'package:hello_serverpod_server/src/shared/user_scoped_cache.dart';
import 'package:test/test.dart';

void main() {
  group('Phase 19 scaling invariants', () {
    test(
      'UserScopedCache never leaks across interleaved multi-user mutations',
      () {
        var now = DateTime.utc(2026, 12, 25, 9, 0);
        final cache = UserScopedCache<Map<String, int>>(
          ttl: const Duration(seconds: 60),
          maxEntries: 100,
          clock: () => now,
        );

        cache.set('user-1', {'goals': 2, 'unread': 5});
        cache.set('user-2', {'goals': 9, 'unread': 0});

        // Mutating user-1 invalidates ONLY user-1.
        cache.invalidate('user-1');
        expect(cache.get('user-1'), isNull);
        expect(cache.get('user-2'), equals({'goals': 9, 'unread': 0}));

        // Empty authUserId is ignored safely (never collides with another user).
        cache.set('   ', {'goals': 999});
        expect(cache.get('   '), isNull);
        expect(cache.get('user-2'), equals({'goals': 9, 'unread': 0}));

        // Advance clock past TTL -> user-2 expires cleanly.
        now = now.add(const Duration(minutes: 2));
        expect(cache.get('user-2'), isNull);

        final stats = cache.stats();
        expect(stats.hits, equals(2));
        expect(stats.invalidations, equals(1));
      },
    );

    test('UserScopedCache re-inserts and refreshes expiry on overwrite', () {
      var now = DateTime.utc(2026, 12, 25, 9, 0);
      final cache = UserScopedCache<String>(
        ttl: const Duration(seconds: 60),
        clock: () => now,
      );

      cache.set('user-a', 'v1');
      now = now.add(const Duration(seconds: 40));
      cache.set('user-a', 'v2');
      now = now.add(const Duration(seconds: 40));
      expect(cache.get('user-a'), equals('v2'));
    });
  });
}
