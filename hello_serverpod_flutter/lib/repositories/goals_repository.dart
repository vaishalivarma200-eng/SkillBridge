import 'package:hello_serverpod_client/hello_serverpod_client.dart';

import '../core/api_error.dart';

/// Thin repository wrapping authenticated `client.learningGoal` operations.
class GoalsRepository {
  final Client _client;

  GoalsRepository({required this._client});

  Future<List<LearningGoal>> getAllGoals({
    GoalStatus? status,
    String? category,
  }) async {
    try {
      return await _client.learningGoal.getAllGoals(
        status: status,
        category: category,
      );
    } catch (e) {
      throw ApiError.from(e);
    }
  }

  Future<LearningGoal> getGoalById(int id) async {
    try {
      return await _client.learningGoal.getGoalById(id);
    } catch (e) {
      throw ApiError.from(e);
    }
  }

  Future<LearningGoal> createGoal({
    required String title,
    required String description,
    required String category,
    DateTime? targetDate,
    GoalStatus? status,
  }) async {
    try {
      return await _client.learningGoal.createGoal(
        title: title.trim(),
        description: description.trim(),
        category: category.trim(),
        targetDate: targetDate,
        status: status,
      );
    } catch (e) {
      throw ApiError.from(e);
    }
  }

  Future<LearningGoal> updateGoal({
    required int id,
    String? title,
    String? description,
    String? category,
    DateTime? targetDate,
    GoalStatus? status,
    bool? clearTargetDate,
  }) async {
    try {
      return await _client.learningGoal.updateGoal(
        id: id,
        title: title?.trim(),
        description: description?.trim(),
        category: category?.trim(),
        targetDate: targetDate,
        status: status,
        clearTargetDate: clearTargetDate,
      );
    } catch (e) {
      throw ApiError.from(e);
    }
  }

  Future<LearningGoal> updateGoalStatus(int id, GoalStatus status) async {
    try {
      return await _client.learningGoal.updateGoalStatus(id, status);
    } catch (e) {
      throw ApiError.from(e);
    }
  }

  Future<LearningGoal> deleteGoal(int id) async {
    try {
      return await _client.learningGoal.deleteGoal(id);
    } catch (e) {
      throw ApiError.from(e);
    }
  }
}
