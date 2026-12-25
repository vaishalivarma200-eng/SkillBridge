/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:hello_serverpod_client/src/protocol/protocol.dart' as _irfvbxxn;
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import '../opportunity_intelligence/opportunity_kind.dart' as _ipudeltk;
import '../opportunity_intelligence/opportunity_status.dart' as _i54cln05;
import '../technology_intelligence/evidence_status.dart' as _ih073zdh;
import '../technology_intelligence/technology_domain.dart' as _ii6jorda;

abstract class OpportunityItem
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  OpportunityItem._({
    this.id,
    required this.authUserId,
    required this.title,
    required this.organization,
    required this.description,
    required this.opportunityKind,
    required this.technologyDomain,
    required this.sourceName,
    required this.sourceUrl,
    required this.normalizedSourceUrl,
    this.applicationDeadline,
    this.eventStartDate,
    this.eventEndDate,
    required this.eligibilityCriteria,
    required this.requiredSkills,
    this.locationMode,
    _i54cln05.OpportunityStatus? status,
    _ih073zdh.EvidenceStatus? verificationStatus,
    this.applicationNotes,
    this.relatedLearningGoalId,
    this.relatedProjectWorkspaceId,
    required this.createdAt,
    required this.updatedAt,
  }) : status = status ?? _i54cln05.OpportunityStatus.saved,
       verificationStatus =
           verificationStatus ?? _ih073zdh.EvidenceStatus.sourceProvided;

  factory OpportunityItem({
    int? id,
    required String authUserId,
    required String title,
    required String organization,
    required String description,
    required _ipudeltk.OpportunityKind opportunityKind,
    required _ii6jorda.TechnologyDomain technologyDomain,
    required String sourceName,
    required String sourceUrl,
    required String normalizedSourceUrl,
    DateTime? applicationDeadline,
    DateTime? eventStartDate,
    DateTime? eventEndDate,
    required List<String> eligibilityCriteria,
    required List<String> requiredSkills,
    String? locationMode,
    _i54cln05.OpportunityStatus? status,
    _ih073zdh.EvidenceStatus? verificationStatus,
    String? applicationNotes,
    int? relatedLearningGoalId,
    int? relatedProjectWorkspaceId,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _OpportunityItemImpl;

  factory OpportunityItem.fromJson(Map<String, dynamic> jsonSerialization) {
    return OpportunityItem(
      id: jsonSerialization['id'] as int?,
      authUserId: jsonSerialization['authUserId'] as String,
      title: jsonSerialization['title'] as String,
      organization: jsonSerialization['organization'] as String,
      description: jsonSerialization['description'] as String,
      opportunityKind: _ipudeltk.OpportunityKind.fromJson(
        (jsonSerialization['opportunityKind'] as String),
      ),
      technologyDomain: _ii6jorda.TechnologyDomain.fromJson(
        (jsonSerialization['technologyDomain'] as String),
      ),
      sourceName: jsonSerialization['sourceName'] as String,
      sourceUrl: jsonSerialization['sourceUrl'] as String,
      normalizedSourceUrl: jsonSerialization['normalizedSourceUrl'] as String,
      applicationDeadline: jsonSerialization['applicationDeadline'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(
              jsonSerialization['applicationDeadline'],
            ),
      eventStartDate: jsonSerialization['eventStartDate'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(
              jsonSerialization['eventStartDate'],
            ),
      eventEndDate: jsonSerialization['eventEndDate'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(
              jsonSerialization['eventEndDate'],
            ),
      eligibilityCriteria: _irfvbxxn.Protocol().deserialize<List<String>>(
        jsonSerialization['eligibilityCriteria'],
      ),
      requiredSkills: _irfvbxxn.Protocol().deserialize<List<String>>(
        jsonSerialization['requiredSkills'],
      ),
      locationMode: jsonSerialization['locationMode'] as String?,
      status: jsonSerialization['status'] == null
          ? null
          : _i54cln05.OpportunityStatus.fromJson(
              (jsonSerialization['status'] as String),
            ),
      verificationStatus: jsonSerialization['verificationStatus'] == null
          ? null
          : _ih073zdh.EvidenceStatus.fromJson(
              (jsonSerialization['verificationStatus'] as String),
            ),
      applicationNotes: jsonSerialization['applicationNotes'] as String?,
      relatedLearningGoalId: jsonSerialization['relatedLearningGoalId'] as int?,
      relatedProjectWorkspaceId:
          jsonSerialization['relatedProjectWorkspaceId'] as int?,
      createdAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
      updatedAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['updatedAt'],
      ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  String authUserId;

  String title;

  String organization;

  String description;

  _ipudeltk.OpportunityKind opportunityKind;

  _ii6jorda.TechnologyDomain technologyDomain;

  String sourceName;

  String sourceUrl;

  String normalizedSourceUrl;

  DateTime? applicationDeadline;

  DateTime? eventStartDate;

  DateTime? eventEndDate;

  List<String> eligibilityCriteria;

  List<String> requiredSkills;

  String? locationMode;

  _i54cln05.OpportunityStatus status;

  _ih073zdh.EvidenceStatus verificationStatus;

  String? applicationNotes;

  int? relatedLearningGoalId;

  int? relatedProjectWorkspaceId;

  DateTime createdAt;

  DateTime updatedAt;

  /// Returns a shallow copy of this [OpportunityItem]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  OpportunityItem copyWith({
    int? id,
    String? authUserId,
    String? title,
    String? organization,
    String? description,
    _ipudeltk.OpportunityKind? opportunityKind,
    _ii6jorda.TechnologyDomain? technologyDomain,
    String? sourceName,
    String? sourceUrl,
    String? normalizedSourceUrl,
    DateTime? applicationDeadline = const _isc.$UndefinedDateTime(),
    DateTime? eventStartDate = const _isc.$UndefinedDateTime(),
    DateTime? eventEndDate = const _isc.$UndefinedDateTime(),
    List<String>? eligibilityCriteria,
    List<String>? requiredSkills,
    String? locationMode,
    _i54cln05.OpportunityStatus? status,
    _ih073zdh.EvidenceStatus? verificationStatus,
    String? applicationNotes,
    int? relatedLearningGoalId,
    int? relatedProjectWorkspaceId,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'OpportunityItem',
      if (id != null) 'id': id,
      'authUserId': authUserId,
      'title': title,
      'organization': organization,
      'description': description,
      'opportunityKind': opportunityKind.toJson(),
      'technologyDomain': technologyDomain.toJson(),
      'sourceName': sourceName,
      'sourceUrl': sourceUrl,
      'normalizedSourceUrl': normalizedSourceUrl,
      if (applicationDeadline != null)
        'applicationDeadline': applicationDeadline?.toJson(),
      if (eventStartDate != null) 'eventStartDate': eventStartDate?.toJson(),
      if (eventEndDate != null) 'eventEndDate': eventEndDate?.toJson(),
      'eligibilityCriteria': eligibilityCriteria.toJson(),
      'requiredSkills': requiredSkills.toJson(),
      if (locationMode != null) 'locationMode': locationMode,
      'status': status.toJson(),
      'verificationStatus': verificationStatus.toJson(),
      if (applicationNotes != null) 'applicationNotes': applicationNotes,
      if (relatedLearningGoalId != null)
        'relatedLearningGoalId': relatedLearningGoalId,
      if (relatedProjectWorkspaceId != null)
        'relatedProjectWorkspaceId': relatedProjectWorkspaceId,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'OpportunityItem',
      if (id != null) 'id': id,
      'authUserId': authUserId,
      'title': title,
      'organization': organization,
      'description': description,
      'opportunityKind': opportunityKind.toJson(),
      'technologyDomain': technologyDomain.toJson(),
      'sourceName': sourceName,
      'sourceUrl': sourceUrl,
      'normalizedSourceUrl': normalizedSourceUrl,
      if (applicationDeadline != null)
        'applicationDeadline': applicationDeadline?.toJson(),
      if (eventStartDate != null) 'eventStartDate': eventStartDate?.toJson(),
      if (eventEndDate != null) 'eventEndDate': eventEndDate?.toJson(),
      'eligibilityCriteria': eligibilityCriteria.toJson(),
      'requiredSkills': requiredSkills.toJson(),
      if (locationMode != null) 'locationMode': locationMode,
      'status': status.toJson(),
      'verificationStatus': verificationStatus.toJson(),
      if (applicationNotes != null) 'applicationNotes': applicationNotes,
      if (relatedLearningGoalId != null)
        'relatedLearningGoalId': relatedLearningGoalId,
      if (relatedProjectWorkspaceId != null)
        'relatedProjectWorkspaceId': relatedProjectWorkspaceId,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _OpportunityItemImpl extends OpportunityItem {
  _OpportunityItemImpl({
    int? id,
    required String authUserId,
    required String title,
    required String organization,
    required String description,
    required _ipudeltk.OpportunityKind opportunityKind,
    required _ii6jorda.TechnologyDomain technologyDomain,
    required String sourceName,
    required String sourceUrl,
    required String normalizedSourceUrl,
    DateTime? applicationDeadline,
    DateTime? eventStartDate,
    DateTime? eventEndDate,
    required List<String> eligibilityCriteria,
    required List<String> requiredSkills,
    String? locationMode,
    _i54cln05.OpportunityStatus? status,
    _ih073zdh.EvidenceStatus? verificationStatus,
    String? applicationNotes,
    int? relatedLearningGoalId,
    int? relatedProjectWorkspaceId,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) : super._(
         id: id,
         authUserId: authUserId,
         title: title,
         organization: organization,
         description: description,
         opportunityKind: opportunityKind,
         technologyDomain: technologyDomain,
         sourceName: sourceName,
         sourceUrl: sourceUrl,
         normalizedSourceUrl: normalizedSourceUrl,
         applicationDeadline: applicationDeadline,
         eventStartDate: eventStartDate,
         eventEndDate: eventEndDate,
         eligibilityCriteria: eligibilityCriteria,
         requiredSkills: requiredSkills,
         locationMode: locationMode,
         status: status,
         verificationStatus: verificationStatus,
         applicationNotes: applicationNotes,
         relatedLearningGoalId: relatedLearningGoalId,
         relatedProjectWorkspaceId: relatedProjectWorkspaceId,
         createdAt: createdAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [OpportunityItem]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  OpportunityItem copyWith({
    Object? id = _Undefined,
    String? authUserId,
    String? title,
    String? organization,
    String? description,
    _ipudeltk.OpportunityKind? opportunityKind,
    _ii6jorda.TechnologyDomain? technologyDomain,
    String? sourceName,
    String? sourceUrl,
    String? normalizedSourceUrl,
    DateTime? applicationDeadline = const _isc.$UndefinedDateTime(),
    DateTime? eventStartDate = const _isc.$UndefinedDateTime(),
    DateTime? eventEndDate = const _isc.$UndefinedDateTime(),
    List<String>? eligibilityCriteria,
    List<String>? requiredSkills,
    Object? locationMode = _Undefined,
    _i54cln05.OpportunityStatus? status,
    _ih073zdh.EvidenceStatus? verificationStatus,
    Object? applicationNotes = _Undefined,
    Object? relatedLearningGoalId = _Undefined,
    Object? relatedProjectWorkspaceId = _Undefined,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return OpportunityItem(
      id: id is int? ? id : this.id,
      authUserId: authUserId ?? this.authUserId,
      title: title ?? this.title,
      organization: organization ?? this.organization,
      description: description ?? this.description,
      opportunityKind: opportunityKind ?? this.opportunityKind,
      technologyDomain: technologyDomain ?? this.technologyDomain,
      sourceName: sourceName ?? this.sourceName,
      sourceUrl: sourceUrl ?? this.sourceUrl,
      normalizedSourceUrl: normalizedSourceUrl ?? this.normalizedSourceUrl,
      applicationDeadline: applicationDeadline is _isc.UndefinedSentinel
          ? this.applicationDeadline
          : applicationDeadline,
      eventStartDate: eventStartDate is _isc.UndefinedSentinel
          ? this.eventStartDate
          : eventStartDate,
      eventEndDate: eventEndDate is _isc.UndefinedSentinel
          ? this.eventEndDate
          : eventEndDate,
      eligibilityCriteria:
          eligibilityCriteria ??
          this.eligibilityCriteria.map((e0) => e0).toList(),
      requiredSkills:
          requiredSkills ?? this.requiredSkills.map((e0) => e0).toList(),
      locationMode: locationMode is String? ? locationMode : this.locationMode,
      status: status ?? this.status,
      verificationStatus: verificationStatus ?? this.verificationStatus,
      applicationNotes: applicationNotes is String?
          ? applicationNotes
          : this.applicationNotes,
      relatedLearningGoalId: relatedLearningGoalId is int?
          ? relatedLearningGoalId
          : this.relatedLearningGoalId,
      relatedProjectWorkspaceId: relatedProjectWorkspaceId is int?
          ? relatedProjectWorkspaceId
          : this.relatedProjectWorkspaceId,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
