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
import '../notifications/background_job_status.dart' as _it9ylzur;

abstract class BackgroundJobRun
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  BackgroundJobRun._({
    this.id,
    required this.jobName,
    required this.runKey,
    required this.status,
    int? itemsProcessed,
    int? itemsCreated,
    int? itemsSkipped,
    this.errorSummary,
    this.durationMs,
    required this.startedAt,
    this.finishedAt,
  }) : itemsProcessed = itemsProcessed ?? 0,
       itemsCreated = itemsCreated ?? 0,
       itemsSkipped = itemsSkipped ?? 0;

  factory BackgroundJobRun({
    int? id,
    required String jobName,
    required String runKey,
    required _it9ylzur.BackgroundJobStatus status,
    int? itemsProcessed,
    int? itemsCreated,
    int? itemsSkipped,
    String? errorSummary,
    int? durationMs,
    required DateTime startedAt,
    DateTime? finishedAt,
  }) = _BackgroundJobRunImpl;

  factory BackgroundJobRun.fromJson(Map<String, dynamic> jsonSerialization) {
    return BackgroundJobRun(
      id: jsonSerialization['id'] as int?,
      jobName: jsonSerialization['jobName'] as String,
      runKey: jsonSerialization['runKey'] as String,
      status: _it9ylzur.BackgroundJobStatus.fromJson(
        (jsonSerialization['status'] as String),
      ),
      itemsProcessed: jsonSerialization['itemsProcessed'] as int?,
      itemsCreated: jsonSerialization['itemsCreated'] as int?,
      itemsSkipped: jsonSerialization['itemsSkipped'] as int?,
      errorSummary: jsonSerialization['errorSummary'] as String?,
      durationMs: jsonSerialization['durationMs'] as int?,
      startedAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['startedAt'],
      ),
      finishedAt: jsonSerialization['finishedAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['finishedAt']),
    );
  }

  static final t = BackgroundJobRunTable();

  static const db = BackgroundJobRunRepository._();

  @override
  int? id;

  String jobName;

  String runKey;

  _it9ylzur.BackgroundJobStatus status;

  int itemsProcessed;

  int itemsCreated;

  int itemsSkipped;

  String? errorSummary;

  int? durationMs;

  DateTime startedAt;

  DateTime? finishedAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [BackgroundJobRun]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  BackgroundJobRun copyWith({
    int? id,
    String? jobName,
    String? runKey,
    _it9ylzur.BackgroundJobStatus? status,
    int? itemsProcessed,
    int? itemsCreated,
    int? itemsSkipped,
    String? errorSummary,
    int? durationMs,
    DateTime? startedAt,
    DateTime? finishedAt = const _is.$UndefinedDateTime(),
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'BackgroundJobRun',
      if (id != null) 'id': id,
      'jobName': jobName,
      'runKey': runKey,
      'status': status.toJson(),
      'itemsProcessed': itemsProcessed,
      'itemsCreated': itemsCreated,
      'itemsSkipped': itemsSkipped,
      if (errorSummary != null) 'errorSummary': errorSummary,
      if (durationMs != null) 'durationMs': durationMs,
      'startedAt': startedAt.toJson(),
      if (finishedAt != null) 'finishedAt': finishedAt?.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'BackgroundJobRun',
      if (id != null) 'id': id,
      'jobName': jobName,
      'runKey': runKey,
      'status': status.toJson(),
      'itemsProcessed': itemsProcessed,
      'itemsCreated': itemsCreated,
      'itemsSkipped': itemsSkipped,
      if (errorSummary != null) 'errorSummary': errorSummary,
      if (durationMs != null) 'durationMs': durationMs,
      'startedAt': startedAt.toJson(),
      if (finishedAt != null) 'finishedAt': finishedAt?.toJson(),
    };
  }

  static BackgroundJobRunInclude include() {
    return BackgroundJobRunInclude._();
  }

  static BackgroundJobRunIncludeList includeList({
    _is.WhereExpressionBuilder<BackgroundJobRunTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<BackgroundJobRunTable>? orderBy,
    _is.OrderByListBuilder<BackgroundJobRunTable>? orderByList,
    BackgroundJobRunInclude? include,
  }) {
    return BackgroundJobRunIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(BackgroundJobRun.t),
      orderByList: orderByList?.call(BackgroundJobRun.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _BackgroundJobRunImpl extends BackgroundJobRun {
  _BackgroundJobRunImpl({
    int? id,
    required String jobName,
    required String runKey,
    required _it9ylzur.BackgroundJobStatus status,
    int? itemsProcessed,
    int? itemsCreated,
    int? itemsSkipped,
    String? errorSummary,
    int? durationMs,
    required DateTime startedAt,
    DateTime? finishedAt,
  }) : super._(
         id: id,
         jobName: jobName,
         runKey: runKey,
         status: status,
         itemsProcessed: itemsProcessed,
         itemsCreated: itemsCreated,
         itemsSkipped: itemsSkipped,
         errorSummary: errorSummary,
         durationMs: durationMs,
         startedAt: startedAt,
         finishedAt: finishedAt,
       );

  /// Returns a shallow copy of this [BackgroundJobRun]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  BackgroundJobRun copyWith({
    Object? id = _Undefined,
    String? jobName,
    String? runKey,
    _it9ylzur.BackgroundJobStatus? status,
    int? itemsProcessed,
    int? itemsCreated,
    int? itemsSkipped,
    Object? errorSummary = _Undefined,
    Object? durationMs = _Undefined,
    DateTime? startedAt,
    DateTime? finishedAt = const _is.$UndefinedDateTime(),
  }) {
    return BackgroundJobRun(
      id: id is int? ? id : this.id,
      jobName: jobName ?? this.jobName,
      runKey: runKey ?? this.runKey,
      status: status ?? this.status,
      itemsProcessed: itemsProcessed ?? this.itemsProcessed,
      itemsCreated: itemsCreated ?? this.itemsCreated,
      itemsSkipped: itemsSkipped ?? this.itemsSkipped,
      errorSummary: errorSummary is String? ? errorSummary : this.errorSummary,
      durationMs: durationMs is int? ? durationMs : this.durationMs,
      startedAt: startedAt ?? this.startedAt,
      finishedAt: finishedAt is _is.UndefinedSentinel
          ? this.finishedAt
          : finishedAt,
    );
  }
}

class BackgroundJobRunUpdateTable
    extends _is.UpdateTable<BackgroundJobRunTable> {
  BackgroundJobRunUpdateTable(super.table);

  _is.ColumnValue<String, String> jobName(String value) => _is.ColumnValue(
    table.jobName,
    value,
  );

  _is.ColumnValue<String, String> runKey(String value) => _is.ColumnValue(
    table.runKey,
    value,
  );

  _is.ColumnValue<_it9ylzur.BackgroundJobStatus, _it9ylzur.BackgroundJobStatus>
  status(_it9ylzur.BackgroundJobStatus value) => _is.ColumnValue(
    table.status,
    value,
  );

  _is.ColumnValue<int, int> itemsProcessed(int value) => _is.ColumnValue(
    table.itemsProcessed,
    value,
  );

  _is.ColumnValue<int, int> itemsCreated(int value) => _is.ColumnValue(
    table.itemsCreated,
    value,
  );

  _is.ColumnValue<int, int> itemsSkipped(int value) => _is.ColumnValue(
    table.itemsSkipped,
    value,
  );

  _is.ColumnValue<String, String> errorSummary(String? value) =>
      _is.ColumnValue(
        table.errorSummary,
        value,
      );

  _is.ColumnValue<int, int> durationMs(int? value) => _is.ColumnValue(
    table.durationMs,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> startedAt(DateTime value) =>
      _is.ColumnValue(
        table.startedAt,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> finishedAt(DateTime? value) =>
      _is.ColumnValue(
        table.finishedAt,
        value,
      );
}

class BackgroundJobRunTable extends _is.Table<int?> {
  BackgroundJobRunTable({super.tableRelation})
    : super(tableName: 'background_job_run') {
    updateTable = BackgroundJobRunUpdateTable(this);
    jobName = _is.ColumnString(
      'jobName',
      this,
    );
    runKey = _is.ColumnString(
      'runKey',
      this,
    );
    status = _is.ColumnEnum(
      'status',
      this,
      _is.EnumSerialization.byName,
    );
    itemsProcessed = _is.ColumnInt(
      'itemsProcessed',
      this,
      hasDefault: true,
    );
    itemsCreated = _is.ColumnInt(
      'itemsCreated',
      this,
      hasDefault: true,
    );
    itemsSkipped = _is.ColumnInt(
      'itemsSkipped',
      this,
      hasDefault: true,
    );
    errorSummary = _is.ColumnString(
      'errorSummary',
      this,
    );
    durationMs = _is.ColumnInt(
      'durationMs',
      this,
    );
    startedAt = _is.ColumnDateTime(
      'startedAt',
      this,
    );
    finishedAt = _is.ColumnDateTime(
      'finishedAt',
      this,
    );
  }

  late final BackgroundJobRunUpdateTable updateTable;

  late final _is.ColumnString jobName;

  late final _is.ColumnString runKey;

  late final _is.ColumnEnum<_it9ylzur.BackgroundJobStatus> status;

  late final _is.ColumnInt itemsProcessed;

  late final _is.ColumnInt itemsCreated;

  late final _is.ColumnInt itemsSkipped;

  late final _is.ColumnString errorSummary;

  late final _is.ColumnInt durationMs;

  late final _is.ColumnDateTime startedAt;

  late final _is.ColumnDateTime finishedAt;

  @override
  List<_is.Column> get columns => [
    id,
    jobName,
    runKey,
    status,
    itemsProcessed,
    itemsCreated,
    itemsSkipped,
    errorSummary,
    durationMs,
    startedAt,
    finishedAt,
  ];
}

class BackgroundJobRunInclude extends _is.IncludeObject {
  BackgroundJobRunInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => BackgroundJobRun.t;
}

class BackgroundJobRunIncludeList extends _is.IncludeList {
  BackgroundJobRunIncludeList._({
    _is.WhereExpressionBuilder<BackgroundJobRunTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(BackgroundJobRun.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => BackgroundJobRun.t;
}

class BackgroundJobRunRepository {
  const BackgroundJobRunRepository._();

  /// Returns a list of [BackgroundJobRun]s matching the given query parameters.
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
  Future<List<BackgroundJobRun>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<BackgroundJobRunTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<BackgroundJobRunTable>? orderBy,
    _is.OrderByListBuilder<BackgroundJobRunTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<BackgroundJobRun>(
      where: where?.call(BackgroundJobRun.t),
      orderBy: orderBy?.call(BackgroundJobRun.t),
      orderByList: orderByList?.call(BackgroundJobRun.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [BackgroundJobRun]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `BackgroundJobRun.t`.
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
  _ida.Stream<List<BackgroundJobRun>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<BackgroundJobRunTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<BackgroundJobRunTable>? orderBy,
    _is.OrderByListBuilder<BackgroundJobRunTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<BackgroundJobRun>(
      where: where?.call(BackgroundJobRun.t),
      orderBy: orderBy?.call(BackgroundJobRun.t),
      orderByList: orderByList?.call(BackgroundJobRun.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [BackgroundJobRun] matching the given query parameters.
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
  Future<BackgroundJobRun?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<BackgroundJobRunTable>? where,
    int? offset,
    _is.OrderByBuilder<BackgroundJobRunTable>? orderBy,
    _is.OrderByListBuilder<BackgroundJobRunTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<BackgroundJobRun>(
      where: where?.call(BackgroundJobRun.t),
      orderBy: orderBy?.call(BackgroundJobRun.t),
      orderByList: orderByList?.call(BackgroundJobRun.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [BackgroundJobRun] by its [id] or null if no such row exists.
  Future<BackgroundJobRun?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<BackgroundJobRun>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [BackgroundJobRun]s in the list and returns the inserted rows.
  ///
  /// The returned [BackgroundJobRun]s will have their `id` fields set.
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
  Future<List<BackgroundJobRun>> insert(
    _is.DatabaseSession session,
    List<BackgroundJobRun> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<BackgroundJobRun>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [BackgroundJobRun] and returns the inserted row.
  ///
  /// The returned [BackgroundJobRun] will have its `id` field set.
  Future<BackgroundJobRun> insertRow(
    _is.DatabaseSession session,
    BackgroundJobRun row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<BackgroundJobRun>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [BackgroundJobRun]s in the list and returns the resulting rows.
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
  /// The returned [BackgroundJobRun]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<BackgroundJobRun>> upsert(
    _is.DatabaseSession session,
    List<BackgroundJobRun> rows, {
    required _is.ColumnSelections<BackgroundJobRunTable> conflictColumns,
    _is.ColumnSelections<BackgroundJobRunTable>? updateColumns,
    _is.WhereExpressionBuilder<BackgroundJobRunTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<BackgroundJobRun>(
      rows,
      conflictColumns: conflictColumns(BackgroundJobRun.t),
      updateColumns: updateColumns?.call(BackgroundJobRun.t),
      updateWhere: updateWhere?.call(BackgroundJobRun.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [BackgroundJobRun] and returns the resulting row.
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
  /// The returned [BackgroundJobRun] will have its `id` field set.
  Future<BackgroundJobRun?> upsertRow(
    _is.DatabaseSession session,
    BackgroundJobRun row, {
    required _is.ColumnSelections<BackgroundJobRunTable> conflictColumns,
    _is.ColumnSelections<BackgroundJobRunTable>? updateColumns,
    _is.WhereExpressionBuilder<BackgroundJobRunTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<BackgroundJobRun>(
      row,
      conflictColumns: conflictColumns(BackgroundJobRun.t),
      updateColumns: updateColumns?.call(BackgroundJobRun.t),
      updateWhere: updateWhere?.call(BackgroundJobRun.t),
      transaction: transaction,
    );
  }

  /// Updates all [BackgroundJobRun]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<BackgroundJobRun>> update(
    _is.DatabaseSession session,
    List<BackgroundJobRun> rows, {
    _is.ColumnSelections<BackgroundJobRunTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<BackgroundJobRun>(
      rows,
      columns: columns?.call(BackgroundJobRun.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [BackgroundJobRun]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<BackgroundJobRun> updateRow(
    _is.DatabaseSession session,
    BackgroundJobRun row, {
    _is.ColumnSelections<BackgroundJobRunTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<BackgroundJobRun>(
      row,
      columns: columns?.call(BackgroundJobRun.t),
      transaction: transaction,
    );
  }

  /// Updates a single [BackgroundJobRun] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<BackgroundJobRun?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<BackgroundJobRunUpdateTable>
    columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<BackgroundJobRun>(
      id,
      columnValues: columnValues(BackgroundJobRun.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [BackgroundJobRun]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<BackgroundJobRun>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<BackgroundJobRunUpdateTable>
    columnValues,
    required _is.WhereExpressionBuilder<BackgroundJobRunTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<BackgroundJobRunTable>? orderBy,
    _is.OrderByListBuilder<BackgroundJobRunTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<BackgroundJobRun>(
      columnValues: columnValues(BackgroundJobRun.t.updateTable),
      where: where(BackgroundJobRun.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(BackgroundJobRun.t),
      orderByList: orderByList?.call(BackgroundJobRun.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [BackgroundJobRun]s in the list and returns the deleted rows.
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
  Future<List<BackgroundJobRun>> delete(
    _is.DatabaseSession session,
    List<BackgroundJobRun> rows, {
    _is.OrderByBuilder<BackgroundJobRunTable>? orderBy,
    _is.OrderByListBuilder<BackgroundJobRunTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<BackgroundJobRun>(
      rows,
      orderBy: orderBy?.call(BackgroundJobRun.t),
      orderByList: orderByList?.call(BackgroundJobRun.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [BackgroundJobRun].
  Future<BackgroundJobRun> deleteRow(
    _is.DatabaseSession session,
    BackgroundJobRun row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<BackgroundJobRun>(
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
  Future<List<BackgroundJobRun>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<BackgroundJobRunTable> where,
    _is.OrderByBuilder<BackgroundJobRunTable>? orderBy,
    _is.OrderByListBuilder<BackgroundJobRunTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<BackgroundJobRun>(
      where: where(BackgroundJobRun.t),
      orderBy: orderBy?.call(BackgroundJobRun.t),
      orderByList: orderByList?.call(BackgroundJobRun.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<BackgroundJobRunTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<BackgroundJobRun>(
      where: where?.call(BackgroundJobRun.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [BackgroundJobRun] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<BackgroundJobRunTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<BackgroundJobRun>(
      where: where(BackgroundJobRun.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
