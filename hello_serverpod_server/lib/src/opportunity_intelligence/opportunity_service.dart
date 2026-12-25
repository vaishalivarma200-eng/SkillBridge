import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import '../shared/skillbridge_auth.dart';
import '../technology_intelligence/technology_url_utils.dart';
import 'opportunity_matching_provider.dart';
import 'rule_based_opportunity_matcher.dart';

/// Core domain service for Opportunity Intelligence.
///
/// Enforces:
/// - Exclusive session-derived `authUserId`
/// - Server-controlled `verificationStatus` (clients cannot set `verified`)
/// - `http`/`https` source URL validation & per-user normalized URL uniqueness
/// - Chronological date validation
/// - Ownership validation on all optional linked goals and project workspaces
class OpportunityService {
  final OpportunityMatchingProvider matcher;

  const OpportunityService({
    this.matcher = const RuleBasedOpportunityMatcher(),
  });

  static const int _maxTitleLength = 180;
  static const int _maxOrgLength = 140;
  static const int _maxDescriptionLength = 4000;
  static const int _maxSourceNameLength = 120;
  static const int _maxNotesLength = 2000;
  static const int _maxLocationLength = 140;
  static const int _maxListItemLength = 240;

  Future<OpportunityItem> create(
    Session session, {
    required String authUserId,
    required String title,
    required String organization,
    required String description,
    required OpportunityKind opportunityKind,
    required TechnologyDomain technologyDomain,
    required String sourceName,
    required String sourceUrl,
    DateTime? applicationDeadline,
    DateTime? eventStartDate,
    DateTime? eventEndDate,
    List<String>? eligibilityCriteria,
    List<String>? requiredSkills,
    String? locationMode,
    OpportunityStatus? status,
    String? applicationNotes,
    int? relatedLearningGoalId,
    int? relatedProjectWorkspaceId,
  }) async {
    final normalized = TechnologyUrlUtils.validateAndNormalize(sourceUrl);
    _validateDates(
      eventStartDate: eventStartDate,
      eventEndDate: eventEndDate,
    );
    await _validateLinks(
      session,
      authUserId: authUserId,
      goalId: relatedLearningGoalId,
      workspaceId: relatedProjectWorkspaceId,
    );
    await _ensureNoDuplicate(
      session,
      authUserId: authUserId,
      normalizedSourceUrl: normalized.normalizedUrl,
    );

    final now = DateTime.now().toUtc();
    return OpportunityItem.db.insertRow(
      session,
      OpportunityItem(
        authUserId: authUserId,
        title: SkillBridgeAuth.requireText(
          title,
          field: 'title',
          maxLength: _maxTitleLength,
        ),
        organization: SkillBridgeAuth.requireText(
          organization,
          field: 'organization',
          maxLength: _maxOrgLength,
        ),
        description: SkillBridgeAuth.requireText(
          description,
          field: 'description',
          maxLength: _maxDescriptionLength,
        ),
        opportunityKind: opportunityKind,
        technologyDomain: technologyDomain,
        sourceName: SkillBridgeAuth.requireText(
          sourceName,
          field: 'sourceName',
          maxLength: _maxSourceNameLength,
        ),
        sourceUrl: normalized.sourceUrl,
        normalizedSourceUrl: normalized.normalizedUrl,
        applicationDeadline: applicationDeadline?.toUtc(),
        eventStartDate: eventStartDate?.toUtc(),
        eventEndDate: eventEndDate?.toUtc(),
        eligibilityCriteria: SkillBridgeAuth.sanitizeStringList(
          eligibilityCriteria ?? const [],
          field: 'eligibilityCriteria',
          maxItemLength: _maxListItemLength,
        ),
        requiredSkills: SkillBridgeAuth.sanitizeStringList(
          requiredSkills ?? const [],
          field: 'requiredSkills',
          maxItemLength: _maxListItemLength,
        ),
        locationMode: _cleanOptional(
          locationMode,
          field: 'locationMode',
          maxLength: _maxLocationLength,
        ),
        status: status ?? OpportunityStatus.saved,
        // Always assigned server-side; never trusted from client input.
        verificationStatus: EvidenceStatus.sourceProvided,
        applicationNotes: _cleanOptional(
          applicationNotes,
          field: 'applicationNotes',
          maxLength: _maxNotesLength,
        ),
        relatedLearningGoalId: relatedLearningGoalId,
        relatedProjectWorkspaceId: relatedProjectWorkspaceId,
        createdAt: now,
        updatedAt: now,
      ),
    );
  }

  Future<List<OpportunityItem>> list(
    Session session, {
    required String authUserId,
    OpportunityKind? opportunityKind,
    TechnologyDomain? technologyDomain,
    OpportunityStatus? status,
    bool? upcomingOnly,
    int? limit,
    int? offset,
  }) async {
    final safeLimit = limit == null
        ? null
        : (limit < 1 ? 1 : (limit > 200 ? 200 : limit));
    final safeOffset = offset == null ? null : (offset < 0 ? 0 : offset);
    final filterUpcoming = upcomingOnly == true;

    final rows = await OpportunityItem.db.find(
      session,
      where: (t) {
        Expression<dynamic> filter = t.authUserId.equals(authUserId);
        if (opportunityKind != null) {
          filter = filter & t.opportunityKind.equals(opportunityKind);
        }
        if (technologyDomain != null) {
          filter = filter & t.technologyDomain.equals(technologyDomain);
        }
        if (status != null) {
          filter = filter & t.status.equals(status);
        }
        return filter;
      },
      orderBy: (t) => t.applicationDeadline,
      limit: filterUpcoming ? null : safeLimit,
      offset: filterUpcoming ? null : safeOffset,
    );

    if (!filterUpcoming) {
      return rows;
    }

    final now = DateTime.now().toUtc();
    final filtered = rows.where((item) {
      final deadline = item.applicationDeadline?.toUtc();
      return deadline == null || !deadline.isBefore(now);
    });
    final skipped = safeOffset != null ? filtered.skip(safeOffset) : filtered;
    return (safeLimit != null ? skipped.take(safeLimit) : skipped).toList();
  }

  Future<OpportunityItem> getById(
    Session session, {
    required String authUserId,
    required int id,
  }) {
    return _requireOwned(session, authUserId: authUserId, id: id);
  }

  Future<OpportunityItem> update(
    Session session, {
    required String authUserId,
    required int id,
    String? title,
    String? organization,
    String? description,
    OpportunityKind? opportunityKind,
    TechnologyDomain? technologyDomain,
    String? sourceName,
    String? sourceUrl,
    DateTime? applicationDeadline,
    bool? clearApplicationDeadline,
    DateTime? eventStartDate,
    DateTime? eventEndDate,
    List<String>? eligibilityCriteria,
    List<String>? requiredSkills,
    String? locationMode,
    String? applicationNotes,
    int? relatedLearningGoalId,
    bool? clearRelatedLearningGoal,
    int? relatedProjectWorkspaceId,
    bool? clearRelatedProjectWorkspace,
  }) async {
    final existing = await _requireOwned(
      session,
      authUserId: authUserId,
      id: id,
    );
    var sourceFieldsChanged = false;

    if (title != null) {
      existing.title = SkillBridgeAuth.requireText(
        title,
        field: 'title',
        maxLength: _maxTitleLength,
      );
    }
    if (organization != null) {
      final cleaned = SkillBridgeAuth.requireText(
        organization,
        field: 'organization',
        maxLength: _maxOrgLength,
      );
      if (cleaned != existing.organization) sourceFieldsChanged = true;
      existing.organization = cleaned;
    }
    if (description != null) {
      existing.description = SkillBridgeAuth.requireText(
        description,
        field: 'description',
        maxLength: _maxDescriptionLength,
      );
    }
    if (opportunityKind != null) {
      existing.opportunityKind = opportunityKind;
    }
    if (technologyDomain != null) {
      existing.technologyDomain = technologyDomain;
    }
    if (sourceName != null) {
      final cleaned = SkillBridgeAuth.requireText(
        sourceName,
        field: 'sourceName',
        maxLength: _maxSourceNameLength,
      );
      if (cleaned != existing.sourceName) sourceFieldsChanged = true;
      existing.sourceName = cleaned;
    }
    if (sourceUrl != null) {
      final normalized = TechnologyUrlUtils.validateAndNormalize(sourceUrl);
      if (normalized.normalizedUrl != existing.normalizedSourceUrl) {
        await _ensureNoDuplicate(
          session,
          authUserId: authUserId,
          normalizedSourceUrl: normalized.normalizedUrl,
          excludeId: existing.id,
        );
        existing.normalizedSourceUrl = normalized.normalizedUrl;
        sourceFieldsChanged = true;
      }
      existing.sourceUrl = normalized.sourceUrl;
    }
    if (clearApplicationDeadline == true) {
      if (existing.applicationDeadline != null) sourceFieldsChanged = true;
      existing.applicationDeadline = null;
    } else if (applicationDeadline != null) {
      final utc = applicationDeadline.toUtc();
      if (existing.applicationDeadline != utc) sourceFieldsChanged = true;
      existing.applicationDeadline = utc;
    }
    final nextStart = eventStartDate?.toUtc() ?? existing.eventStartDate;
    final nextEnd = eventEndDate?.toUtc() ?? existing.eventEndDate;
    _validateDates(eventStartDate: nextStart, eventEndDate: nextEnd);
    existing.eventStartDate = nextStart;
    existing.eventEndDate = nextEnd;

    if (eligibilityCriteria != null) {
      existing.eligibilityCriteria = SkillBridgeAuth.sanitizeStringList(
        eligibilityCriteria,
        field: 'eligibilityCriteria',
        maxItemLength: _maxListItemLength,
      );
      sourceFieldsChanged = true;
    }
    if (requiredSkills != null) {
      existing.requiredSkills = SkillBridgeAuth.sanitizeStringList(
        requiredSkills,
        field: 'requiredSkills',
        maxItemLength: _maxListItemLength,
      );
    }
    if (locationMode != null) {
      existing.locationMode = _cleanOptional(
        locationMode,
        field: 'locationMode',
        maxLength: _maxLocationLength,
      );
    }
    if (applicationNotes != null) {
      existing.applicationNotes = _cleanOptional(
        applicationNotes,
        field: 'applicationNotes',
        maxLength: _maxNotesLength,
      );
    }

    if (clearRelatedLearningGoal == true) {
      existing.relatedLearningGoalId = null;
    } else if (relatedLearningGoalId != null) {
      await _validateLinks(
        session,
        authUserId: authUserId,
        goalId: relatedLearningGoalId,
      );
      existing.relatedLearningGoalId = relatedLearningGoalId;
    }
    if (clearRelatedProjectWorkspace == true) {
      existing.relatedProjectWorkspaceId = null;
    } else if (relatedProjectWorkspaceId != null) {
      await _validateLinks(
        session,
        authUserId: authUserId,
        workspaceId: relatedProjectWorkspaceId,
      );
      existing.relatedProjectWorkspaceId = relatedProjectWorkspaceId;
    }

    if (sourceFieldsChanged &&
        existing.verificationStatus == EvidenceStatus.verified) {
      existing.verificationStatus = EvidenceStatus.sourceProvided;
    }

    existing.updatedAt = DateTime.now().toUtc();
    return OpportunityItem.db.updateRow(session, existing);
  }

  Future<OpportunityItem> updateStatus(
    Session session, {
    required String authUserId,
    required int id,
    required OpportunityStatus status,
  }) async {
    final existing = await _requireOwned(
      session,
      authUserId: authUserId,
      id: id,
    );
    existing.status = status;
    existing.updatedAt = DateTime.now().toUtc();
    return OpportunityItem.db.updateRow(
      session,
      existing,
      columns: (t) => [t.status, t.updatedAt],
    );
  }

  Future<OpportunityItem> delete(
    Session session, {
    required String authUserId,
    required int id,
  }) async {
    final existing = await _requireOwned(
      session,
      authUserId: authUserId,
      id: id,
    );
    return OpportunityItem.db.deleteRow(session, existing);
  }

  Future<OpportunityAssessment> assessAlignment(
    Session session, {
    required String authUserId,
    required int opportunityId,
  }) async {
    final opp = await _requireOwned(
      session,
      authUserId: authUserId,
      id: opportunityId,
    );
    final profile = await LearnerProfile.db.findFirstRow(
      session,
      where: (t) => t.authUserId.equals(authUserId),
    );
    final skills = await UserSkill.db.find(
      session,
      where: (t) => t.authUserId.equals(authUserId),
    );
    final goals = await LearningGoal.db.find(
      session,
      where: (t) => t.authUserId.equals(authUserId),
    );
    final workspaces = await ProjectWorkspace.db.find(
      session,
      where: (t) => t.authUserId.equals(authUserId),
    );

    return matcher.assess(
      OpportunityMatchingContext(
        authUserId: authUserId,
        nowUtc: DateTime.now().toUtc(),
        opportunity: opp,
        profile: profile,
        skills: skills,
        goals: goals,
        workspaces: workspaces,
      ),
    );
  }

  void _validateDates({
    required DateTime? eventStartDate,
    required DateTime? eventEndDate,
  }) {
    if (eventStartDate != null &&
        eventEndDate != null &&
        eventEndDate.toUtc().isBefore(eventStartDate.toUtc())) {
      throw SkillBridgeException(
        code: 'validation_error',
        message: 'eventEndDate cannot be earlier than eventStartDate.',
        field: 'eventEndDate',
        retryable: false,
      );
    }
  }

  Future<void> _ensureNoDuplicate(
    Session session, {
    required String authUserId,
    required String normalizedSourceUrl,
    int? excludeId,
  }) async {
    final duplicate = await OpportunityItem.db.findFirstRow(
      session,
      where: (t) {
        Expression<dynamic> filter =
            t.authUserId.equals(authUserId) &
            t.normalizedSourceUrl.equals(normalizedSourceUrl);
        if (excludeId != null) {
          filter = filter & t.id.notEquals(excludeId);
        }
        return filter;
      },
    );
    if (duplicate != null) {
      throw SkillBridgeException(
        code: 'duplicate_source_url',
        message: 'An opportunity for this source URL already exists.',
        field: 'sourceUrl',
        retryable: false,
      );
    }
  }

  Future<void> _validateLinks(
    Session session, {
    required String authUserId,
    int? goalId,
    int? workspaceId,
  }) async {
    if (goalId != null) {
      if (goalId <= 0) {
        throw SkillBridgeException(
          code: 'invalid_goal_id',
          message: 'Learning goal ID must be a positive integer.',
          field: 'relatedLearningGoalId',
          retryable: false,
        );
      }
      final goal = await LearningGoal.db.findFirstRow(
        session,
        where: (t) => t.id.equals(goalId) & t.authUserId.equals(authUserId),
      );
      if (goal == null) {
        throw SkillBridgeException(
          code: 'goal_not_found',
          message: 'No learning goal found for ID $goalId.',
          field: 'relatedLearningGoalId',
          retryable: false,
        );
      }
    }
    if (workspaceId != null) {
      if (workspaceId <= 0) {
        throw SkillBridgeException(
          code: 'invalid_workspace_id',
          message: 'Project workspace ID must be a positive integer.',
          field: 'relatedProjectWorkspaceId',
          retryable: false,
        );
      }
      final ws = await ProjectWorkspace.db.findFirstRow(
        session,
        where: (t) =>
            t.id.equals(workspaceId) & t.authUserId.equals(authUserId),
      );
      if (ws == null) {
        throw SkillBridgeException(
          code: 'workspace_not_found',
          message: 'No project workspace found for ID $workspaceId.',
          field: 'relatedProjectWorkspaceId',
          retryable: false,
        );
      }
    }
  }

  Future<OpportunityItem> _requireOwned(
    Session session, {
    required String authUserId,
    required int id,
  }) async {
    if (id <= 0) {
      throw SkillBridgeException(
        code: 'invalid_opportunity_id',
        message: 'Opportunity ID must be a positive integer.',
        field: 'id',
        retryable: false,
      );
    }
    final opp = await OpportunityItem.db.findFirstRow(
      session,
      where: (t) => t.id.equals(id) & t.authUserId.equals(authUserId),
    );
    if (opp == null) {
      throw SkillBridgeException(
        code: 'opportunity_not_found',
        message: 'No opportunity found for ID $id.',
        field: 'id',
        retryable: false,
      );
    }
    return opp;
  }

  String? _cleanOptional(
    String? value, {
    required String field,
    required int maxLength,
  }) {
    if (value == null) return null;
    final cleaned = value.trim();
    if (cleaned.isEmpty) return null;
    if (cleaned.length > maxLength) {
      throw SkillBridgeException(
        code: 'validation_error',
        message: 'The $field field must be $maxLength characters or fewer.',
        field: field,
        retryable: false,
      );
    }
    return cleaned;
  }
}
