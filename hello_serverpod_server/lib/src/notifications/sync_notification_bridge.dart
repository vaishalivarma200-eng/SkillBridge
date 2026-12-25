import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import 'notification_delivery_service.dart';
import 'notification_policy.dart';

/// Pure-Dart relevance matcher deciding whether newly inserted technology
/// updates or opportunities warrant a personalized notification for a user.
class FeedNotificationMatcher {
  const FeedNotificationMatcher._();

  /// Normalizes user interest/domain keywords for safe substring matching.
  static Set<String> normalizeTerms(Iterable<String> raw) {
    final result = <String>{};
    for (final entry in raw) {
      final clean = entry.trim().toLowerCase();
      if (clean.length >= 2) {
        result.add(clean);
      }
    }
    return result;
  }

  /// Returns `true` when [domainName], [title], or [tags] overlap with the
  /// user's stated interests/domains/goals. Returns `true` if the user has no
  /// explicit preferences yet so new learners still receive high-value sync summaries.
  static bool isRelevant({
    required Set<String> userTerms,
    required String domainName,
    required String title,
    Iterable<String> tags = const [],
  }) {
    if (userTerms.isEmpty) return true;
    final haystack = <String>[
      domainName.toLowerCase().replaceAll('_', ' '),
      _humanizeCamel(domainName).toLowerCase(),
      title.toLowerCase(),
      ...tags.map((t) => t.toLowerCase()),
    ].join(' ');
    for (final term in userTerms) {
      if (haystack.contains(term)) return true;
    }
    return false;
  }

  /// Stable deduplication key scoped per user, sync kind, and content hash/bucket.
  static String buildSyncBatchDedupKey({
    required String authUserId,
    required String kind,
    required String itemKey,
  }) {
    return NotificationPolicy.buildDedupKey(
      authUserId: authUserId,
      categoryName: kind,
      entityType: 'sync_batch',
      entityId: itemKey.hashCode & 0x7fffffff,
      bucket: itemKey,
    );
  }

  static String _humanizeCamel(String value) =>
      value.replaceAllMapped(RegExp(r'([A-Z])'), (m) => ' ${m[1]}').trim();
}

/// Bridges successful live technology/opportunity syncs into SkillBridge's
/// **existing** [NotificationItem] outbox and authenticated `session.messages`
/// realtime delivery pipeline.
///
/// Guarantees:
/// - Never creates notifications for failed, empty, or duplicate-only syncs.
/// - Reuses [NotificationItem], [UserPreferences], quiet hours, and
///   [NotificationDeliveryService] (no second notification system).
class SyncNotificationBridge {
  static const NotificationDeliveryService _delivery =
      NotificationDeliveryService();

  const SyncNotificationBridge();

  Future<int> notifyNewTechUpdates(
    Session session, {
    required String authUserId,
    required List<TechnologyUpdate> inserted,
  }) async {
    if (inserted.isEmpty) return 0;

    final userTerms = await _collectUserTerms(session, authUserId);
    final relevant = inserted
        .where(
          (item) => FeedNotificationMatcher.isRelevant(
            userTerms: userTerms,
            domainName: item.technologyDomain.name,
            title: item.title,
            tags: item.tags,
          ),
        )
        .toList();
    if (relevant.isEmpty) return 0;

    final now = DateTime.now().toUtc();
    final first = relevant.first;
    final dayKey =
        '${now.year}-${_pad(now.month)}-${_pad(now.day)}-${first.id ?? first.normalizedSourceUrl.hashCode}';
    final dedupKey = FeedNotificationMatcher.buildSyncBatchDedupKey(
      authUserId: authUserId,
      kind: 'tech_sync',
      itemKey: dayKey,
    );

    final count = relevant.length;
    final title = count == 1
        ? 'New tech update: ${first.title}'
        : '$count new tech updates matching your interests';
    final body = count == 1
        ? '${first.sourceName} — open Latest Tech Updates to read the details or ask AI for a simple summary.'
        : 'Latest: "${first.title}" from ${first.sourceName} and ${count - 1} more.';

    final created = await _insertIfAllowed(
      session,
      authUserId: authUserId,
      category: NotificationCategory.technologyUpdate,
      priority: NotificationPriority.normal,
      title: _cap(title, 180),
      body: _cap(body, 400),
      reason: 'Matched newly synchronized public technology updates.',
      deepLinkTarget: '/technology',
      relatedEntityType: 'technology_update',
      relatedEntityId: first.id,
      dedupKey: dedupKey,
      now: now,
    );
    if (!created) return 0;

    await _delivery.processOutbox(session, authUserId: authUserId, nowUtc: now);
    return 1;
  }

  Future<int> notifyNewOpportunities(
    Session session, {
    required String authUserId,
    required List<OpportunityItem> inserted,
  }) async {
    if (inserted.isEmpty) return 0;

    final active = inserted
        .where((o) => o.status != OpportunityStatus.expired)
        .toList();
    if (active.isEmpty) return 0;

    final userTerms = await _collectUserTerms(session, authUserId);
    final relevant = active
        .where(
          (item) => FeedNotificationMatcher.isRelevant(
            userTerms: userTerms,
            domainName: item.technologyDomain.name,
            title: item.title,
            tags: item.requiredSkills,
          ),
        )
        .toList();
    if (relevant.isEmpty) return 0;

    final now = DateTime.now().toUtc();
    final first = relevant.first;
    final dayKey =
        '${now.year}-${_pad(now.month)}-${_pad(now.day)}-${first.id ?? first.normalizedSourceUrl.hashCode}';
    final dedupKey = FeedNotificationMatcher.buildSyncBatchDedupKey(
      authUserId: authUserId,
      kind: 'opp_sync',
      itemKey: dayKey,
    );

    final count = relevant.length;
    final title = count == 1
        ? 'New opportunity: ${first.title}'
        : '$count new opportunities matching your interests';
    final body = count == 1
        ? '${first.organization} — review eligibility and deadline directly on the source page.'
        : 'Latest: "${first.title}" (${first.organization}) and ${count - 1} more.';

    final created = await _insertIfAllowed(
      session,
      authUserId: authUserId,
      category: NotificationCategory.opportunityDeadline,
      priority: NotificationPriority.normal,
      title: _cap(title, 180),
      body: _cap(body, 400),
      reason: 'Matched newly synchronized public opportunities.',
      deepLinkTarget: '/opportunities',
      relatedEntityType: 'opportunity_item',
      relatedEntityId: first.id,
      dedupKey: dedupKey,
      now: now,
    );
    if (!created) return 0;

    await _delivery.processOutbox(session, authUserId: authUserId, nowUtc: now);
    return 1;
  }

  Future<bool> _insertIfAllowed(
    Session session, {
    required String authUserId,
    required NotificationCategory category,
    required NotificationPriority priority,
    required String title,
    required String body,
    required String reason,
    required String deepLinkTarget,
    required String relatedEntityType,
    required int? relatedEntityId,
    required String dedupKey,
    required DateTime now,
  }) async {
    final prefs = await UserPreferences.db.findFirstRow(
      session,
      where: (t) => t.authUserId.equals(authUserId),
    );
    final allowed = NotificationPolicy.isAllowedByPreferences(
      notificationsEnabled: prefs?.notificationsEnabled ?? true,
      importantUpdatesEnabled: prefs?.importantUpdatesEnabled ?? true,
      ordinaryUpdatesEnabled: prefs?.ordinaryUpdatesEnabled ?? true,
      proactiveSuggestionsEnabled: prefs?.proactiveSuggestionsEnabled ?? true,
      updateCadenceName:
          prefs?.updateCadence.name ??
          UpdateCadencePreference.balancedDigest.name,
      isImmediatePriority: priority == NotificationPriority.immediate,
      isProactiveGuidance: false,
    );
    if (!allowed) return false;

    try {
      await NotificationItem.db.insertRow(
        session,
        NotificationItem(
          authUserId: authUserId,
          category: category,
          priority: priority,
          title: title,
          body: body,
          reason: reason,
          deepLinkTarget: deepLinkTarget,
          relatedEntityType: relatedEntityType,
          relatedEntityId: relatedEntityId,
          isRead: false,
          dedupKey: dedupKey,
          deliveryStatus: NotificationDeliveryStatus.pending,
          retryCount: 0,
          createdAt: now,
          updatedAt: now,
        ),
      );
      return true;
    } on DatabaseException catch (e) {
      final msg = e.toString().toLowerCase();
      if (msg.contains('unique') || msg.contains('23505')) {
        return false;
      }
      rethrow;
    }
  }

  Future<Set<String>> _collectUserTerms(
    Session session,
    String authUserId,
  ) async {
    final profile = await LearnerProfile.db.findFirstRow(
      session,
      where: (t) => t.authUserId.equals(authUserId),
    );
    final prefs = await UserPreferences.db.findFirstRow(
      session,
      where: (t) => t.authUserId.equals(authUserId),
    );
    final goals = await LearningGoal.db.find(
      session,
      where: (t) =>
          t.authUserId.equals(authUserId) & t.status.equals(GoalStatus.active),
      limit: 10,
    );

    return FeedNotificationMatcher.normalizeTerms([
      ...?profile?.areasOfInterest,
      ...?profile?.preferredTechDomains,
      ...?prefs?.technologyInterests,
      ...goals.map((g) => g.category),
    ]);
  }

  String _cap(String value, int max) =>
      value.length <= max ? value : '${value.substring(0, max - 1)}…';

  String _pad(int v) => v.toString().padLeft(2, '0');
}
