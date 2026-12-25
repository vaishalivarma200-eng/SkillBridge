import 'package:serverpod/serverpod.dart';

import '../dashboard/dashboard_service.dart';
import '../generated/protocol.dart';
import '../shared/skillbridge_auth.dart';

/// Secure endpoint for SkillBridge learner identity, profile, preferences, and
/// unified profile context (joined with LearningGoals for future personalisation).
class ProfileEndpoint extends Endpoint {
  static const int _maxDisplayNameLength = 100;

  @override
  bool get requireLogin => true;

  /// Creates the authenticated user's profile and default preferences if none
  /// exist yet, or returns the existing profile.
  Future<LearnerProfile> createOrGetProfile(
    Session session, {
    required String displayName,
    List<String>? areasOfInterest,
    List<String>? learningPreferences,
    ExperienceLevel? experienceLevel,
    List<String>? preferredTechDomains,
  }) async {
    final authUserId = SkillBridgeAuth.requireAuthUserId(session);
    final existing = await LearnerProfile.db.findFirstRow(
      session,
      where: (t) => t.authUserId.equals(authUserId),
    );
    if (existing != null) {
      return existing;
    }

    final cleanedName = SkillBridgeAuth.requireText(
      displayName,
      field: 'displayName',
      maxLength: _maxDisplayNameLength,
    );
    final cleanedInterests = SkillBridgeAuth.sanitizeStringList(
      areasOfInterest ?? const [],
      field: 'areasOfInterest',
    );
    final cleanedLearningPrefs = SkillBridgeAuth.sanitizeStringList(
      learningPreferences ?? const [],
      field: 'learningPreferences',
    );
    final cleanedDomains = SkillBridgeAuth.sanitizeStringList(
      preferredTechDomains ?? const [],
      field: 'preferredTechDomains',
    );

    final now = DateTime.now().toUtc();
    final created = await session.db.transaction((transaction) async {
      final profile = await LearnerProfile.db.insertRow(
        session,
        LearnerProfile(
          authUserId: authUserId,
          displayName: cleanedName,
          areasOfInterest: cleanedInterests,
          learningPreferences: cleanedLearningPrefs,
          experienceLevel: experienceLevel ?? ExperienceLevel.beginner,
          preferredTechDomains: cleanedDomains,
          createdAt: now,
          updatedAt: now,
        ),
        transaction: transaction,
      );

      await UserPreferences.db.insertRow(
        session,
        UserPreferences(
          profileId: profile.id!,
          authUserId: authUserId,
          technologyInterests: cleanedDomains,
          goalFocusPreferences: const [],
          notificationsEnabled: true,
          importantUpdatesEnabled: true,
          ordinaryUpdatesEnabled: true,
          updateCadence: UpdateCadencePreference.balancedDigest,
          guidanceStyle: GuidanceStylePreference.conciseActionable,
          proactiveSuggestionsEnabled: true,
          challengeAssumptionsEnabled: true,
          updatedAt: now,
        ),
        transaction: transaction,
      );

      return profile;
    });

    session.log(
      'Created LearnerProfile #${created.id}',
      level: LogLevel.info,
    );
    DashboardService.invalidateUser(authUserId);
    return created;
  }

  /// Returns the authenticated user's profile.
  Future<LearnerProfile> getProfile(Session session) {
    return SkillBridgeAuth.requireOwnedProfile(session);
  }

  /// Updates the authenticated user's profile, preserving omitted fields.
  Future<LearnerProfile> updateProfile(
    Session session, {
    String? displayName,
    List<String>? areasOfInterest,
    List<String>? learningPreferences,
    ExperienceLevel? experienceLevel,
    List<String>? preferredTechDomains,
  }) async {
    final existing = await SkillBridgeAuth.requireOwnedProfile(session);

    if (displayName != null) {
      existing.displayName = SkillBridgeAuth.requireText(
        displayName,
        field: 'displayName',
        maxLength: _maxDisplayNameLength,
      );
    }
    if (areasOfInterest != null) {
      existing.areasOfInterest = SkillBridgeAuth.sanitizeStringList(
        areasOfInterest,
        field: 'areasOfInterest',
      );
    }
    if (learningPreferences != null) {
      existing.learningPreferences = SkillBridgeAuth.sanitizeStringList(
        learningPreferences,
        field: 'learningPreferences',
      );
    }
    if (experienceLevel != null) {
      existing.experienceLevel = experienceLevel;
    }
    if (preferredTechDomains != null) {
      existing.preferredTechDomains = SkillBridgeAuth.sanitizeStringList(
        preferredTechDomains,
        field: 'preferredTechDomains',
      );
    }
    existing.updatedAt = DateTime.now().toUtc();

    final updated = await LearnerProfile.db.updateRow(session, existing);
    session.log(
      'Updated LearnerProfile #${updated.id}',
      level: LogLevel.info,
    );
    DashboardService.invalidateUser(updated.authUserId);
    return updated;
  }

  /// Returns the authenticated user's notification, update, and guidance preferences.
  Future<UserPreferences> getPreferences(Session session) async {
    final profile = await SkillBridgeAuth.requireOwnedProfile(session);
    return _ensurePreferences(session, profile);
  }

  /// Updates the authenticated user's preferences, preserving omitted fields.
  Future<UserPreferences> updatePreferences(
    Session session, {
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
    final profile = await SkillBridgeAuth.requireOwnedProfile(session);
    final prefs = await _ensurePreferences(session, profile);

    if (technologyInterests != null) {
      prefs.technologyInterests = SkillBridgeAuth.sanitizeStringList(
        technologyInterests,
        field: 'technologyInterests',
      );
    }
    if (goalFocusPreferences != null) {
      prefs.goalFocusPreferences = SkillBridgeAuth.sanitizeStringList(
        goalFocusPreferences,
        field: 'goalFocusPreferences',
      );
    }
    if (notificationsEnabled != null) {
      prefs.notificationsEnabled = notificationsEnabled;
    }
    if (importantUpdatesEnabled != null) {
      prefs.importantUpdatesEnabled = importantUpdatesEnabled;
    }
    if (ordinaryUpdatesEnabled != null) {
      prefs.ordinaryUpdatesEnabled = ordinaryUpdatesEnabled;
    }
    if (updateCadence != null) {
      prefs.updateCadence = updateCadence;
    }
    if (guidanceStyle != null) {
      prefs.guidanceStyle = guidanceStyle;
    }
    if (proactiveSuggestionsEnabled != null) {
      prefs.proactiveSuggestionsEnabled = proactiveSuggestionsEnabled;
    }
    if (challengeAssumptionsEnabled != null) {
      prefs.challengeAssumptionsEnabled = challengeAssumptionsEnabled;
    }
    prefs.updatedAt = DateTime.now().toUtc();

    final updated = await UserPreferences.db.updateRow(session, prefs);
    session.log(
      'Updated UserPreferences for profile #${profile.id}',
      level: LogLevel.info,
    );
    return updated;
  }

  /// Returns a consolidated auth-scoped read snapshot combining profile,
  /// preferences, skills, and LearningGoals for future Personalisation Engine use.
  ///
  /// Does not generate synthetic recommendations or trends.
  Future<ProfileContext> getProfileContext(Session session) async {
    final profile = await SkillBridgeAuth.requireOwnedProfile(session);
    final authUserId = profile.authUserId;

    final preferences = await _ensurePreferences(session, profile);
    final skills = await UserSkill.db.find(
      session,
      where: (t) => t.authUserId.equals(authUserId),
      orderBy: (t) => t.updatedAt.desc(),
    );
    final goals = await LearningGoal.db.find(
      session,
      where: (t) => t.authUserId.equals(authUserId),
      orderBy: (t) => t.createdAt.desc(),
    );

    return ProfileContext(
      profile: profile,
      preferences: preferences,
      skills: skills,
      goals: goals,
    );
  }

  Future<UserPreferences> _ensurePreferences(
    Session session,
    LearnerProfile profile,
  ) async {
    final existing = await UserPreferences.db.findFirstRow(
      session,
      where: (t) => t.authUserId.equals(profile.authUserId),
    );
    if (existing != null) {
      return existing;
    }

    return UserPreferences.db.insertRow(
      session,
      UserPreferences(
        profileId: profile.id!,
        authUserId: profile.authUserId,
        technologyInterests: profile.preferredTechDomains,
        goalFocusPreferences: const [],
        notificationsEnabled: true,
        importantUpdatesEnabled: true,
        ordinaryUpdatesEnabled: true,
        updateCadence: UpdateCadencePreference.balancedDigest,
        guidanceStyle: GuidanceStylePreference.conciseActionable,
        proactiveSuggestionsEnabled: true,
        challengeAssumptionsEnabled: true,
        updatedAt: DateTime.now().toUtc(),
      ),
    );
  }
}
