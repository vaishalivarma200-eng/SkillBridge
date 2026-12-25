/// Strictly user-isolated in-memory TTL cache for expensive per-user read
/// snapshots (such as consolidated dashboard contexts).
///
/// Security invariant:
/// - Every cache entry is keyed exclusively by the server-derived `authUserId`.
/// - Cross-user reads are structurally impossible because callers must pass
///   their authenticated user ID.
class UserScopedCache<T> {
  final Duration ttl;
  final int maxEntries;
  final DateTime Function() _clock;

  final Map<String, _CacheEntry<T>> _entries = <String, _CacheEntry<T>>{};
  int _hits = 0;
  int _misses = 0;
  int _invalidations = 0;

  UserScopedCache({
    this.ttl = const Duration(seconds: 60),
    this.maxEntries = 500,
    DateTime Function()? clock,
  }) : _clock = clock ?? (() => DateTime.now().toUtc());

  /// Returns the cached value for [authUserId] if present and unexpired.
  T? get(String authUserId) {
    final key = authUserId.trim();
    if (key.isEmpty) return null;
    final entry = _entries[key];
    if (entry == null) {
      _misses++;
      return null;
    }
    if (!_clock().isBefore(entry.expiresAt)) {
      _entries.remove(key);
      _misses++;
      return null;
    }
    _hits++;
    return entry.value;
  }

  /// Stores [value] exclusively under [authUserId].
  void set(String authUserId, T value) {
    final key = authUserId.trim();
    if (key.isEmpty) return;

    // Evict expired entries first, then oldest entry if still at capacity.
    if (_entries.length >= maxEntries && !_entries.containsKey(key)) {
      _evictExpired();
      if (_entries.length >= maxEntries) {
        final oldestKey = _entries.keys.first;
        _entries.remove(oldestKey);
      }
    }

    _entries.remove(key);
    _entries[key] = _CacheEntry<T>(
      value: value,
      expiresAt: _clock().add(ttl),
    );
  }

  /// Invalidates the cached entry for [authUserId] only.
  void invalidate(String authUserId) {
    final key = authUserId.trim();
    if (key.isEmpty) return;
    if (_entries.remove(key) != null) {
      _invalidations++;
    }
  }

  /// Clears all cached entries (for tests or server maintenance).
  void clear() {
    _invalidations += _entries.length;
    _entries.clear();
  }

  /// Safe, non-PII diagnostic snapshot of cache efficiency.
  ({int entries, int hits, int misses, int invalidations}) stats() {
    _evictExpired();
    return (
      entries: _entries.length,
      hits: _hits,
      misses: _misses,
      invalidations: _invalidations,
    );
  }

  void _evictExpired() {
    final now = _clock();
    _entries.removeWhere((_, entry) => !now.isBefore(entry.expiresAt));
  }
}

final class _CacheEntry<T> {
  final T value;
  final DateTime expiresAt;

  const _CacheEntry({required this.value, required this.expiresAt});
}
