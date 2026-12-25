import 'package:hello_serverpod_client/hello_serverpod_client.dart';

import '../core/api_error.dart';

/// Thin repository wrapping authenticated `client.profile` operations.
class ProfileRepository {
  final Client _client;

  ProfileRepository({required this._client});

  Future<LearnerProfile> createOrGetProfile({
    required String displayName,
    List<String>? areasOfInterest,
    List<String>? learningPreferences,
    ExperienceLevel? experienceLevel,
    List<String>? preferredTechDomains,
  }) async {
    try {
      return await _client.profile.createOrGetProfile(
        displayName: displayName.trim(),
        areasOfInterest: areasOfInterest,
        learningPreferences: learningPreferences,
        experienceLevel: experienceLevel,
        preferredTechDomains: preferredTechDomains,
      );
    } catch (e) {
      throw ApiError.from(e);
    }
  }

  /// Returns `null` when the authenticated user has not created a profile yet.
  Future<LearnerProfile?> getProfileOrNull() async {
    try {
      return await _client.profile.getProfile();
    } catch (e) {
      final apiError = ApiError.from(e);
      if (apiError.code == 'profile_not_found') return null;
      throw apiError;
    }
  }

  Future<LearnerProfile> updateProfile({
    String? displayName,
    List<String>? areasOfInterest,
    List<String>? learningPreferences,
    ExperienceLevel? experienceLevel,
    List<String>? preferredTechDomains,
  }) async {
    try {
      return await _client.profile.updateProfile(
        displayName: displayName?.trim(),
        areasOfInterest: areasOfInterest,
        learningPreferences: learningPreferences,
        experienceLevel: experienceLevel,
        preferredTechDomains: preferredTechDomains,
      );
    } catch (e) {
      throw ApiError.from(e);
    }
  }

  Future<UserPreferences> getPreferences() async {
    try {
      return await _client.profile.getPreferences();
    } catch (e) {
      throw ApiError.from(e);
    }
  }

  Future<UserPreferences> updatePreferences({
    List<String>? technologyInterests,
    List<String>? goalFocusPreferences,
    bool? notificationsEnabled,
    bool? importantUpdatesEnabled,
    bool? ordinaryUpdatesEnabled,
    UpdateCadencePreference? updateCadence,
    GuidanceStylePreference? guidanceStyle,
    bool? proactiveSuggestionsEnabled,
    bool? challengeAssumptionsEnabled,
  }) async {
    try {
      return await _client.profile.updatePreferences(
        technologyInterests: technologyInterests,
        goalFocusPreferences: goalFocusPreferences,
        notificationsEnabled: notificationsEnabled,
        importantUpdatesEnabled: importantUpdatesEnabled,
        ordinaryUpdatesEnabled: ordinaryUpdatesEnabled,
        updateCadence: updateCadence,
        guidanceStyle: guidanceStyle,
        proactiveSuggestionsEnabled: proactiveSuggestionsEnabled,
        challengeAssumptionsEnabled: challengeAssumptionsEnabled,
      );
    } catch (e) {
      throw ApiError.from(e);
    }
  }

  Future<ProfileContext> getProfileContext() async {
    try {
      return await _client.profile.getProfileContext();
    } catch (e) {
      throw ApiError.from(e);
    }
  }
}
