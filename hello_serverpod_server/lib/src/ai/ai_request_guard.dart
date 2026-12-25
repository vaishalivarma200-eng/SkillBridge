import '../generated/protocol.dart';

/// Cost-control guard that prevents accidental duplicate/concurrent Gemini
/// generation calls per authenticated user and feature key.
class AiRequestGuard {
  final Duration cooldown;
  final Set<String> _inFlight = <String>{};
  final Map<String, DateTime> _lastCompleted = <String, DateTime>{};

  AiRequestGuard({this.cooldown = const Duration(seconds: 10)});

  Future<T> run<T>({
    required String authUserId,
    required String featureKey,
    required Future<T> Function() action,
  }) async {
    final key = '$authUserId|$featureKey';
    if (_inFlight.contains(key)) {
      throw SkillBridgeException(
        code: 'ai_request_in_flight',
        message:
            'An AI generation request for this feature is already running.',
        retryable: true,
      );
    }

    final now = DateTime.now().toUtc();
    final last = _lastCompleted[key];
    if (last != null && now.difference(last) < cooldown) {
      final remaining = cooldown.inSeconds - now.difference(last).inSeconds;
      throw SkillBridgeException(
        code: 'ai_cooldown_active',
        message:
            'Please wait ${remaining < 1 ? 1 : remaining}s before running AI generation again.',
        retryable: true,
      );
    }

    _inFlight.add(key);
    try {
      final result = await action();
      _lastCompleted[key] = DateTime.now().toUtc();
      return result;
    } finally {
      _inFlight.remove(key);
    }
  }

  /// Clears stored cooldowns (intended for tests).
  void reset() {
    _inFlight.clear();
    _lastCompleted.clear();
  }
}
