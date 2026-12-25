/// Pure-Dart, zero-PII Prometheus text-format v0.0.4 metrics registry for
/// SkillBridge operational observability.
///
/// Security guarantee:
/// - Tracks ONLY aggregate counters, gauges, and latency sums/counts.
/// - Never records user IDs, emails, tokens, API keys, or prompt contents.
class MetricsRegistry {
  static final MetricsRegistry instance = MetricsRegistry._();

  MetricsRegistry._();

  final Map<String, int> _apiRequests = <String, int>{};
  final Map<String, int> _apiErrors = <String, int>{};
  final Map<String, int> _aiRequests = <String, int>{};
  final Map<String, int> _feedSyncs = <String, int>{};
  final Map<String, int> _notifications = <String, int>{};

  int _aiDurationMsSum = 0;
  int _aiDurationMsCount = 0;
  int _dbLatencyMs = 0;
  int _rateLimitRejected = 0;

  void recordApiRequest(String endpoint) {
    final safe = _sanitizeLabel(endpoint);
    _apiRequests[safe] = (_apiRequests[safe] ?? 0) + 1;
  }

  void recordApiError(String endpoint, String code) {
    final key = '${_sanitizeLabel(endpoint)}|${_sanitizeLabel(code)}';
    _apiErrors[key] = (_apiErrors[key] ?? 0) + 1;
  }

  void recordAiCall({required bool succeeded, required int durationMs}) {
    final status = succeeded ? 'ok' : 'error';
    _aiRequests[status] = (_aiRequests[status] ?? 0) + 1;
    _aiDurationMsSum += durationMs < 0 ? 0 : durationMs;
    _aiDurationMsCount++;
  }

  void recordDbLatencyMs(int ms) {
    _dbLatencyMs = ms < 0 ? 0 : ms;
  }

  void recordFeedSync({required String kind, required bool succeeded}) {
    final key = '${_sanitizeLabel(kind)}|${succeeded ? 'ok' : 'error'}';
    _feedSyncs[key] = (_feedSyncs[key] ?? 0) + 1;
  }

  void recordNotificationDelivery({
    required String channel,
    required String status,
  }) {
    final key = '${_sanitizeLabel(channel)}|${_sanitizeLabel(status)}';
    _notifications[key] = (_notifications[key] ?? 0) + 1;
  }

  void recordRateLimitRejected() {
    _rateLimitRejected++;
  }

  /// Renders all metrics in Prometheus exposition text format (0.0.4).
  String renderPrometheusText() {
    final b = StringBuffer();

    b.writeln(
      '# HELP skillbridge_api_requests_total Total API requests handled.',
    );
    b.writeln('# TYPE skillbridge_api_requests_total counter');
    _apiRequests.forEach((endpoint, count) {
      b.writeln('skillbridge_api_requests_total{endpoint="$endpoint"} $count');
    });

    b.writeln(
      '# HELP skillbridge_api_errors_total Total API errors by endpoint and code.',
    );
    b.writeln('# TYPE skillbridge_api_errors_total counter');
    _apiErrors.forEach((key, count) {
      final parts = key.split('|');
      b.writeln(
        'skillbridge_api_errors_total{endpoint="${parts[0]}",code="${parts[1]}"} $count',
      );
    });

    b.writeln('# HELP skillbridge_ai_requests_total Total Gemini AI requests.');
    b.writeln('# TYPE skillbridge_ai_requests_total counter');
    _aiRequests.forEach((status, count) {
      b.writeln('skillbridge_ai_requests_total{status="$status"} $count');
    });

    b.writeln(
      '# HELP skillbridge_ai_duration_ms Cumulative Gemini AI duration in ms.',
    );
    b.writeln('# TYPE skillbridge_ai_duration_ms_sum counter');
    b.writeln('skillbridge_ai_duration_ms_sum $_aiDurationMsSum');
    b.writeln('# TYPE skillbridge_ai_duration_ms_count counter');
    b.writeln('skillbridge_ai_duration_ms_count $_aiDurationMsCount');

    b.writeln(
      '# HELP skillbridge_db_latency_ms Most recent DB ping latency in ms.',
    );
    b.writeln('# TYPE skillbridge_db_latency_ms gauge');
    b.writeln('skillbridge_db_latency_ms $_dbLatencyMs');

    b.writeln(
      '# HELP skillbridge_feed_sync_total Total public feed & opportunity syncs.',
    );
    b.writeln('# TYPE skillbridge_feed_sync_total counter');
    _feedSyncs.forEach((key, count) {
      final parts = key.split('|');
      b.writeln(
        'skillbridge_feed_sync_total{kind="${parts[0]}",status="${parts[1]}"} $count',
      );
    });

    b.writeln(
      '# HELP skillbridge_notification_delivery_total Total notification delivery outcomes.',
    );
    b.writeln('# TYPE skillbridge_notification_delivery_total counter');
    _notifications.forEach((key, count) {
      final parts = key.split('|');
      b.writeln(
        'skillbridge_notification_delivery_total{channel="${parts[0]}",status="${parts[1]}"} $count',
      );
    });

    b.writeln(
      '# HELP skillbridge_rate_limit_rejected_total Total requests rejected by rate limiting.',
    );
    b.writeln('# TYPE skillbridge_rate_limit_rejected_total counter');
    b.writeln('skillbridge_rate_limit_rejected_total $_rateLimitRejected');

    return b.toString();
  }

  /// Resets all counters (used strictly in unit tests).
  void resetForTest() {
    _apiRequests.clear();
    _apiErrors.clear();
    _aiRequests.clear();
    _feedSyncs.clear();
    _notifications.clear();
    _aiDurationMsSum = 0;
    _aiDurationMsCount = 0;
    _dbLatencyMs = 0;
    _rateLimitRejected = 0;
  }

  String _sanitizeLabel(String raw) =>
      raw.replaceAll(RegExp(r'[^a-zA-Z0-9_:-]'), '_');
}
