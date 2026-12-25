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
import 'package:serverpod/serverpod.dart' as _is;
import '../profile/skill_evidence_type.dart' as _imjhsfbh;
import '../profile/skill_verification_status.dart' as _i7p2rhcl;

abstract class GrowthEvidence
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  GrowthEvidence._({
    this.id,
    required this.authUserId,
    required this.title,
    required this.description,
    required this.evidenceType,
    this.evidenceReference,
    _i7p2rhcl.SkillVerificationStatus? verificationStatus,
    this.userFeedbackNote,
    this.relatedSkillId,
    this.relatedLearningGoalId,
    this.relatedRoadmapStepId,
    this.relatedProjectWorkspaceId,
    this.relatedMilestoneId,
    required this.submittedAt,
    required this.updatedAt,
  }) : verificationStatus =
           verificationStatus ?? _i7p2rhcl.SkillVerificationStatus.selfReported;

  factory GrowthEvidence({
    int? id,
    required String authUserId,
    required String title,
    required String description,
    required _imjhsfbh.SkillEvidenceType evidenceType,
    String? evidenceReference,
    _i7p2rhcl.SkillVerificationStatus? verificationStatus,
    String? userFeedbackNote,
    int? relatedSkillId,
    int? relatedLearningGoalId,
    int? relatedRoadmapStepId,
    int? relatedProjectWorkspaceId,
    int? relatedMilestoneId,
    required DateTime submittedAt,
    required DateTime updatedAt,
  }) = _GrowthEvidenceImpl;

  factory GrowthEvidence.fromJson(Map<String, dynamic> jsonSerialization) {
    return GrowthEvidence(
      id: jsonSerialization['id'] as int?,
      authUserId: jsonSerialization['authUserId'] as String,
      title: jsonSerialization['title'] as String,
      description: jsonSerialization['description'] as String,
      evidenceType: _imjhsfbh.SkillEvidenceType.fromJson(
        (jsonSerialization['evidenceType'] as String),
      ),
      evidenceReference: jsonSerialization['evidenceReference'] as String?,
      verificationStatus: jsonSerialization['verificationStatus'] == null
          ? null
          : _i7p2rhcl.SkillVerificationStatus.fromJson(
              (jsonSerialization['verificationStatus'] as String),
            ),
      userFeedbackNote: jsonSerialization['userFeedbackNote'] as String?,
      relatedSkillId: jsonSerialization['relatedSkillId'] as int?,
      relatedLearningGoalId: jsonSerialization['relatedLearningGoalId'] as int?,
      relatedRoadmapStepId: jsonSerialization['relatedRoadmapStepId'] as int?,
      relatedProjectWorkspaceId:
          jsonSerialization['relatedProjectWorkspaceId'] as int?,
      relatedMilestoneId: jsonSerialization['relatedMilestoneId'] as int?,
      submittedAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['submittedAt'],
      ),
      updatedAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['updatedAt'],
      ),
    );
  }

  static final t = GrowthEvidenceTable();

  static const db = GrowthEvidenceRepository._();

  @override
  int? id;

  String authUserId;

  String title;

  String description;

  _imjhsfbh.SkillEvidenceType evidenceType;

  String? evidenceReference;

  _i7p2rhcl.SkillVerificationStatus verificationStatus;

  String? userFeedbackNote;

  int? relatedSkillId;

  int? relatedLearningGoalId;

  int? relatedRoadmapStepId;

  int? relatedProjectWorkspaceId;

  int? relatedMilestoneId;

  DateTime submittedAt;

  DateTime updatedAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [GrowthEvidence]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  GrowthEvidence copyWith({
    int? id,
    String? authUserId,
    String? title,
    String? description,
    _imjhsfbh.SkillEvidenceType? evidenceType,
    String? evidenceReference,
    _i7p2rhcl.SkillVerificationStatus? verificationStatus,
    String? userFeedbackNote,
    int? relatedSkillId,
    int? relatedLearningGoalId,
    int? relatedRoadmapStepId,
    int? relatedProjectWorkspaceId,
    int? relatedMilestoneId,
    DateTime? submittedAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'GrowthEvidence',
      if (id != null) 'id': id,
      'authUserId': authUserId,
      'title': title,
      'description': description,
      'evidenceType': evidenceType.toJson(),
      if (evidenceReference != null) 'evidenceReference': evidenceReference,
      'verificationStatus': verificationStatus.toJson(),
      if (userFeedbackNote != null) 'userFeedbackNote': userFeedbackNote,
      if (relatedSkillId != null) 'relatedSkillId': relatedSkillId,
      if (relatedLearningGoalId != null)
        'relatedLearningGoalId': relatedLearningGoalId,
      if (relatedRoadmapStepId != null)
        'relatedRoadmapStepId': relatedRoadmapStepId,
      if (relatedProjectWorkspaceId != null)
        'relatedProjectWorkspaceId': relatedProjectWorkspaceId,
      if (relatedMilestoneId != null) 'relatedMilestoneId': relatedMilestoneId,
      'submittedAt': submittedAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'GrowthEvidence',
      if (id != null) 'id': id,
      'authUserId': authUserId,
      'title': title,
      'description': description,
      'evidenceType': evidenceType.toJson(),
      if (evidenceReference != null) 'evidenceReference': evidenceReference,
      'verificationStatus': verificationStatus.toJson(),
      if (userFeedbackNote != null) 'userFeedbackNote': userFeedbackNote,
      if (relatedSkillId != null) 'relatedSkillId': relatedSkillId,
      if (relatedLearningGoalId != null)
        'relatedLearningGoalId': relatedLearningGoalId,
      if (relatedRoadmapStepId != null)
        'relatedRoadmapStepId': relatedRoadmapStepId,
      if (relatedProjectWorkspaceId != null)
        'relatedProjectWorkspaceId': relatedProjectWorkspaceId,
      if (relatedMilestoneId != null) 'relatedMilestoneId': relatedMilestoneId,
      'submittedAt': submittedAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  static GrowthEvidenceInclude include() {
    return GrowthEvidenceInclude._();
  }

  static GrowthEvidenceIncludeList includeList({
    _is.WhereExpressionBuilder<GrowthEvidenceTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<GrowthEvidenceTable>? orderBy,
    _is.OrderByListBuilder<GrowthEvidenceTable>? orderByList,
    GrowthEvidenceInclude? include,
  }) {
    return GrowthEvidenceIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(GrowthEvidence.t),
      orderByList: orderByList?.call(GrowthEvidence.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _GrowthEvidenceImpl extends GrowthEvidence {
  _GrowthEvidenceImpl({
    int? id,
    required String authUserId,
    required String title,
    required String description,
    required _imjhsfbh.SkillEvidenceType evidenceType,
    String? evidenceReference,
    _i7p2rhcl.SkillVerificationStatus? verificationStatus,
    String? userFeedbackNote,
    int? relatedSkillId,
    int? relatedLearningGoalId,
    int? relatedRoadmapStepId,
    int? relatedProjectWorkspaceId,
    int? relatedMilestoneId,
    required DateTime submittedAt,
    required DateTime updatedAt,
  }) : super._(
         id: id,
         authUserId: authUserId,
         title: title,
         description: description,
         evidenceType: evidenceType,
         evidenceReference: evidenceReference,
         verificationStatus: verificationStatus,
         userFeedbackNote: userFeedbackNote,
         relatedSkillId: relatedSkillId,
         relatedLearningGoalId: relatedLearningGoalId,
         relatedRoadmapStepId: relatedRoadmapStepId,
         relatedProjectWorkspaceId: relatedProjectWorkspaceId,
         relatedMilestoneId: relatedMilestoneId,
         submittedAt: submittedAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [GrowthEvidence]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  GrowthEvidence copyWith({
    Object? id = _Undefined,
    String? authUserId,
    String? title,
    String? description,
    _imjhsfbh.SkillEvidenceType? evidenceType,
    Object? evidenceReference = _Undefined,
    _i7p2rhcl.SkillVerificationStatus? verificationStatus,
    Object? userFeedbackNote = _Undefined,
    Object? relatedSkillId = _Undefined,
    Object? relatedLearningGoalId = _Undefined,
    Object? relatedRoadmapStepId = _Undefined,
    Object? relatedProjectWorkspaceId = _Undefined,
    Object? relatedMilestoneId = _Undefined,
    DateTime? submittedAt,
    DateTime? updatedAt,
  }) {
    return GrowthEvidence(
      id: id is int? ? id : this.id,
      authUserId: authUserId ?? this.authUserId,
      title: title ?? this.title,
      description: description ?? this.description,
      evidenceType: evidenceType ?? this.evidenceType,
      evidenceReference: evidenceReference is String?
          ? evidenceReference
          : this.evidenceReference,
      verificationStatus: verificationStatus ?? this.verificationStatus,
      userFeedbackNote: userFeedbackNote is String?
          ? userFeedbackNote
          : this.userFeedbackNote,
      relatedSkillId: relatedSkillId is int?
          ? relatedSkillId
          : this.relatedSkillId,
      relatedLearningGoalId: relatedLearningGoalId is int?
          ? relatedLearningGoalId
          : this.relatedLearningGoalId,
      relatedRoadmapStepId: relatedRoadmapStepId is int?
          ? relatedRoadmapStepId
          : this.relatedRoadmapStepId,
      relatedProjectWorkspaceId: relatedProjectWorkspaceId is int?
          ? relatedProjectWorkspaceId
          : this.relatedProjectWorkspaceId,
      relatedMilestoneId: relatedMilestoneId is int?
          ? relatedMilestoneId
          : this.relatedMilestoneId,
      submittedAt: submittedAt ?? this.submittedAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}

class GrowthEvidenceUpdateTable extends _is.UpdateTable<GrowthEvidenceTable> {
  GrowthEvidenceUpdateTable(super.table);

  _is.ColumnValue<String, String> authUserId(String value) => _is.ColumnValue(
    table.authUserId,
    value,
  );

  _is.ColumnValue<String, String> title(String value) => _is.ColumnValue(
    table.title,
    value,
  );

  _is.ColumnValue<String, String> description(String value) => _is.ColumnValue(
    table.description,
    value,
  );

  _is.ColumnValue<_imjhsfbh.SkillEvidenceType, _imjhsfbh.SkillEvidenceType>
  evidenceType(_imjhsfbh.SkillEvidenceType value) => _is.ColumnValue(
    table.evidenceType,
    value,
  );

  _is.ColumnValue<String, String> evidenceReference(String? value) =>
      _is.ColumnValue(
        table.evidenceReference,
        value,
      );

  _is.ColumnValue<
    _i7p2rhcl.SkillVerificationStatus,
    _i7p2rhcl.SkillVerificationStatus
  >
  verificationStatus(_i7p2rhcl.SkillVerificationStatus value) =>
      _is.ColumnValue(
        table.verificationStatus,
        value,
      );

  _is.ColumnValue<String, String> userFeedbackNote(String? value) =>
      _is.ColumnValue(
        table.userFeedbackNote,
        value,
      );

  _is.ColumnValue<int, int> relatedSkillId(int? value) => _is.ColumnValue(
    table.relatedSkillId,
    value,
  );

  _is.ColumnValue<int, int> relatedLearningGoalId(int? value) =>
      _is.ColumnValue(
        table.relatedLearningGoalId,
        value,
      );

  _is.ColumnValue<int, int> relatedRoadmapStepId(int? value) => _is.ColumnValue(
    table.relatedRoadmapStepId,
    value,
  );

  _is.ColumnValue<int, int> relatedProjectWorkspaceId(int? value) =>
      _is.ColumnValue(
        table.relatedProjectWorkspaceId,
        value,
      );

  _is.ColumnValue<int, int> relatedMilestoneId(int? value) => _is.ColumnValue(
    table.relatedMilestoneId,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> submittedAt(DateTime value) =>
      _is.ColumnValue(
        table.submittedAt,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> updatedAt(DateTime value) =>
      _is.ColumnValue(
        table.updatedAt,
        value,
      );
}

class GrowthEvidenceTable extends _is.Table<int?> {
  GrowthEvidenceTable({super.tableRelation})
    : super(tableName: 'growth_evidence') {
    updateTable = GrowthEvidenceUpdateTable(this);
    authUserId = _is.ColumnString(
      'authUserId',
      this,
    );
    title = _is.ColumnString(
      'title',
      this,
    );
    description = _is.ColumnString(
      'description',
      this,
    );
    evidenceType = _is.ColumnEnum(
      'evidenceType',
      this,
      _is.EnumSerialization.byName,
    );
    evidenceReference = _is.ColumnString(
      'evidenceReference',
      this,
    );
    verificationStatus = _is.ColumnEnum(
      'verificationStatus',
      this,
      _is.EnumSerialization.byName,
      hasDefault: true,
    );
    userFeedbackNote = _is.ColumnString(
      'userFeedbackNote',
      this,
    );
    relatedSkillId = _is.ColumnInt(
      'relatedSkillId',
      this,
    );
    relatedLearningGoalId = _is.ColumnInt(
      'relatedLearningGoalId',
      this,
    );
    relatedRoadmapStepId = _is.ColumnInt(
      'relatedRoadmapStepId',
      this,
    );
    relatedProjectWorkspaceId = _is.ColumnInt(
      'relatedProjectWorkspaceId',
      this,
    );
    relatedMilestoneId = _is.ColumnInt(
      'relatedMilestoneId',
      this,
    );
    submittedAt = _is.ColumnDateTime(
      'submittedAt',
      this,
    );
    updatedAt = _is.ColumnDateTime(
      'updatedAt',
      this,
    );
  }

  late final GrowthEvidenceUpdateTable updateTable;

  late final _is.ColumnString authUserId;

  late final _is.ColumnString title;

  late final _is.ColumnString description;

  late final _is.ColumnEnum<_imjhsfbh.SkillEvidenceType> evidenceType;

  late final _is.ColumnString evidenceReference;

  late final _is.ColumnEnum<_i7p2rhcl.SkillVerificationStatus>
  verificationStatus;

  late final _is.ColumnString userFeedbackNote;

  late final _is.ColumnInt relatedSkillId;

  late final _is.ColumnInt relatedLearningGoalId;

  late final _is.ColumnInt relatedRoadmapStepId;

  late final _is.ColumnInt relatedProjectWorkspaceId;

  late final _is.ColumnInt relatedMilestoneId;

  late final _is.ColumnDateTime submittedAt;

  late final _is.ColumnDateTime updatedAt;

  @override
  List<_is.Column> get columns => [
    id,
    authUserId,
    title,
    description,
    evidenceType,
    evidenceReference,
    verificationStatus,
    userFeedbackNote,
    relatedSkillId,
    relatedLearningGoalId,
    relatedRoadmapStepId,
    relatedProjectWorkspaceId,
    relatedMilestoneId,
    submittedAt,
    updatedAt,
  ];
}

class GrowthEvidenceInclude extends _is.IncludeObject {
  GrowthEvidenceInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => GrowthEvidence.t;
}

class GrowthEvidenceIncludeList extends _is.IncludeList {
  GrowthEvidenceIncludeList._({
    _is.WhereExpressionBuilder<GrowthEvidenceTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(GrowthEvidence.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => GrowthEvidence.t;
}

class GrowthEvidenceRepository {
  const GrowthEvidenceRepository._();

  /// Returns a list of [GrowthEvidence]s matching the given query parameters.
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
  Future<List<GrowthEvidence>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<GrowthEvidenceTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<GrowthEvidenceTable>? orderBy,
    _is.OrderByListBuilder<GrowthEvidenceTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<GrowthEvidence>(
      where: where?.call(GrowthEvidence.t),
      orderBy: orderBy?.call(GrowthEvidence.t),
      orderByList: orderByList?.call(GrowthEvidence.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [GrowthEvidence]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `GrowthEvidence.t`.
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
  _ida.Stream<List<GrowthEvidence>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<GrowthEvidenceTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<GrowthEvidenceTable>? orderBy,
    _is.OrderByListBuilder<GrowthEvidenceTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<GrowthEvidence>(
      where: where?.call(GrowthEvidence.t),
      orderBy: orderBy?.call(GrowthEvidence.t),
      orderByList: orderByList?.call(GrowthEvidence.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [GrowthEvidence] matching the given query parameters.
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
  Future<GrowthEvidence?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<GrowthEvidenceTable>? where,
    int? offset,
    _is.OrderByBuilder<GrowthEvidenceTable>? orderBy,
    _is.OrderByListBuilder<GrowthEvidenceTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<GrowthEvidence>(
      where: where?.call(GrowthEvidence.t),
      orderBy: orderBy?.call(GrowthEvidence.t),
      orderByList: orderByList?.call(GrowthEvidence.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [GrowthEvidence] by its [id] or null if no such row exists.
  Future<GrowthEvidence?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<GrowthEvidence>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [GrowthEvidence]s in the list and returns the inserted rows.
  ///
  /// The returned [GrowthEvidence]s will have their `id` fields set.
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
  Future<List<GrowthEvidence>> insert(
    _is.DatabaseSession session,
    List<GrowthEvidence> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<GrowthEvidence>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [GrowthEvidence] and returns the inserted row.
  ///
  /// The returned [GrowthEvidence] will have its `id` field set.
  Future<GrowthEvidence> insertRow(
    _is.DatabaseSession session,
    GrowthEvidence row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<GrowthEvidence>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [GrowthEvidence]s in the list and returns the resulting rows.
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
  /// The returned [GrowthEvidence]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<GrowthEvidence>> upsert(
    _is.DatabaseSession session,
    List<GrowthEvidence> rows, {
    required _is.ColumnSelections<GrowthEvidenceTable> conflictColumns,
    _is.ColumnSelections<GrowthEvidenceTable>? updateColumns,
    _is.WhereExpressionBuilder<GrowthEvidenceTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<GrowthEvidence>(
      rows,
      conflictColumns: conflictColumns(GrowthEvidence.t),
      updateColumns: updateColumns?.call(GrowthEvidence.t),
      updateWhere: updateWhere?.call(GrowthEvidence.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [GrowthEvidence] and returns the resulting row.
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
  /// The returned [GrowthEvidence] will have its `id` field set.
  Future<GrowthEvidence?> upsertRow(
    _is.DatabaseSession session,
    GrowthEvidence row, {
    required _is.ColumnSelections<GrowthEvidenceTable> conflictColumns,
    _is.ColumnSelections<GrowthEvidenceTable>? updateColumns,
    _is.WhereExpressionBuilder<GrowthEvidenceTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<GrowthEvidence>(
      row,
      conflictColumns: conflictColumns(GrowthEvidence.t),
      updateColumns: updateColumns?.call(GrowthEvidence.t),
      updateWhere: updateWhere?.call(GrowthEvidence.t),
      transaction: transaction,
    );
  }

  /// Updates all [GrowthEvidence]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<GrowthEvidence>> update(
    _is.DatabaseSession session,
    List<GrowthEvidence> rows, {
    _is.ColumnSelections<GrowthEvidenceTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<GrowthEvidence>(
      rows,
      columns: columns?.call(GrowthEvidence.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [GrowthEvidence]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<GrowthEvidence> updateRow(
    _is.DatabaseSession session,
    GrowthEvidence row, {
    _is.ColumnSelections<GrowthEvidenceTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<GrowthEvidence>(
      row,
      columns: columns?.call(GrowthEvidence.t),
      transaction: transaction,
    );
  }

  /// Updates a single [GrowthEvidence] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<GrowthEvidence?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<GrowthEvidenceUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<GrowthEvidence>(
      id,
      columnValues: columnValues(GrowthEvidence.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [GrowthEvidence]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<GrowthEvidence>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<GrowthEvidenceUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<GrowthEvidenceTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<GrowthEvidenceTable>? orderBy,
    _is.OrderByListBuilder<GrowthEvidenceTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<GrowthEvidence>(
      columnValues: columnValues(GrowthEvidence.t.updateTable),
      where: where(GrowthEvidence.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(GrowthEvidence.t),
      orderByList: orderByList?.call(GrowthEvidence.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [GrowthEvidence]s in the list and returns the deleted rows.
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
  Future<List<GrowthEvidence>> delete(
    _is.DatabaseSession session,
    List<GrowthEvidence> rows, {
    _is.OrderByBuilder<GrowthEvidenceTable>? orderBy,
    _is.OrderByListBuilder<GrowthEvidenceTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<GrowthEvidence>(
      rows,
      orderBy: orderBy?.call(GrowthEvidence.t),
      orderByList: orderByList?.call(GrowthEvidence.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [GrowthEvidence].
  Future<GrowthEvidence> deleteRow(
    _is.DatabaseSession session,
    GrowthEvidence row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<GrowthEvidence>(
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
  Future<List<GrowthEvidence>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<GrowthEvidenceTable> where,
    _is.OrderByBuilder<GrowthEvidenceTable>? orderBy,
    _is.OrderByListBuilder<GrowthEvidenceTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<GrowthEvidence>(
      where: where(GrowthEvidence.t),
      orderBy: orderBy?.call(GrowthEvidence.t),
      orderByList: orderByList?.call(GrowthEvidence.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<GrowthEvidenceTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<GrowthEvidence>(
      where: where?.call(GrowthEvidence.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [GrowthEvidence] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<GrowthEvidenceTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<GrowthEvidence>(
      where: where(GrowthEvidence.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
