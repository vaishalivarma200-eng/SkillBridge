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
import '../growth_intelligence/growth_milestone_status.dart' as _itnuvvgz;

abstract class GrowthMilestone
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  GrowthMilestone._({
    this.id,
    required this.authUserId,
    required this.title,
    required this.description,
    this.targetDate,
    this.achievedAt,
    _itnuvvgz.GrowthMilestoneStatus? status,
    this.relatedLearningGoalId,
    this.relatedRoadmapStepId,
    this.relatedProjectWorkspaceId,
    this.reflectionNote,
    required this.createdAt,
    required this.updatedAt,
  }) : status = status ?? _itnuvvgz.GrowthMilestoneStatus.planned;

  factory GrowthMilestone({
    int? id,
    required String authUserId,
    required String title,
    required String description,
    DateTime? targetDate,
    DateTime? achievedAt,
    _itnuvvgz.GrowthMilestoneStatus? status,
    int? relatedLearningGoalId,
    int? relatedRoadmapStepId,
    int? relatedProjectWorkspaceId,
    String? reflectionNote,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _GrowthMilestoneImpl;

  factory GrowthMilestone.fromJson(Map<String, dynamic> jsonSerialization) {
    return GrowthMilestone(
      id: jsonSerialization['id'] as int?,
      authUserId: jsonSerialization['authUserId'] as String,
      title: jsonSerialization['title'] as String,
      description: jsonSerialization['description'] as String,
      targetDate: jsonSerialization['targetDate'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['targetDate']),
      achievedAt: jsonSerialization['achievedAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['achievedAt']),
      status: jsonSerialization['status'] == null
          ? null
          : _itnuvvgz.GrowthMilestoneStatus.fromJson(
              (jsonSerialization['status'] as String),
            ),
      relatedLearningGoalId: jsonSerialization['relatedLearningGoalId'] as int?,
      relatedRoadmapStepId: jsonSerialization['relatedRoadmapStepId'] as int?,
      relatedProjectWorkspaceId:
          jsonSerialization['relatedProjectWorkspaceId'] as int?,
      reflectionNote: jsonSerialization['reflectionNote'] as String?,
      createdAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
      updatedAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['updatedAt'],
      ),
    );
  }

  static final t = GrowthMilestoneTable();

  static const db = GrowthMilestoneRepository._();

  @override
  int? id;

  String authUserId;

  String title;

  String description;

  DateTime? targetDate;

  DateTime? achievedAt;

  _itnuvvgz.GrowthMilestoneStatus status;

  int? relatedLearningGoalId;

  int? relatedRoadmapStepId;

  int? relatedProjectWorkspaceId;

  String? reflectionNote;

  DateTime createdAt;

  DateTime updatedAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [GrowthMilestone]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  GrowthMilestone copyWith({
    int? id,
    String? authUserId,
    String? title,
    String? description,
    DateTime? targetDate = const _is.$UndefinedDateTime(),
    DateTime? achievedAt = const _is.$UndefinedDateTime(),
    _itnuvvgz.GrowthMilestoneStatus? status,
    int? relatedLearningGoalId,
    int? relatedRoadmapStepId,
    int? relatedProjectWorkspaceId,
    String? reflectionNote,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'GrowthMilestone',
      if (id != null) 'id': id,
      'authUserId': authUserId,
      'title': title,
      'description': description,
      if (targetDate != null) 'targetDate': targetDate?.toJson(),
      if (achievedAt != null) 'achievedAt': achievedAt?.toJson(),
      'status': status.toJson(),
      if (relatedLearningGoalId != null)
        'relatedLearningGoalId': relatedLearningGoalId,
      if (relatedRoadmapStepId != null)
        'relatedRoadmapStepId': relatedRoadmapStepId,
      if (relatedProjectWorkspaceId != null)
        'relatedProjectWorkspaceId': relatedProjectWorkspaceId,
      if (reflectionNote != null) 'reflectionNote': reflectionNote,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'GrowthMilestone',
      if (id != null) 'id': id,
      'authUserId': authUserId,
      'title': title,
      'description': description,
      if (targetDate != null) 'targetDate': targetDate?.toJson(),
      if (achievedAt != null) 'achievedAt': achievedAt?.toJson(),
      'status': status.toJson(),
      if (relatedLearningGoalId != null)
        'relatedLearningGoalId': relatedLearningGoalId,
      if (relatedRoadmapStepId != null)
        'relatedRoadmapStepId': relatedRoadmapStepId,
      if (relatedProjectWorkspaceId != null)
        'relatedProjectWorkspaceId': relatedProjectWorkspaceId,
      if (reflectionNote != null) 'reflectionNote': reflectionNote,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  static GrowthMilestoneInclude include() {
    return GrowthMilestoneInclude._();
  }

  static GrowthMilestoneIncludeList includeList({
    _is.WhereExpressionBuilder<GrowthMilestoneTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<GrowthMilestoneTable>? orderBy,
    _is.OrderByListBuilder<GrowthMilestoneTable>? orderByList,
    GrowthMilestoneInclude? include,
  }) {
    return GrowthMilestoneIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(GrowthMilestone.t),
      orderByList: orderByList?.call(GrowthMilestone.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _GrowthMilestoneImpl extends GrowthMilestone {
  _GrowthMilestoneImpl({
    int? id,
    required String authUserId,
    required String title,
    required String description,
    DateTime? targetDate,
    DateTime? achievedAt,
    _itnuvvgz.GrowthMilestoneStatus? status,
    int? relatedLearningGoalId,
    int? relatedRoadmapStepId,
    int? relatedProjectWorkspaceId,
    String? reflectionNote,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) : super._(
         id: id,
         authUserId: authUserId,
         title: title,
         description: description,
         targetDate: targetDate,
         achievedAt: achievedAt,
         status: status,
         relatedLearningGoalId: relatedLearningGoalId,
         relatedRoadmapStepId: relatedRoadmapStepId,
         relatedProjectWorkspaceId: relatedProjectWorkspaceId,
         reflectionNote: reflectionNote,
         createdAt: createdAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [GrowthMilestone]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  GrowthMilestone copyWith({
    Object? id = _Undefined,
    String? authUserId,
    String? title,
    String? description,
    DateTime? targetDate = const _is.$UndefinedDateTime(),
    DateTime? achievedAt = const _is.$UndefinedDateTime(),
    _itnuvvgz.GrowthMilestoneStatus? status,
    Object? relatedLearningGoalId = _Undefined,
    Object? relatedRoadmapStepId = _Undefined,
    Object? relatedProjectWorkspaceId = _Undefined,
    Object? reflectionNote = _Undefined,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return GrowthMilestone(
      id: id is int? ? id : this.id,
      authUserId: authUserId ?? this.authUserId,
      title: title ?? this.title,
      description: description ?? this.description,
      targetDate: targetDate is _is.UndefinedSentinel
          ? this.targetDate
          : targetDate,
      achievedAt: achievedAt is _is.UndefinedSentinel
          ? this.achievedAt
          : achievedAt,
      status: status ?? this.status,
      relatedLearningGoalId: relatedLearningGoalId is int?
          ? relatedLearningGoalId
          : this.relatedLearningGoalId,
      relatedRoadmapStepId: relatedRoadmapStepId is int?
          ? relatedRoadmapStepId
          : this.relatedRoadmapStepId,
      relatedProjectWorkspaceId: relatedProjectWorkspaceId is int?
          ? relatedProjectWorkspaceId
          : this.relatedProjectWorkspaceId,
      reflectionNote: reflectionNote is String?
          ? reflectionNote
          : this.reflectionNote,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}

class GrowthMilestoneUpdateTable extends _is.UpdateTable<GrowthMilestoneTable> {
  GrowthMilestoneUpdateTable(super.table);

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

  _is.ColumnValue<DateTime, DateTime> targetDate(DateTime? value) =>
      _is.ColumnValue(
        table.targetDate,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> achievedAt(DateTime? value) =>
      _is.ColumnValue(
        table.achievedAt,
        value,
      );

  _is.ColumnValue<
    _itnuvvgz.GrowthMilestoneStatus,
    _itnuvvgz.GrowthMilestoneStatus
  >
  status(_itnuvvgz.GrowthMilestoneStatus value) => _is.ColumnValue(
    table.status,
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

  _is.ColumnValue<String, String> reflectionNote(String? value) =>
      _is.ColumnValue(
        table.reflectionNote,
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

class GrowthMilestoneTable extends _is.Table<int?> {
  GrowthMilestoneTable({super.tableRelation})
    : super(tableName: 'growth_milestone') {
    updateTable = GrowthMilestoneUpdateTable(this);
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
    targetDate = _is.ColumnDateTime(
      'targetDate',
      this,
    );
    achievedAt = _is.ColumnDateTime(
      'achievedAt',
      this,
    );
    status = _is.ColumnEnum(
      'status',
      this,
      _is.EnumSerialization.byName,
      hasDefault: true,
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
    reflectionNote = _is.ColumnString(
      'reflectionNote',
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

  late final GrowthMilestoneUpdateTable updateTable;

  late final _is.ColumnString authUserId;

  late final _is.ColumnString title;

  late final _is.ColumnString description;

  late final _is.ColumnDateTime targetDate;

  late final _is.ColumnDateTime achievedAt;

  late final _is.ColumnEnum<_itnuvvgz.GrowthMilestoneStatus> status;

  late final _is.ColumnInt relatedLearningGoalId;

  late final _is.ColumnInt relatedRoadmapStepId;

  late final _is.ColumnInt relatedProjectWorkspaceId;

  late final _is.ColumnString reflectionNote;

  late final _is.ColumnDateTime createdAt;

  late final _is.ColumnDateTime updatedAt;

  @override
  List<_is.Column> get columns => [
    id,
    authUserId,
    title,
    description,
    targetDate,
    achievedAt,
    status,
    relatedLearningGoalId,
    relatedRoadmapStepId,
    relatedProjectWorkspaceId,
    reflectionNote,
    createdAt,
    updatedAt,
  ];
}

class GrowthMilestoneInclude extends _is.IncludeObject {
  GrowthMilestoneInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => GrowthMilestone.t;
}

class GrowthMilestoneIncludeList extends _is.IncludeList {
  GrowthMilestoneIncludeList._({
    _is.WhereExpressionBuilder<GrowthMilestoneTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(GrowthMilestone.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => GrowthMilestone.t;
}

class GrowthMilestoneRepository {
  const GrowthMilestoneRepository._();

  /// Returns a list of [GrowthMilestone]s matching the given query parameters.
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
  Future<List<GrowthMilestone>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<GrowthMilestoneTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<GrowthMilestoneTable>? orderBy,
    _is.OrderByListBuilder<GrowthMilestoneTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<GrowthMilestone>(
      where: where?.call(GrowthMilestone.t),
      orderBy: orderBy?.call(GrowthMilestone.t),
      orderByList: orderByList?.call(GrowthMilestone.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [GrowthMilestone]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `GrowthMilestone.t`.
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
  _ida.Stream<List<GrowthMilestone>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<GrowthMilestoneTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<GrowthMilestoneTable>? orderBy,
    _is.OrderByListBuilder<GrowthMilestoneTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<GrowthMilestone>(
      where: where?.call(GrowthMilestone.t),
      orderBy: orderBy?.call(GrowthMilestone.t),
      orderByList: orderByList?.call(GrowthMilestone.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [GrowthMilestone] matching the given query parameters.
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
  Future<GrowthMilestone?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<GrowthMilestoneTable>? where,
    int? offset,
    _is.OrderByBuilder<GrowthMilestoneTable>? orderBy,
    _is.OrderByListBuilder<GrowthMilestoneTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<GrowthMilestone>(
      where: where?.call(GrowthMilestone.t),
      orderBy: orderBy?.call(GrowthMilestone.t),
      orderByList: orderByList?.call(GrowthMilestone.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [GrowthMilestone] by its [id] or null if no such row exists.
  Future<GrowthMilestone?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<GrowthMilestone>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [GrowthMilestone]s in the list and returns the inserted rows.
  ///
  /// The returned [GrowthMilestone]s will have their `id` fields set.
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
  Future<List<GrowthMilestone>> insert(
    _is.DatabaseSession session,
    List<GrowthMilestone> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<GrowthMilestone>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [GrowthMilestone] and returns the inserted row.
  ///
  /// The returned [GrowthMilestone] will have its `id` field set.
  Future<GrowthMilestone> insertRow(
    _is.DatabaseSession session,
    GrowthMilestone row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<GrowthMilestone>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [GrowthMilestone]s in the list and returns the resulting rows.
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
  /// The returned [GrowthMilestone]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<GrowthMilestone>> upsert(
    _is.DatabaseSession session,
    List<GrowthMilestone> rows, {
    required _is.ColumnSelections<GrowthMilestoneTable> conflictColumns,
    _is.ColumnSelections<GrowthMilestoneTable>? updateColumns,
    _is.WhereExpressionBuilder<GrowthMilestoneTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<GrowthMilestone>(
      rows,
      conflictColumns: conflictColumns(GrowthMilestone.t),
      updateColumns: updateColumns?.call(GrowthMilestone.t),
      updateWhere: updateWhere?.call(GrowthMilestone.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [GrowthMilestone] and returns the resulting row.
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
  /// The returned [GrowthMilestone] will have its `id` field set.
  Future<GrowthMilestone?> upsertRow(
    _is.DatabaseSession session,
    GrowthMilestone row, {
    required _is.ColumnSelections<GrowthMilestoneTable> conflictColumns,
    _is.ColumnSelections<GrowthMilestoneTable>? updateColumns,
    _is.WhereExpressionBuilder<GrowthMilestoneTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<GrowthMilestone>(
      row,
      conflictColumns: conflictColumns(GrowthMilestone.t),
      updateColumns: updateColumns?.call(GrowthMilestone.t),
      updateWhere: updateWhere?.call(GrowthMilestone.t),
      transaction: transaction,
    );
  }

  /// Updates all [GrowthMilestone]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<GrowthMilestone>> update(
    _is.DatabaseSession session,
    List<GrowthMilestone> rows, {
    _is.ColumnSelections<GrowthMilestoneTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<GrowthMilestone>(
      rows,
      columns: columns?.call(GrowthMilestone.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [GrowthMilestone]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<GrowthMilestone> updateRow(
    _is.DatabaseSession session,
    GrowthMilestone row, {
    _is.ColumnSelections<GrowthMilestoneTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<GrowthMilestone>(
      row,
      columns: columns?.call(GrowthMilestone.t),
      transaction: transaction,
    );
  }

  /// Updates a single [GrowthMilestone] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<GrowthMilestone?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<GrowthMilestoneUpdateTable>
    columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<GrowthMilestone>(
      id,
      columnValues: columnValues(GrowthMilestone.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [GrowthMilestone]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<GrowthMilestone>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<GrowthMilestoneUpdateTable>
    columnValues,
    required _is.WhereExpressionBuilder<GrowthMilestoneTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<GrowthMilestoneTable>? orderBy,
    _is.OrderByListBuilder<GrowthMilestoneTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<GrowthMilestone>(
      columnValues: columnValues(GrowthMilestone.t.updateTable),
      where: where(GrowthMilestone.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(GrowthMilestone.t),
      orderByList: orderByList?.call(GrowthMilestone.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [GrowthMilestone]s in the list and returns the deleted rows.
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
  Future<List<GrowthMilestone>> delete(
    _is.DatabaseSession session,
    List<GrowthMilestone> rows, {
    _is.OrderByBuilder<GrowthMilestoneTable>? orderBy,
    _is.OrderByListBuilder<GrowthMilestoneTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<GrowthMilestone>(
      rows,
      orderBy: orderBy?.call(GrowthMilestone.t),
      orderByList: orderByList?.call(GrowthMilestone.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [GrowthMilestone].
  Future<GrowthMilestone> deleteRow(
    _is.DatabaseSession session,
    GrowthMilestone row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<GrowthMilestone>(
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
  Future<List<GrowthMilestone>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<GrowthMilestoneTable> where,
    _is.OrderByBuilder<GrowthMilestoneTable>? orderBy,
    _is.OrderByListBuilder<GrowthMilestoneTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<GrowthMilestone>(
      where: where(GrowthMilestone.t),
      orderBy: orderBy?.call(GrowthMilestone.t),
      orderByList: orderByList?.call(GrowthMilestone.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<GrowthMilestoneTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<GrowthMilestone>(
      where: where?.call(GrowthMilestone.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [GrowthMilestone] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<GrowthMilestoneTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<GrowthMilestone>(
      where: where(GrowthMilestone.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
