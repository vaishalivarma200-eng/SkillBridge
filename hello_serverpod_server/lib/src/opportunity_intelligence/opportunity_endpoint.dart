import 'package:serverpod/serverpod.dart';

import '../dashboard/dashboard_service.dart';
import '../generated/protocol.dart';
import '../shared/skillbridge_auth.dart';
import 'opportunity_service.dart';
import 'opportunity_sync_service.dart';

/// Authenticated endpoint for Opportunity Intelligence.
///
/// `verificationStatus` is strictly server-controlled and intentionally not
/// exposed as a client-writable parameter.
class OpportunityEndpoint extends Endpoint {
  static const OpportunityService _service = OpportunityService();
  static const OpportunitySyncService _syncService = OpportunitySyncService();

  @override
  bool get requireLogin => true;

  Future<OpportunityItem> createOpportunity(
    Session session, {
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
    final authUserId = SkillBridgeAuth.requireAuthUserId(session);
    final created = await _service.create(
      session,
      authUserId: authUserId,
      title: title,
      organization: organization,
      description: description,
      opportunityKind: opportunityKind,
      technologyDomain: technologyDomain,
      sourceName: sourceName,
      sourceUrl: sourceUrl,
      applicationDeadline: applicationDeadline,
      eventStartDate: eventStartDate,
      eventEndDate: eventEndDate,
      eligibilityCriteria: eligibilityCriteria,
      requiredSkills: requiredSkills,
      locationMode: locationMode,
      status: status,
      applicationNotes: applicationNotes,
      relatedLearningGoalId: relatedLearningGoalId,
      relatedProjectWorkspaceId: relatedProjectWorkspaceId,
    );
    DashboardService.invalidateUser(authUserId);
    return created;
  }

  Future<List<OpportunityItem>> getOpportunities(
    Session session, {
    OpportunityKind? opportunityKind,
    TechnologyDomain? technologyDomain,
    OpportunityStatus? status,
    bool? upcomingOnly,
    int? limit,
    int? offset,
  }) {
    final authUserId = SkillBridgeAuth.requireAuthUserId(session);
    return _service.list(
      session,
      authUserId: authUserId,
      opportunityKind: opportunityKind,
      technologyDomain: technologyDomain,
      status: status,
      upcomingOnly: upcomingOnly,
      limit: limit,
      offset: offset,
    );
  }

  Future<OpportunityItem> getOpportunityById(Session session, int id) {
    final authUserId = SkillBridgeAuth.requireAuthUserId(session);
    return _service.getById(session, authUserId: authUserId, id: id);
  }

  Future<OpportunityItem> updateOpportunity(
    Session session, {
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
  }) {
    final authUserId = SkillBridgeAuth.requireAuthUserId(session);
    return _service.update(
      session,
      authUserId: authUserId,
      id: id,
      title: title,
      organization: organization,
      description: description,
      opportunityKind: opportunityKind,
      technologyDomain: technologyDomain,
      sourceName: sourceName,
      sourceUrl: sourceUrl,
      applicationDeadline: applicationDeadline,
      clearApplicationDeadline: clearApplicationDeadline,
      eventStartDate: eventStartDate,
      eventEndDate: eventEndDate,
      eligibilityCriteria: eligibilityCriteria,
      requiredSkills: requiredSkills,
      locationMode: locationMode,
      applicationNotes: applicationNotes,
      relatedLearningGoalId: relatedLearningGoalId,
      clearRelatedLearningGoal: clearRelatedLearningGoal,
      relatedProjectWorkspaceId: relatedProjectWorkspaceId,
      clearRelatedProjectWorkspace: clearRelatedProjectWorkspace,
    );
  }

  Future<OpportunityItem> updateOpportunityStatus(
    Session session,
    int id,
    OpportunityStatus status,
  ) {
    final authUserId = SkillBridgeAuth.requireAuthUserId(session);
    return _service.updateStatus(
      session,
      authUserId: authUserId,
      id: id,
      status: status,
    );
  }

  Future<OpportunityItem> deleteOpportunity(Session session, int id) {
    final authUserId = SkillBridgeAuth.requireAuthUserId(session);
    return _service.delete(session, authUserId: authUserId, id: id);
  }

  Future<OpportunityAssessment> assessOpportunityAlignment(
    Session session,
    int opportunityId,
  ) {
    final authUserId = SkillBridgeAuth.requireAuthUserId(session);
    return _service.assessAlignment(
      session,
      authUserId: authUserId,
      opportunityId: opportunityId,
    );
  }

  /// Syncs verified public opportunity APIs (hackathons, conferences, OSS,
  /// early-career remote roles, research) for the authenticated user.
  Future<OpportunitySyncSummary> syncPublicOpportunities(Session session) {
    final authUserId = SkillBridgeAuth.requireAuthUserId(session);
    return _syncService.syncForUser(session, authUserId: authUserId);
  }

  /// Returns latest persisted opportunity sync status without network fetches.
  Future<OpportunitySyncSummary> getOpportunitySyncStatus(Session session) {
    final authUserId = SkillBridgeAuth.requireAuthUserId(session);
    return _syncService.getStatus(session, authUserId: authUserId);
  }

  /// Uses Gemini AI to explain fit and unknown eligibility checks for a single
  /// stored opportunity. Never modifies source fields or auto-applies.
  Future<OpportunityItem> explainOpportunityWithAi(
    Session session,
    int opportunityId,
  ) {
    final authUserId = SkillBridgeAuth.requireAuthUserId(session);
    return _syncService.explainWithGemini(
      session,
      authUserId: authUserId,
      opportunityId: opportunityId,
    );
  }
}
