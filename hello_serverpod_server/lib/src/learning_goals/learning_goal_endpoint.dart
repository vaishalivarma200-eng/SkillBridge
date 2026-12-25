import 'package:serverpod/serverpod.dart';

import '../dashboard/dashboard_service.dart';
import '../generated/protocol.dart';
import '../shared/skillbridge_auth.dart';

/// Database-backed endpoint for managing SkillBridge Learning Goals.
///
/// Strictly scoped to the authenticated user via [SkillBridgeAuth] so users
/// can only view, update, or delete their own goals.
class LearningGoalEndpoint extends Endpoint {
  static const int _maxTitleLength = 140;
  static const int _maxDescriptionLength = 2000;
  static const int _maxCategoryLength = 80;

  @override
  bool get requireLogin => true;

  /// Creates and persists a new [LearningGoal] for the authenticated user.
  ///
  /// Throws [SkillBridgeException] if required fields are empty or exceed
  /// safe length limits.
  Future<LearningGoal> createGoal(
    Session session, {
    required String title,
    required String description,
    required String category,
    DateTime? targetDate,
    GoalStatus? status,
  }) async {
    final authUserId = SkillBridgeAuth.requireAuthUserId(session);
    final cleanedTitle = SkillBridgeAuth.requireText(
      title,
      field: 'title',
      maxLength: _maxTitleLength,
    );
    final cleanedDescription = SkillBridgeAuth.requireText(
      description,
      field: 'description',
      maxLength: _maxDescriptionLength,
    );
    final cleanedCategory = SkillBridgeAuth.requireText(
      category,
      field: 'category',
      maxLength: _maxCategoryLength,
    );

    final now = DateTime.now().toUtc();
    final created = await LearningGoal.db.insertRow(
      session,
      LearningGoal(
        authUserId: authUserId,
        title: cleanedTitle,
        description: cleanedDescription,
        category: cleanedCategory,
        targetDate: targetDate?.toUtc(),
        status: status ?? GoalStatus.active,
        createdAt: now,
        updatedAt: now,
      ),
    );

    session.log(
      'Created LearningGoal #${created.id} (${created.category})',
      level: LogLevel.info,
    );
    DashboardService.invalidateUser(authUserId);
    return created;
  }

  /// Returns all learning goals owned by the authenticated user, optionally
  /// filtered by [status] or [category], ordered from newest to oldest.
  Future<List<LearningGoal>> getAllGoals(
    Session session, {
    GoalStatus? status,
    String? category,
  }) async {
    final authUserId = SkillBridgeAuth.requireAuthUserId(session);
    final cleanedCategory = category?.trim();

    return LearningGoal.db.find(
      session,
      where: (t) {
        Expression<dynamic> filter = t.authUserId.equals(authUserId);
        if (status != null) {
          filter = filter & t.status.equals(status);
        }
        if (cleanedCategory != null && cleanedCategory.isNotEmpty) {
          filter = filter & t.category.equals(cleanedCategory);
        }
        return filter;
      },
      orderBy: (t) => t.createdAt.desc(),
    );
  }

  /// Fetches a single [LearningGoal] owned by the authenticated user.
  ///
  /// Throws [SkillBridgeException] when [id] is invalid (`<= 0`) or not found
  /// for the current user.
  Future<LearningGoal> getGoalById(Session session, int id) async {
    return _requireExistingGoal(session, id);
  }

  /// Updates an existing [LearningGoal], preserving current values for any
  /// optional field left `null`.
  ///
  /// Pass [clearTargetDate] = `true` to explicitly remove `targetDate`.
  Future<LearningGoal> updateGoal(
    Session session, {
    required int id,
    String? title,
    String? description,
    String? category,
    DateTime? targetDate,
    GoalStatus? status,
    bool? clearTargetDate,
  }) async {
    final existing = await _requireExistingGoal(session, id);

    if (title != null) {
      existing.title = SkillBridgeAuth.requireText(
        title,
        field: 'title',
        maxLength: _maxTitleLength,
      );
    }
    if (description != null) {
      existing.description = SkillBridgeAuth.requireText(
        description,
        field: 'description',
        maxLength: _maxDescriptionLength,
      );
    }
    if (category != null) {
      existing.category = SkillBridgeAuth.requireText(
        category,
        field: 'category',
        maxLength: _maxCategoryLength,
      );
    }
    if (clearTargetDate == true) {
      existing.targetDate = null;
    } else if (targetDate != null) {
      existing.targetDate = targetDate.toUtc();
    }
    if (status != null) {
      existing.status = status;
    }
    existing.updatedAt = DateTime.now().toUtc();

    final updated = await LearningGoal.db.updateRow(session, existing);
    session.log(
      'Updated LearningGoal #${updated.id}',
      level: LogLevel.info,
    );
    DashboardService.invalidateUser(SkillBridgeAuth.requireAuthUserId(session));
    return updated;
  }

  /// Updates only the [status] of an existing [LearningGoal].
  Future<LearningGoal> updateGoalStatus(
    Session session,
    int id,
    GoalStatus status,
  ) async {
    final existing = await _requireExistingGoal(session, id);
    existing.status = status;
    existing.updatedAt = DateTime.now().toUtc();

    final updated = await LearningGoal.db.updateRow(
      session,
      existing,
      columns: (t) => [t.status, t.updatedAt],
    );
    session.log(
      'Updated LearningGoal #${updated.id} status to ${status.name}',
      level: LogLevel.info,
    );
    DashboardService.invalidateUser(SkillBridgeAuth.requireAuthUserId(session));
    return updated;
  }

  /// Deletes the [LearningGoal] matching [id] owned by the authenticated user
  /// and returns the deleted row.
  Future<LearningGoal> deleteGoal(Session session, int id) async {
    final existing = await _requireExistingGoal(session, id);
    final deleted = await LearningGoal.db.deleteRow(session, existing);
    session.log(
      'Deleted LearningGoal #${deleted.id}',
      level: LogLevel.info,
    );
    DashboardService.invalidateUser(SkillBridgeAuth.requireAuthUserId(session));
    return deleted;
  }

  Future<LearningGoal> _requireExistingGoal(Session session, int id) async {
    final authUserId = SkillBridgeAuth.requireAuthUserId(session);
    if (id <= 0) {
      throw SkillBridgeException(
        code: 'invalid_goal_id',
        message: 'Goal ID must be a positive integer.',
        field: 'id',
        retryable: false,
      );
    }

    final goal = await LearningGoal.db.findFirstRow(
      session,
      where: (t) => t.id.equals(id) & t.authUserId.equals(authUserId),
    );
    if (goal == null) {
      throw SkillBridgeException(
        code: 'goal_not_found',
        message: 'No learning goal found for ID $id.',
        field: 'id',
        retryable: false,
      );
    }
    return goal;
  }
}
