import 'package:hello_serverpod_client/hello_serverpod_client.dart';

import '../core/api_error.dart';

/// Thin repository wrapping authenticated `client.opportunity` operations.
///
/// `verificationStatus` is strictly server-controlled and never sent by client.
class OpportunityRepository {
  final Client _client;

  OpportunityRepository({required this._client});

  Future<List<OpportunityItem>> getOpportunities({
    OpportunityKind? opportunityKind,
    TechnologyDomain? technologyDomain,
    OpportunityStatus? status,
    bool? upcomingOnly,
  }) async {
    try {
      return await _client.opportunity.getOpportunities(
        opportunityKind: opportunityKind,
        technologyDomain: technologyDomain,
        status: status,
        upcomingOnly: upcomingOnly,
      );
    } catch (e) {
      throw ApiError.from(e);
    }
  }

  Future<OpportunityItem> getOpportunityById(int id) async {
    try {
      return await _client.opportunity.getOpportunityById(id);
    } catch (e) {
      throw ApiError.from(e);
    }
  }

  Future<OpportunityItem> createOpportunity({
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
    try {
      return await _client.opportunity.createOpportunity(
        title: title.trim(),
        organization: organization.trim(),
        description: description.trim(),
        opportunityKind: opportunityKind,
        technologyDomain: technologyDomain,
        sourceName: sourceName.trim(),
        sourceUrl: sourceUrl.trim(),
        applicationDeadline: applicationDeadline,
        eventStartDate: eventStartDate,
        eventEndDate: eventEndDate,
        eligibilityCriteria: eligibilityCriteria,
        requiredSkills: requiredSkills,
        locationMode: _emptyToNull(locationMode),
        status: status,
        applicationNotes: _emptyToNull(applicationNotes),
        relatedLearningGoalId: relatedLearningGoalId,
        relatedProjectWorkspaceId: relatedProjectWorkspaceId,
      );
    } catch (e) {
      throw ApiError.from(e);
    }
  }

  Future<OpportunityItem> updateOpportunity({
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
    List<String>? eligibilityCriteria,
    List<String>? requiredSkills,
    String? locationMode,
    String? applicationNotes,
  }) async {
    try {
      return await _client.opportunity.updateOpportunity(
        id: id,
        title: title?.trim(),
        organization: organization?.trim(),
        description: description?.trim(),
        opportunityKind: opportunityKind,
        technologyDomain: technologyDomain,
        sourceName: sourceName?.trim(),
        sourceUrl: sourceUrl?.trim(),
        applicationDeadline: applicationDeadline,
        clearApplicationDeadline: clearApplicationDeadline,
        eligibilityCriteria: eligibilityCriteria,
        requiredSkills: requiredSkills,
        locationMode: _emptyToNull(locationMode),
        applicationNotes: _emptyToNull(applicationNotes),
      );
    } catch (e) {
      throw ApiError.from(e);
    }
  }

  Future<OpportunityItem> updateStatus(int id, OpportunityStatus status) async {
    try {
      return await _client.opportunity.updateOpportunityStatus(id, status);
    } catch (e) {
      throw ApiError.from(e);
    }
  }

  Future<OpportunityItem> deleteOpportunity(int id) async {
    try {
      return await _client.opportunity.deleteOpportunity(id);
    } catch (e) {
      throw ApiError.from(e);
    }
  }

  Future<OpportunityAssessment> assessAlignment(int opportunityId) async {
    try {
      return await _client.opportunity.assessOpportunityAlignment(
        opportunityId,
      );
    } catch (e) {
      throw ApiError.from(e);
    }
  }

  Future<OpportunitySyncSummary> syncPublicOpportunities() async {
    try {
      return await _client.opportunity.syncPublicOpportunities();
    } catch (e) {
      throw ApiError.from(e);
    }
  }

  Future<OpportunitySyncSummary> getSyncStatus() async {
    try {
      return await _client.opportunity.getOpportunitySyncStatus();
    } catch (e) {
      throw ApiError.from(e);
    }
  }

  Future<OpportunityItem> explainWithAi(int opportunityId) async {
    try {
      return await _client.opportunity.explainOpportunityWithAi(opportunityId);
    } catch (e) {
      throw ApiError.from(e);
    }
  }

  String? _emptyToNull(String? value) {
    final trimmed = value?.trim();
    if (trimmed == null || trimmed.isEmpty) return null;
    return trimmed;
  }
}
