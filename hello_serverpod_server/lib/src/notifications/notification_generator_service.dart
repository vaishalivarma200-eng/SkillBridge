import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import 'notification_policy.dart';

/// Generates and persists [NotificationItem] outbox records strictly from
/// actual caller-owned SkillBridge data while respecting all [UserPreferences].
///
/// Intentionally separated from [NotificationDeliveryService]: this service
/// NEVER broadcasts realtime messages directly.
class NotificationGeneratorService {
  const NotificationGeneratorService();

  static const Duration _urgentWindow = Duration(hours: 48);
  static const Duration _upcomingWindow = Duration(days: 7);

  /// Scans [authUserId]'s actual guidance recommendations, learning goals,
  /// opportunities, and milestones and inserts new non-duplicate outbox rows.
  Future<List<NotificationItem>> generateForUser(
    Session session, {
    required String authUserId,
    DateTime? nowUtc,
  }) async {
    final now = (nowUtc ?? DateTime.now()).toUtc();
    final prefs = await UserPreferences.db.findFirstRow(
      session,
      where: (t) => t.authUserId.equals(authUserId),
    );
    final notificationsEnabled = prefs?.notificationsEnabled ?? true;
    if (!notificationsEnabled) {
      return const [];
    }

    final settings = await NotificationScheduleSettings.db.findFirstRow(
      session,
      where: (t) => t.authUserId.equals(authUserId),
    );
    final offsetMinutes = settings?.timezoneOffsetMinutes ?? 0;
    final dayBucket = NotificationPolicy.buildDigestWindowKey(
      utcTime: now,
      timezoneOffsetMinutes: offsetMinutes,
      isWeekly: false,
    );

    final importantEnabled = prefs?.importantUpdatesEnabled ?? true;
    final ordinaryEnabled = prefs?.ordinaryUpdatesEnabled ?? true;
    final proactiveEnabled = prefs?.proactiveSuggestionsEnabled ?? true;
    final cadenceName =
        prefs?.updateCadence.name ??
        UpdateCadencePreference.balancedDigest.name;

    final existingRows = await NotificationItem.db.find(
      session,
      where: (t) => t.authUserId.equals(authUserId),
    );
    final existingKeys = existingRows.map((e) => e.dedupKey).toSet();
    final created = <NotificationItem>[];

    Future<void> tryCreate({
      required NotificationCategory category,
      required NotificationPriority priority,
      required String title,
      required String body,
      required String reason,
      required String deepLinkTarget,
      required String entityType,
      required int entityId,
      required String bucket,
      required bool isProactiveGuidance,
    }) async {
      final isImmediate = priority == NotificationPriority.immediate;
      final allowed = NotificationPolicy.isAllowedByPreferences(
        notificationsEnabled: notificationsEnabled,
        importantUpdatesEnabled: importantEnabled,
        ordinaryUpdatesEnabled: ordinaryEnabled,
        proactiveSuggestionsEnabled: proactiveEnabled,
        updateCadenceName: cadenceName,
        isImmediatePriority: isImmediate,
        isProactiveGuidance: isProactiveGuidance,
      );
      if (!allowed) return;

      final dedupKey = NotificationPolicy.buildDedupKey(
        authUserId: authUserId,
        categoryName: category.name,
        entityType: entityType,
        entityId: entityId,
        bucket: bucket,
      );
      if (existingKeys.contains(dedupKey)) return;

      try {
        final item = await NotificationItem.db.insertRow(
          session,
          NotificationItem(
            authUserId: authUserId,
            category: category,
            priority: priority,
            title: title,
            body: body,
            reason: reason,
            deepLinkTarget: deepLinkTarget,
            relatedEntityType: entityType,
            relatedEntityId: entityId,
            isRead: false,
            dedupKey: dedupKey,
            deliveryStatus: NotificationDeliveryStatus.pending,
            retryCount: 0,
            createdAt: now,
            updatedAt: now,
          ),
        );
        existingKeys.add(dedupKey);
        created.add(item);
      } on DatabaseException catch (e) {
        // Safe idempotency guard under concurrent multi-instance execution.
        final msg = e.toString().toLowerCase();
        if (msg.contains('unique') || msg.contains('23505')) {
          existingKeys.add(dedupKey);
          return;
        }
        rethrow;
      }
    }

    // 1. Active guidance recommendations.
    final recs = await GuidanceRecommendation.db.find(
      session,
      where: (t) =>
          t.authUserId.equals(authUserId) &
          t.status.equals(RecommendationStatus.suggested),
    );
    for (final rec in recs) {
      if (rec.id == null) continue;
      final priority = switch (rec.priority) {
        RecommendationPriority.important => NotificationPriority.immediate,
        RecommendationPriority.normal => NotificationPriority.normal,
        RecommendationPriority.low => NotificationPriority.digest,
      };
      await tryCreate(
        category: NotificationCategory.guidance,
        priority: priority,
        title: rec.title,
        body: rec.suggestedAction,
        reason: rec.explanation,
        deepLinkTarget: '/guidance/${rec.id}',
        entityType: 'guidance_recommendation',
        entityId: rec.id!,
        bucket: rec.updatedAt.toUtc().toIso8601String(),
        isProactiveGuidance: true,
      );
    }

    // 2. Learning goal deadlines (upcoming or past due).
    final goals = await LearningGoal.db.find(
      session,
      where: (t) =>
          t.authUserId.equals(authUserId) & t.status.equals(GoalStatus.active),
    );
    for (final goal in goals) {
      final deadline = goal.targetDate?.toUtc();
      if (goal.id == null || deadline == null) continue;
      final remaining = deadline.difference(now);
      if (remaining > _upcomingWindow) continue;

      final isUrgent = remaining <= _urgentWindow;
      await tryCreate(
        category: NotificationCategory.goalDeadline,
        priority: isUrgent
            ? NotificationPriority.immediate
            : NotificationPriority.normal,
        title: remaining.isNegative
            ? 'Goal target date passed: ${goal.title}'
            : 'Upcoming goal target date: ${goal.title}',
        body:
            'Review progress for "${goal.title}" (${goal.category}) and decide your next step.',
        reason: remaining.isNegative
            ? 'Recorded target date has passed.'
            : 'Target date is within 7 days.',
        deepLinkTarget: '/goals/${goal.id}',
        entityType: 'learning_goal',
        entityId: goal.id!,
        bucket: dayBucket,
        isProactiveGuidance: false,
      );
    }

    // 3. Saved / preparing opportunity deadlines.
    final opps = await OpportunityItem.db.find(
      session,
      where: (t) => t.authUserId.equals(authUserId),
    );
    for (final opp in opps) {
      final deadline = opp.applicationDeadline?.toUtc();
      if (opp.id == null || deadline == null) continue;
      if (opp.status == OpportunityStatus.dismissed ||
          opp.status == OpportunityStatus.withdrawn ||
          opp.status == OpportunityStatus.declined ||
          opp.status == OpportunityStatus.applied ||
          opp.status == OpportunityStatus.accepted) {
        continue;
      }
      final remaining = deadline.difference(now);
      if (remaining.isNegative || remaining > _upcomingWindow) continue;

      final isUrgent = remaining <= _urgentWindow;
      await tryCreate(
        category: NotificationCategory.opportunityDeadline,
        priority: isUrgent
            ? NotificationPriority.immediate
            : NotificationPriority.normal,
        title: isUrgent
            ? 'Deadline within 48h: ${opp.title}'
            : 'Upcoming opportunity deadline: ${opp.title}',
        body:
            '${opp.organization} — confirm requirements and deadline directly at ${opp.sourceUrl}.',
        reason: isUrgent
            ? 'Application deadline is within 48 hours.'
            : 'Application deadline is within 7 days.',
        deepLinkTarget: '/opportunities/${opp.id}',
        entityType: 'opportunity_item',
        entityId: opp.id!,
        bucket: dayBucket,
        isProactiveGuidance: false,
      );
    }

    return created;
  }
}
