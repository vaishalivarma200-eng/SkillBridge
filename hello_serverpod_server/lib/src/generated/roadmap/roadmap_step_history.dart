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
import '../roadmap/roadmap_step_status.dart' as _i6a1pvxp;

abstract class RoadmapStepHistory
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  RoadmapStepHistory._({
    this.id,
    required this.roadmapId,
    required this.stepId,
    required this.authUserId,
    this.previousStatus,
    required this.newStatus,
    this.note,
    this.evidenceSnapshot,
    required this.changedAt,
  });

  factory RoadmapStepHistory({
    int? id,
    required int roadmapId,
    required int stepId,
    required String authUserId,
    _i6a1pvxp.RoadmapStepStatus? previousStatus,
    required _i6a1pvxp.RoadmapStepStatus newStatus,
    String? note,
    String? evidenceSnapshot,
    required DateTime changedAt,
  }) = _RoadmapStepHistoryImpl;

  factory RoadmapStepHistory.fromJson(Map<String, dynamic> jsonSerialization) {
    return RoadmapStepHistory(
      id: jsonSerialization['id'] as int?,
      roadmapId: jsonSerialization['roadmapId'] as int,
      stepId: jsonSerialization['stepId'] as int,
      authUserId: jsonSerialization['authUserId'] as String,
      previousStatus: jsonSerialization['previousStatus'] == null
          ? null
          : _i6a1pvxp.RoadmapStepStatus.fromJson(
              (jsonSerialization['previousStatus'] as String),
            ),
      newStatus: _i6a1pvxp.RoadmapStepStatus.fromJson(
        (jsonSerialization['newStatus'] as String),
      ),
      note: jsonSerialization['note'] as String?,
      evidenceSnapshot: jsonSerialization['evidenceSnapshot'] as String?,
      changedAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['changedAt'],
      ),
    );
  }

  static final t = RoadmapStepHistoryTable();

  static const db = RoadmapStepHistoryRepository._();

  @override
  int? id;

  int roadmapId;

  int stepId;

  String authUserId;

  _i6a1pvxp.RoadmapStepStatus? previousStatus;

  _i6a1pvxp.RoadmapStepStatus newStatus;

  String? note;

  String? evidenceSnapshot;

  DateTime changedAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [RoadmapStepHistory]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  RoadmapStepHistory copyWith({
    int? id,
    int? roadmapId,
    int? stepId,
    String? authUserId,
    _i6a1pvxp.RoadmapStepStatus? previousStatus,
    _i6a1pvxp.RoadmapStepStatus? newStatus,
    String? note,
    String? evidenceSnapshot,
    DateTime? changedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'RoadmapStepHistory',
      if (id != null) 'id': id,
      'roadmapId': roadmapId,
      'stepId': stepId,
      'authUserId': authUserId,
      if (previousStatus != null) 'previousStatus': previousStatus?.toJson(),
      'newStatus': newStatus.toJson(),
      if (note != null) 'note': note,
      if (evidenceSnapshot != null) 'evidenceSnapshot': evidenceSnapshot,
      'changedAt': changedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'RoadmapStepHistory',
      if (id != null) 'id': id,
      'roadmapId': roadmapId,
      'stepId': stepId,
      'authUserId': authUserId,
      if (previousStatus != null) 'previousStatus': previousStatus?.toJson(),
      'newStatus': newStatus.toJson(),
      if (note != null) 'note': note,
      if (evidenceSnapshot != null) 'evidenceSnapshot': evidenceSnapshot,
      'changedAt': changedAt.toJson(),
    };
  }

  static RoadmapStepHistoryInclude include() {
    return RoadmapStepHistoryInclude._();
  }

  static RoadmapStepHistoryIncludeList includeList({
    _is.WhereExpressionBuilder<RoadmapStepHistoryTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<RoadmapStepHistoryTable>? orderBy,
    _is.OrderByListBuilder<RoadmapStepHistoryTable>? orderByList,
    RoadmapStepHistoryInclude? include,
  }) {
    return RoadmapStepHistoryIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(RoadmapStepHistory.t),
      orderByList: orderByList?.call(RoadmapStepHistory.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _RoadmapStepHistoryImpl extends RoadmapStepHistory {
  _RoadmapStepHistoryImpl({
    int? id,
    required int roadmapId,
    required int stepId,
    required String authUserId,
    _i6a1pvxp.RoadmapStepStatus? previousStatus,
    required _i6a1pvxp.RoadmapStepStatus newStatus,
    String? note,
    String? evidenceSnapshot,
    required DateTime changedAt,
  }) : super._(
         id: id,
         roadmapId: roadmapId,
         stepId: stepId,
         authUserId: authUserId,
         previousStatus: previousStatus,
         newStatus: newStatus,
         note: note,
         evidenceSnapshot: evidenceSnapshot,
         changedAt: changedAt,
       );

  /// Returns a shallow copy of this [RoadmapStepHistory]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  RoadmapStepHistory copyWith({
    Object? id = _Undefined,
    int? roadmapId,
    int? stepId,
    String? authUserId,
    Object? previousStatus = _Undefined,
    _i6a1pvxp.RoadmapStepStatus? newStatus,
    Object? note = _Undefined,
    Object? evidenceSnapshot = _Undefined,
    DateTime? changedAt,
  }) {
    return RoadmapStepHistory(
      id: id is int? ? id : this.id,
      roadmapId: roadmapId ?? this.roadmapId,
      stepId: stepId ?? this.stepId,
      authUserId: authUserId ?? this.authUserId,
      previousStatus: previousStatus is _i6a1pvxp.RoadmapStepStatus?
          ? previousStatus
          : this.previousStatus,
      newStatus: newStatus ?? this.newStatus,
      note: note is String? ? note : this.note,
      evidenceSnapshot: evidenceSnapshot is String?
          ? evidenceSnapshot
          : this.evidenceSnapshot,
      changedAt: changedAt ?? this.changedAt,
    );
  }
}

class RoadmapStepHistoryUpdateTable
    extends _is.UpdateTable<RoadmapStepHistoryTable> {
  RoadmapStepHistoryUpdateTable(super.table);

  _is.ColumnValue<int, int> roadmapId(int value) => _is.ColumnValue(
    table.roadmapId,
    value,
  );

  _is.ColumnValue<int, int> stepId(int value) => _is.ColumnValue(
    table.stepId,
    value,
  );

  _is.ColumnValue<String, String> authUserId(String value) => _is.ColumnValue(
    table.authUserId,
    value,
  );

  _is.ColumnValue<_i6a1pvxp.RoadmapStepStatus, _i6a1pvxp.RoadmapStepStatus>
  previousStatus(_i6a1pvxp.RoadmapStepStatus? value) => _is.ColumnValue(
    table.previousStatus,
    value,
  );

  _is.ColumnValue<_i6a1pvxp.RoadmapStepStatus, _i6a1pvxp.RoadmapStepStatus>
  newStatus(_i6a1pvxp.RoadmapStepStatus value) => _is.ColumnValue(
    table.newStatus,
    value,
  );

  _is.ColumnValue<String, String> note(String? value) => _is.ColumnValue(
    table.note,
    value,
  );

  _is.ColumnValue<String, String> evidenceSnapshot(String? value) =>
      _is.ColumnValue(
        table.evidenceSnapshot,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> changedAt(DateTime value) =>
      _is.ColumnValue(
        table.changedAt,
        value,
      );
}

class RoadmapStepHistoryTable extends _is.Table<int?> {
  RoadmapStepHistoryTable({super.tableRelation})
    : super(tableName: 'roadmap_step_history') {
    updateTable = RoadmapStepHistoryUpdateTable(this);
    roadmapId = _is.ColumnInt(
      'roadmapId',
      this,
    );
    stepId = _is.ColumnInt(
      'stepId',
      this,
    );
    authUserId = _is.ColumnString(
      'authUserId',
      this,
    );
    previousStatus = _is.ColumnEnum(
      'previousStatus',
      this,
      _is.EnumSerialization.byName,
    );
    newStatus = _is.ColumnEnum(
      'newStatus',
      this,
      _is.EnumSerialization.byName,
    );
    note = _is.ColumnString(
      'note',
      this,
    );
    evidenceSnapshot = _is.ColumnString(
      'evidenceSnapshot',
      this,
    );
    changedAt = _is.ColumnDateTime(
      'changedAt',
      this,
    );
  }

  late final RoadmapStepHistoryUpdateTable updateTable;

  late final _is.ColumnInt roadmapId;

  late final _is.ColumnInt stepId;

  late final _is.ColumnString authUserId;

  late final _is.ColumnEnum<_i6a1pvxp.RoadmapStepStatus> previousStatus;

  late final _is.ColumnEnum<_i6a1pvxp.RoadmapStepStatus> newStatus;

  late final _is.ColumnString note;

  late final _is.ColumnString evidenceSnapshot;

  late final _is.ColumnDateTime changedAt;

  @override
  List<_is.Column> get columns => [
    id,
    roadmapId,
    stepId,
    authUserId,
    previousStatus,
    newStatus,
    note,
    evidenceSnapshot,
    changedAt,
  ];
}

class RoadmapStepHistoryInclude extends _is.IncludeObject {
  RoadmapStepHistoryInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => RoadmapStepHistory.t;
}

class RoadmapStepHistoryIncludeList extends _is.IncludeList {
  RoadmapStepHistoryIncludeList._({
    _is.WhereExpressionBuilder<RoadmapStepHistoryTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(RoadmapStepHistory.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => RoadmapStepHistory.t;
}

class RoadmapStepHistoryRepository {
  const RoadmapStepHistoryRepository._();

  /// Returns a list of [RoadmapStepHistory]s matching the given query parameters.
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
  Future<List<RoadmapStepHistory>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<RoadmapStepHistoryTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<RoadmapStepHistoryTable>? orderBy,
    _is.OrderByListBuilder<RoadmapStepHistoryTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<RoadmapStepHistory>(
      where: where?.call(RoadmapStepHistory.t),
      orderBy: orderBy?.call(RoadmapStepHistory.t),
      orderByList: orderByList?.call(RoadmapStepHistory.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [RoadmapStepHistory]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `RoadmapStepHistory.t`.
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
  _ida.Stream<List<RoadmapStepHistory>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<RoadmapStepHistoryTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<RoadmapStepHistoryTable>? orderBy,
    _is.OrderByListBuilder<RoadmapStepHistoryTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<RoadmapStepHistory>(
      where: where?.call(RoadmapStepHistory.t),
      orderBy: orderBy?.call(RoadmapStepHistory.t),
      orderByList: orderByList?.call(RoadmapStepHistory.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [RoadmapStepHistory] matching the given query parameters.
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
  Future<RoadmapStepHistory?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<RoadmapStepHistoryTable>? where,
    int? offset,
    _is.OrderByBuilder<RoadmapStepHistoryTable>? orderBy,
    _is.OrderByListBuilder<RoadmapStepHistoryTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<RoadmapStepHistory>(
      where: where?.call(RoadmapStepHistory.t),
      orderBy: orderBy?.call(RoadmapStepHistory.t),
      orderByList: orderByList?.call(RoadmapStepHistory.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [RoadmapStepHistory] by its [id] or null if no such row exists.
  Future<RoadmapStepHistory?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<RoadmapStepHistory>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [RoadmapStepHistory]s in the list and returns the inserted rows.
  ///
  /// The returned [RoadmapStepHistory]s will have their `id` fields set.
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
  Future<List<RoadmapStepHistory>> insert(
    _is.DatabaseSession session,
    List<RoadmapStepHistory> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<RoadmapStepHistory>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [RoadmapStepHistory] and returns the inserted row.
  ///
  /// The returned [RoadmapStepHistory] will have its `id` field set.
  Future<RoadmapStepHistory> insertRow(
    _is.DatabaseSession session,
    RoadmapStepHistory row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<RoadmapStepHistory>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [RoadmapStepHistory]s in the list and returns the resulting rows.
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
  /// The returned [RoadmapStepHistory]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<RoadmapStepHistory>> upsert(
    _is.DatabaseSession session,
    List<RoadmapStepHistory> rows, {
    required _is.ColumnSelections<RoadmapStepHistoryTable> conflictColumns,
    _is.ColumnSelections<RoadmapStepHistoryTable>? updateColumns,
    _is.WhereExpressionBuilder<RoadmapStepHistoryTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<RoadmapStepHistory>(
      rows,
      conflictColumns: conflictColumns(RoadmapStepHistory.t),
      updateColumns: updateColumns?.call(RoadmapStepHistory.t),
      updateWhere: updateWhere?.call(RoadmapStepHistory.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [RoadmapStepHistory] and returns the resulting row.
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
  /// The returned [RoadmapStepHistory] will have its `id` field set.
  Future<RoadmapStepHistory?> upsertRow(
    _is.DatabaseSession session,
    RoadmapStepHistory row, {
    required _is.ColumnSelections<RoadmapStepHistoryTable> conflictColumns,
    _is.ColumnSelections<RoadmapStepHistoryTable>? updateColumns,
    _is.WhereExpressionBuilder<RoadmapStepHistoryTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<RoadmapStepHistory>(
      row,
      conflictColumns: conflictColumns(RoadmapStepHistory.t),
      updateColumns: updateColumns?.call(RoadmapStepHistory.t),
      updateWhere: updateWhere?.call(RoadmapStepHistory.t),
      transaction: transaction,
    );
  }

  /// Updates all [RoadmapStepHistory]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<RoadmapStepHistory>> update(
    _is.DatabaseSession session,
    List<RoadmapStepHistory> rows, {
    _is.ColumnSelections<RoadmapStepHistoryTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<RoadmapStepHistory>(
      rows,
      columns: columns?.call(RoadmapStepHistory.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [RoadmapStepHistory]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<RoadmapStepHistory> updateRow(
    _is.DatabaseSession session,
    RoadmapStepHistory row, {
    _is.ColumnSelections<RoadmapStepHistoryTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<RoadmapStepHistory>(
      row,
      columns: columns?.call(RoadmapStepHistory.t),
      transaction: transaction,
    );
  }

  /// Updates a single [RoadmapStepHistory] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<RoadmapStepHistory?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<RoadmapStepHistoryUpdateTable>
    columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<RoadmapStepHistory>(
      id,
      columnValues: columnValues(RoadmapStepHistory.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [RoadmapStepHistory]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<RoadmapStepHistory>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<RoadmapStepHistoryUpdateTable>
    columnValues,
    required _is.WhereExpressionBuilder<RoadmapStepHistoryTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<RoadmapStepHistoryTable>? orderBy,
    _is.OrderByListBuilder<RoadmapStepHistoryTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<RoadmapStepHistory>(
      columnValues: columnValues(RoadmapStepHistory.t.updateTable),
      where: where(RoadmapStepHistory.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(RoadmapStepHistory.t),
      orderByList: orderByList?.call(RoadmapStepHistory.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [RoadmapStepHistory]s in the list and returns the deleted rows.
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
  Future<List<RoadmapStepHistory>> delete(
    _is.DatabaseSession session,
    List<RoadmapStepHistory> rows, {
    _is.OrderByBuilder<RoadmapStepHistoryTable>? orderBy,
    _is.OrderByListBuilder<RoadmapStepHistoryTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<RoadmapStepHistory>(
      rows,
      orderBy: orderBy?.call(RoadmapStepHistory.t),
      orderByList: orderByList?.call(RoadmapStepHistory.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [RoadmapStepHistory].
  Future<RoadmapStepHistory> deleteRow(
    _is.DatabaseSession session,
    RoadmapStepHistory row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<RoadmapStepHistory>(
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
  Future<List<RoadmapStepHistory>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<RoadmapStepHistoryTable> where,
    _is.OrderByBuilder<RoadmapStepHistoryTable>? orderBy,
    _is.OrderByListBuilder<RoadmapStepHistoryTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<RoadmapStepHistory>(
      where: where(RoadmapStepHistory.t),
      orderBy: orderBy?.call(RoadmapStepHistory.t),
      orderByList: orderByList?.call(RoadmapStepHistory.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<RoadmapStepHistoryTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<RoadmapStepHistory>(
      where: where?.call(RoadmapStepHistory.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [RoadmapStepHistory] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<RoadmapStepHistoryTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<RoadmapStepHistory>(
      where: where(RoadmapStepHistory.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
