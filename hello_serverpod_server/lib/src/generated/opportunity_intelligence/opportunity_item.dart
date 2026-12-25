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
import 'dart:async' as _ida;
import 'package:hello_serverpod_server/src/generated/protocol.dart'
    as _ihk6okpt;
import 'package:serverpod/serverpod.dart' as _is;
import '../opportunity_intelligence/opportunity_kind.dart' as _ipudeltk;
import '../opportunity_intelligence/opportunity_status.dart' as _i54cln05;
import '../technology_intelligence/evidence_status.dart' as _ih073zdh;
import '../technology_intelligence/technology_domain.dart' as _ii6jorda;

abstract class OpportunityItem
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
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
          : _is.DateTimeJsonExtension.fromJson(
              jsonSerialization['applicationDeadline'],
            ),
      eventStartDate: jsonSerialization['eventStartDate'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(
              jsonSerialization['eventStartDate'],
            ),
      eventEndDate: jsonSerialization['eventEndDate'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(
              jsonSerialization['eventEndDate'],
            ),
      eligibilityCriteria: _ihk6okpt.Protocol().deserialize<List<String>>(
        jsonSerialization['eligibilityCriteria'],
      ),
      requiredSkills: _ihk6okpt.Protocol().deserialize<List<String>>(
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
      createdAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
      updatedAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['updatedAt'],
      ),
    );
  }

  static final t = OpportunityItemTable();

  static const db = OpportunityItemRepository._();

  @override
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

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [OpportunityItem]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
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
    DateTime? applicationDeadline = const _is.$UndefinedDateTime(),
    DateTime? eventStartDate = const _is.$UndefinedDateTime(),
    DateTime? eventEndDate = const _is.$UndefinedDateTime(),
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

  static OpportunityItemInclude include() {
    return OpportunityItemInclude._();
  }

  static OpportunityItemIncludeList includeList({
    _is.WhereExpressionBuilder<OpportunityItemTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<OpportunityItemTable>? orderBy,
    _is.OrderByListBuilder<OpportunityItemTable>? orderByList,
    OpportunityItemInclude? include,
  }) {
    return OpportunityItemIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(OpportunityItem.t),
      orderByList: orderByList?.call(OpportunityItem.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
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
  @_is.useResult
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
    DateTime? applicationDeadline = const _is.$UndefinedDateTime(),
    DateTime? eventStartDate = const _is.$UndefinedDateTime(),
    DateTime? eventEndDate = const _is.$UndefinedDateTime(),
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
      applicationDeadline: applicationDeadline is _is.UndefinedSentinel
          ? this.applicationDeadline
          : applicationDeadline,
      eventStartDate: eventStartDate is _is.UndefinedSentinel
          ? this.eventStartDate
          : eventStartDate,
      eventEndDate: eventEndDate is _is.UndefinedSentinel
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

class OpportunityItemUpdateTable extends _is.UpdateTable<OpportunityItemTable> {
  OpportunityItemUpdateTable(super.table);

  _is.ColumnValue<String, String> authUserId(String value) => _is.ColumnValue(
    table.authUserId,
    value,
  );

  _is.ColumnValue<String, String> title(String value) => _is.ColumnValue(
    table.title,
    value,
  );

  _is.ColumnValue<String, String> organization(String value) => _is.ColumnValue(
    table.organization,
    value,
  );

  _is.ColumnValue<String, String> description(String value) => _is.ColumnValue(
    table.description,
    value,
  );

  _is.ColumnValue<_ipudeltk.OpportunityKind, _ipudeltk.OpportunityKind>
  opportunityKind(_ipudeltk.OpportunityKind value) => _is.ColumnValue(
    table.opportunityKind,
    value,
  );

  _is.ColumnValue<_ii6jorda.TechnologyDomain, _ii6jorda.TechnologyDomain>
  technologyDomain(_ii6jorda.TechnologyDomain value) => _is.ColumnValue(
    table.technologyDomain,
    value,
  );

  _is.ColumnValue<String, String> sourceName(String value) => _is.ColumnValue(
    table.sourceName,
    value,
  );

  _is.ColumnValue<String, String> sourceUrl(String value) => _is.ColumnValue(
    table.sourceUrl,
    value,
  );

  _is.ColumnValue<String, String> normalizedSourceUrl(String value) =>
      _is.ColumnValue(
        table.normalizedSourceUrl,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> applicationDeadline(DateTime? value) =>
      _is.ColumnValue(
        table.applicationDeadline,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> eventStartDate(DateTime? value) =>
      _is.ColumnValue(
        table.eventStartDate,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> eventEndDate(DateTime? value) =>
      _is.ColumnValue(
        table.eventEndDate,
        value,
      );

  _is.ColumnValue<List<String>, List<String>> eligibilityCriteria(
    List<String> value,
  ) => _is.ColumnValue(
    table.eligibilityCriteria,
    value,
  );

  _is.ColumnValue<List<String>, List<String>> requiredSkills(
    List<String> value,
  ) => _is.ColumnValue(
    table.requiredSkills,
    value,
  );

  _is.ColumnValue<String, String> locationMode(String? value) =>
      _is.ColumnValue(
        table.locationMode,
        value,
      );

  _is.ColumnValue<_i54cln05.OpportunityStatus, _i54cln05.OpportunityStatus>
  status(_i54cln05.OpportunityStatus value) => _is.ColumnValue(
    table.status,
    value,
  );

  _is.ColumnValue<_ih073zdh.EvidenceStatus, _ih073zdh.EvidenceStatus>
  verificationStatus(_ih073zdh.EvidenceStatus value) => _is.ColumnValue(
    table.verificationStatus,
    value,
  );

  _is.ColumnValue<String, String> applicationNotes(String? value) =>
      _is.ColumnValue(
        table.applicationNotes,
        value,
      );

  _is.ColumnValue<int, int> relatedLearningGoalId(int? value) =>
      _is.ColumnValue(
        table.relatedLearningGoalId,
        value,
      );

  _is.ColumnValue<int, int> relatedProjectWorkspaceId(int? value) =>
      _is.ColumnValue(
        table.relatedProjectWorkspaceId,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _is.ColumnValue(
        table.createdAt,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> updatedAt(DateTime value) =>
      _is.ColumnValue(
        table.updatedAt,
        value,
      );
}

class OpportunityItemTable extends _is.Table<int?> {
  OpportunityItemTable({super.tableRelation})
    : super(tableName: 'opportunity_item') {
    updateTable = OpportunityItemUpdateTable(this);
    authUserId = _is.ColumnString(
      'authUserId',
      this,
    );
    title = _is.ColumnString(
      'title',
      this,
    );
    organization = _is.ColumnString(
      'organization',
      this,
    );
    description = _is.ColumnString(
      'description',
      this,
    );
    opportunityKind = _is.ColumnEnum(
      'opportunityKind',
      this,
      _is.EnumSerialization.byName,
    );
    technologyDomain = _is.ColumnEnum(
      'technologyDomain',
      this,
      _is.EnumSerialization.byName,
    );
    sourceName = _is.ColumnString(
      'sourceName',
      this,
    );
    sourceUrl = _is.ColumnString(
      'sourceUrl',
      this,
    );
    normalizedSourceUrl = _is.ColumnString(
      'normalizedSourceUrl',
      this,
    );
    applicationDeadline = _is.ColumnDateTime(
      'applicationDeadline',
      this,
    );
    eventStartDate = _is.ColumnDateTime(
      'eventStartDate',
      this,
    );
    eventEndDate = _is.ColumnDateTime(
      'eventEndDate',
      this,
    );
    eligibilityCriteria = _is.ColumnSerializable<List<String>>(
      'eligibilityCriteria',
      this,
    );
    requiredSkills = _is.ColumnSerializable<List<String>>(
      'requiredSkills',
      this,
    );
    locationMode = _is.ColumnString(
      'locationMode',
      this,
    );
    status = _is.ColumnEnum(
      'status',
      this,
      _is.EnumSerialization.byName,
      hasDefault: true,
    );
    verificationStatus = _is.ColumnEnum(
      'verificationStatus',
      this,
      _is.EnumSerialization.byName,
      hasDefault: true,
    );
    applicationNotes = _is.ColumnString(
      'applicationNotes',
      this,
    );
    relatedLearningGoalId = _is.ColumnInt(
      'relatedLearningGoalId',
      this,
    );
    relatedProjectWorkspaceId = _is.ColumnInt(
      'relatedProjectWorkspaceId',
      this,
    );
    createdAt = _is.ColumnDateTime(
      'createdAt',
      this,
    );
    updatedAt = _is.ColumnDateTime(
      'updatedAt',
      this,
    );
  }

  late final OpportunityItemUpdateTable updateTable;

  late final _is.ColumnString authUserId;

  late final _is.ColumnString title;

  late final _is.ColumnString organization;

  late final _is.ColumnString description;

  late final _is.ColumnEnum<_ipudeltk.OpportunityKind> opportunityKind;

  late final _is.ColumnEnum<_ii6jorda.TechnologyDomain> technologyDomain;

  late final _is.ColumnString sourceName;

  late final _is.ColumnString sourceUrl;

  late final _is.ColumnString normalizedSourceUrl;

  late final _is.ColumnDateTime applicationDeadline;

  late final _is.ColumnDateTime eventStartDate;

  late final _is.ColumnDateTime eventEndDate;

  late final _is.ColumnSerializable<List<String>> eligibilityCriteria;

  late final _is.ColumnSerializable<List<String>> requiredSkills;

  late final _is.ColumnString locationMode;

  late final _is.ColumnEnum<_i54cln05.OpportunityStatus> status;

  late final _is.ColumnEnum<_ih073zdh.EvidenceStatus> verificationStatus;

  late final _is.ColumnString applicationNotes;

  late final _is.ColumnInt relatedLearningGoalId;

  late final _is.ColumnInt relatedProjectWorkspaceId;

  late final _is.ColumnDateTime createdAt;

  late final _is.ColumnDateTime updatedAt;

  @override
  List<_is.Column> get columns => [
    id,
    authUserId,
    title,
    organization,
    description,
    opportunityKind,
    technologyDomain,
    sourceName,
    sourceUrl,
    normalizedSourceUrl,
    applicationDeadline,
    eventStartDate,
    eventEndDate,
    eligibilityCriteria,
    requiredSkills,
    locationMode,
    status,
    verificationStatus,
    applicationNotes,
    relatedLearningGoalId,
    relatedProjectWorkspaceId,
    createdAt,
    updatedAt,
  ];
}

class OpportunityItemInclude extends _is.IncludeObject {
  OpportunityItemInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => OpportunityItem.t;
}

class OpportunityItemIncludeList extends _is.IncludeList {
  OpportunityItemIncludeList._({
    _is.WhereExpressionBuilder<OpportunityItemTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(OpportunityItem.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => OpportunityItem.t;
}

class OpportunityItemRepository {
  const OpportunityItemRepository._();

  /// Returns a list of [OpportunityItem]s matching the given query parameters.
  ///
  /// Use [where] to specify which items to include in the return value.
  /// If none is specified, all items will be returned.
  ///
  /// To specify the order of the items use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// The maximum number of items can be set by [limit]. If no limit is set,
  /// all items matching the query will be returned.
  ///
  /// [offset] defines how many items to skip, after which [limit] (or all)
  /// items are read from the database.
  ///
  /// ```dart
  /// var persons = await Persons.db.find(
  ///   session,
  ///   where: (t) => t.lastName.equals('Jones'),
  ///   orderBy: (t) => t.firstName,
  ///   limit: 100,
  /// );
  /// ```
  Future<List<OpportunityItem>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<OpportunityItemTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<OpportunityItemTable>? orderBy,
    _is.OrderByListBuilder<OpportunityItemTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<OpportunityItem>(
      where: where?.call(OpportunityItem.t),
      orderBy: orderBy?.call(OpportunityItem.t),
      orderByList: orderByList?.call(OpportunityItem.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [OpportunityItem]s matching the given query parameters every time the
  /// source tables are modified.
  ///
  /// Use [where] to specify which items to include in the return value.
  /// If none is specified, all items will be returned.
  ///
  /// To specify the order of the items use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// The maximum number of items can be set by [limit]. If no limit is set,
  /// all items matching the query will be returned.
  ///
  /// [offset] defines how many items to skip, after which [limit] (or all)
  /// items are read from the database.
  ///
  /// Use [throttle] to specify the minimum interval between queries. It can
  /// also be set to `null`, in which case the stream will only be throttled
  /// when its subscription is paused.
  ///
  /// Source tables are collected from the queried table, [where], [orderBy],
  /// [orderByList], and the [include] graph. [alsoTriggerOnTables] is added
  /// to that set. Pass [Table] instances such as `OpportunityItem.t`.
  ///
  /// Raw [Expression] SQL is not inspected. Tables referenced only in raw
  /// SQL must be passed via [alsoTriggerOnTables].
  ///
  /// The stream always reads committed state and never joins an ambient
  /// [Transaction]. Emissions for a write fire after that write commits.
  ///
  /// Currently only supported on SQLite. Calling this method on PostgreSQL
  /// throws an [UnsupportedError].
  ///
  /// ```dart
  /// var subscription = Persons.db.watch(
  ///   session,
  ///   where: (t) => t.lastName.equals('Jones'),
  ///   orderBy: (t) => t.firstName,
  ///   limit: 100,
  /// ).listen((persons) {
  ///   // Handle the latest matching rows.
  /// });
  /// ```
  _ida.Stream<List<OpportunityItem>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<OpportunityItemTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<OpportunityItemTable>? orderBy,
    _is.OrderByListBuilder<OpportunityItemTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<OpportunityItem>(
      where: where?.call(OpportunityItem.t),
      orderBy: orderBy?.call(OpportunityItem.t),
      orderByList: orderByList?.call(OpportunityItem.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [OpportunityItem] matching the given query parameters.
  ///
  /// Use [where] to specify which items to include in the return value.
  /// If none is specified, all items will be returned.
  ///
  /// To specify the order use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// [offset] defines how many items to skip, after which the next one will be picked.
  ///
  /// ```dart
  /// var youngestPerson = await Persons.db.findFirstRow(
  ///   session,
  ///   where: (t) => t.lastName.equals('Jones'),
  ///   orderBy: (t) => t.age,
  /// );
  /// ```
  Future<OpportunityItem?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<OpportunityItemTable>? where,
    int? offset,
    _is.OrderByBuilder<OpportunityItemTable>? orderBy,
    _is.OrderByListBuilder<OpportunityItemTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<OpportunityItem>(
      where: where?.call(OpportunityItem.t),
      orderBy: orderBy?.call(OpportunityItem.t),
      orderByList: orderByList?.call(OpportunityItem.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [OpportunityItem] by its [id] or null if no such row exists.
  Future<OpportunityItem?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<OpportunityItem>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [OpportunityItem]s in the list and returns the inserted rows.
  ///
  /// The returned [OpportunityItem]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// insert, none of the rows will be inserted.
  ///
  /// If [ignoreConflicts] is set to `true`, rows that conflict with existing
  /// rows are silently skipped, and only the successfully inserted rows are
  /// returned.
  ///
  /// If [noReturn] is set to `true`, the inserted rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<OpportunityItem>> insert(
    _is.DatabaseSession session,
    List<OpportunityItem> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<OpportunityItem>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [OpportunityItem] and returns the inserted row.
  ///
  /// The returned [OpportunityItem] will have its `id` field set.
  Future<OpportunityItem> insertRow(
    _is.DatabaseSession session,
    OpportunityItem row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<OpportunityItem>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [OpportunityItem]s in the list and returns the resulting rows.
  ///
  /// If a row conflicts on the given [conflictColumns], the existing row is
  /// updated with the new values. Otherwise, a new row is inserted.
  ///
  /// If [updateColumns] is provided, only those columns will be updated on
  /// conflict. If null, all non-conflict, non-id columns are updated.
  ///
  /// If [updateWhere] is provided, the update only applies to rows matching the
  /// given expression. Conflicting rows that don't match are skipped and not
  /// returned, so the resulting list may be shorter than [rows].
  ///
  /// The returned [OpportunityItem]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<OpportunityItem>> upsert(
    _is.DatabaseSession session,
    List<OpportunityItem> rows, {
    required _is.ColumnSelections<OpportunityItemTable> conflictColumns,
    _is.ColumnSelections<OpportunityItemTable>? updateColumns,
    _is.WhereExpressionBuilder<OpportunityItemTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<OpportunityItem>(
      rows,
      conflictColumns: conflictColumns(OpportunityItem.t),
      updateColumns: updateColumns?.call(OpportunityItem.t),
      updateWhere: updateWhere?.call(OpportunityItem.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [OpportunityItem] and returns the resulting row.
  ///
  /// If the row conflicts on the given [conflictColumns], the existing row is
  /// updated. Otherwise, a new row is inserted.
  ///
  /// If [updateColumns] is provided, only those columns will be updated on
  /// conflict. If null, all non-conflict, non-id columns are updated.
  ///
  /// If [updateWhere] is provided, the update only applies when the existing
  /// row matches the expression. Returns `null` if no row was affected — for
  /// example when [updateWhere] does not match the conflicting row.
  ///
  /// The returned [OpportunityItem] will have its `id` field set.
  Future<OpportunityItem?> upsertRow(
    _is.DatabaseSession session,
    OpportunityItem row, {
    required _is.ColumnSelections<OpportunityItemTable> conflictColumns,
    _is.ColumnSelections<OpportunityItemTable>? updateColumns,
    _is.WhereExpressionBuilder<OpportunityItemTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<OpportunityItem>(
      row,
      conflictColumns: conflictColumns(OpportunityItem.t),
      updateColumns: updateColumns?.call(OpportunityItem.t),
      updateWhere: updateWhere?.call(OpportunityItem.t),
      transaction: transaction,
    );
  }

  /// Updates all [OpportunityItem]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<OpportunityItem>> update(
    _is.DatabaseSession session,
    List<OpportunityItem> rows, {
    _is.ColumnSelections<OpportunityItemTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<OpportunityItem>(
      rows,
      columns: columns?.call(OpportunityItem.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [OpportunityItem]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<OpportunityItem> updateRow(
    _is.DatabaseSession session,
    OpportunityItem row, {
    _is.ColumnSelections<OpportunityItemTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<OpportunityItem>(
      row,
      columns: columns?.call(OpportunityItem.t),
      transaction: transaction,
    );
  }

  /// Updates a single [OpportunityItem] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<OpportunityItem?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<OpportunityItemUpdateTable>
    columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<OpportunityItem>(
      id,
      columnValues: columnValues(OpportunityItem.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [OpportunityItem]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<OpportunityItem>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<OpportunityItemUpdateTable>
    columnValues,
    required _is.WhereExpressionBuilder<OpportunityItemTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<OpportunityItemTable>? orderBy,
    _is.OrderByListBuilder<OpportunityItemTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<OpportunityItem>(
      columnValues: columnValues(OpportunityItem.t.updateTable),
      where: where(OpportunityItem.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(OpportunityItem.t),
      orderByList: orderByList?.call(OpportunityItem.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [OpportunityItem]s in the list and returns the deleted rows.
  ///
  /// To specify the order of the returned rows use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// This is an atomic operation, meaning that if one of the rows fail to
  /// be deleted, none of the rows will be deleted.
  ///
  /// If [noReturn] is set to `true`, the deleted rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<OpportunityItem>> delete(
    _is.DatabaseSession session,
    List<OpportunityItem> rows, {
    _is.OrderByBuilder<OpportunityItemTable>? orderBy,
    _is.OrderByListBuilder<OpportunityItemTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<OpportunityItem>(
      rows,
      orderBy: orderBy?.call(OpportunityItem.t),
      orderByList: orderByList?.call(OpportunityItem.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [OpportunityItem].
  Future<OpportunityItem> deleteRow(
    _is.DatabaseSession session,
    OpportunityItem row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<OpportunityItem>(
      row,
      transaction: transaction,
    );
  }

  /// Deletes all rows matching the [where] expression.
  ///
  /// To specify the order of the returned rows use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// If [noReturn] is set to `true`, the deleted rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<OpportunityItem>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<OpportunityItemTable> where,
    _is.OrderByBuilder<OpportunityItemTable>? orderBy,
    _is.OrderByListBuilder<OpportunityItemTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<OpportunityItem>(
      where: where(OpportunityItem.t),
      orderBy: orderBy?.call(OpportunityItem.t),
      orderByList: orderByList?.call(OpportunityItem.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<OpportunityItemTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<OpportunityItem>(
      where: where?.call(OpportunityItem.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [OpportunityItem] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<OpportunityItemTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<OpportunityItem>(
      where: where(OpportunityItem.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
