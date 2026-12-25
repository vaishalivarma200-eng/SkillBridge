/// Pure Dart notification scheduling, quiet-hours, deduplication, and
/// preference-evaluation helpers.
///
/// **Timezone Limitation (Phase 8):**
/// Local time calculations use a fixed [timezoneOffsetMinutes] (`-720..840`)
/// to avoid external timezone database dependencies. Fixed offsets do **not**
/// adjust automatically for Daylight Saving Time (DST) transitions. When IANA
/// timezone support is added later, pass the resolved offset for `timezoneName`
/// into these same pure functions.
class NotificationPolicy {
  const NotificationPolicy._();

  static const int minOffsetMinutes = -720; // UTC-12:00
  static const int maxOffsetMinutes = 840; // UTC+14:00

  /// Converts a UTC timestamp to a pseudo-local [DateTime] shifted by
  /// [timezoneOffsetMinutes]. Use only its calendar/clock fields (`year`,
  /// `month`, `day`, `hour`, `minute`, `weekday`).
  static DateTime toOffsetLocal(DateTime utcTime, int timezoneOffsetMinutes) {
    final utc = utcTime.toUtc();
    return utc.add(Duration(minutes: timezoneOffsetMinutes));
  }

  /// Returns `true` if [utcTime] falls inside the user's configured quiet hours.
  ///
  /// Handles both same-day windows (e.g. `13` to `15`) and overnight windows
  /// (e.g. `22` to `7`). If start == end, quiet hours are treated as disabled.
  static bool isInQuietHours({
    required DateTime utcTime,
    required int timezoneOffsetMinutes,
    required bool quietHoursEnabled,
    required int startHour,
    required int endHour,
  }) {
    if (!quietHoursEnabled || startHour == endHour) {
      return false;
    }
    final localHour = toOffsetLocal(utcTime, timezoneOffsetMinutes).hour;
    if (startHour < endHour) {
      return localHour >= startHour && localHour < endHour;
    }
    // Overnight window (e.g. 22:00 through 06:59).
    return localHour >= startHour || localHour < endHour;
  }

  /// Computes the next UTC instant at which quiet hours end (start of
  /// [endHour]:00 in the user's fixed-offset local time).
  static DateTime nextQuietHoursEndUtc({
    required DateTime utcTime,
    required int timezoneOffsetMinutes,
    required int endHour,
  }) {
    final local = toOffsetLocal(utcTime, timezoneOffsetMinutes);
    var candidateLocal = DateTime.utc(
      local.year,
      local.month,
      local.day,
      endHour,
    );
    if (!candidateLocal.isAfter(local)) {
      candidateLocal = candidateLocal.add(const Duration(days: 1));
    }
    return candidateLocal.subtract(Duration(minutes: timezoneOffsetMinutes));
  }

  /// Returns a deterministic user-local window key for daily (`YYYY-MM-DD`) or
  /// weekly (`YYYY-Www`) digest idempotency.
  static String buildDigestWindowKey({
    required DateTime utcTime,
    required int timezoneOffsetMinutes,
    required bool isWeekly,
  }) {
    final local = toOffsetLocal(utcTime, timezoneOffsetMinutes);
    final y = local.year.toString().padLeft(4, '0');
    if (!isWeekly) {
      final m = local.month.toString().padLeft(2, '0');
      final d = local.day.toString().padLeft(2, '0');
      return '$y-$m-$d';
    }
    // ISO-like week bucket using day-of-year arithmetic.
    final jan1 = DateTime.utc(local.year, 1, 1);
    final dayOfYear = local.difference(jan1).inDays + 1;
    final week = ((dayOfYear - local.weekday + 10) ~/ 7).clamp(1, 53);
    return '$y-W${week.toString().padLeft(2, '0')}';
  }

  /// Builds a deterministic deduplication key for a notification item.
  static String buildDedupKey({
    required String authUserId,
    required String categoryName,
    required String entityType,
    required int entityId,
    required String bucket,
  }) {
    return '$authUserId|$categoryName|$entityType:$entityId|$bucket';
  }

  /// Evaluates whether a notification should be allowed based on the user's
  /// preference flags and update cadence name.
  static bool isAllowedByPreferences({
    required bool notificationsEnabled,
    required bool importantUpdatesEnabled,
    required bool ordinaryUpdatesEnabled,
    required bool proactiveSuggestionsEnabled,
    required String updateCadenceName,
    required bool isImmediatePriority,
    required bool isProactiveGuidance,
  }) {
    if (!notificationsEnabled) return false;
    if (isProactiveGuidance && !proactiveSuggestionsEnabled) return false;
    if (isImmediatePriority) return importantUpdatesEnabled;
    if (updateCadenceName == 'importantOnly') return false;
    return ordinaryUpdatesEnabled;
  }

  /// Computes a bounded exponential retry delay (`2m`, `4m`, `8m`, ... capped at `60m`).
  static Duration retryDelayForAttempt(int attemptNumber) {
    final minutes = (1 << attemptNumber.clamp(1, 6)).clamp(2, 60);
    return Duration(minutes: minutes);
  }
}
