/// Pure-Dart sliding-window in-memory rate limiter for protecting public
/// endpoints (such as Guest Mode `PublicExploreEndpoint`) against abuse.
class SlidingWindowRateLimiter {
  final int maxRequests;
  final Duration window;
  final int maxKeys;
  final DateTime Function() _clock;

  final Map<String, List<DateTime>> _buckets = <String, List<DateTime>>{};

  SlidingWindowRateLimiter({
    this.maxRequests = 60,
    this.window = const Duration(minutes: 1),
    this.maxKeys = 1000,
    DateTime Function()? clock,
  }) : _clock = clock ?? (() => DateTime.now().toUtc());

  /// Returns `true` if the request for [key] is allowed, `false` if throttled.
  bool allow(String key) {
    final safeKey = key.trim().isEmpty ? 'unknown' : key.trim();
    final now = _clock();
    final cutoff = now.subtract(window);

    if (_buckets.length >= maxKeys && !_buckets.containsKey(safeKey)) {
      _buckets.removeWhere((_, hits) => hits.every((t) => t.isBefore(cutoff)));
      if (_buckets.length >= maxKeys) {
        _buckets.remove(_buckets.keys.first);
      }
    }

    final hits = _buckets.putIfAbsent(safeKey, () => <DateTime>[]);
    hits.removeWhere((t) => t.isBefore(cutoff));
    if (hits.length >= maxRequests) {
      return false;
    }
    hits.add(now);
    return true;
  }

  /// Clears stored windows (used strictly in unit tests).
  void clear() => _buckets.clear();
}
