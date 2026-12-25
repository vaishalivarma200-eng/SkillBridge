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

abstract class FeedSourceHealth
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  FeedSourceHealth._({
    this.id,
    required this.feedKind,
    required this.sourceId,
    required this.sourceName,
    required this.domainName,
    required this.lastAttemptAt,
    this.lastSuccessAt,
    required this.lastSucceeded,
    int? consecutiveFailures,
    int? lastFetchedCount,
    int? lastInsertedCount,
    int? lastSkippedCount,
    int? lastDurationMs,
    this.lastErrorSummary,
  }) : consecutiveFailures = consecutiveFailures ?? 0,
       lastFetchedCount = lastFetchedCount ?? 0,
       lastInsertedCount = lastInsertedCount ?? 0,
       lastSkippedCount = lastSkippedCount ?? 0,
       lastDurationMs = lastDurationMs ?? 0;

  factory FeedSourceHealth({
    int? id,
    required String feedKind,
    required String sourceId,
    required String sourceName,
    required String domainName,
    required DateTime lastAttemptAt,
    DateTime? lastSuccessAt,
    required bool lastSucceeded,
    int? consecutiveFailures,
    int? lastFetchedCount,
    int? lastInsertedCount,
    int? lastSkippedCount,
    int? lastDurationMs,
    String? lastErrorSummary,
  }) = _FeedSourceHealthImpl;

  factory FeedSourceHealth.fromJson(Map<String, dynamic> jsonSerialization) {
    return FeedSourceHealth(
      id: jsonSerialization['id'] as int?,
      feedKind: jsonSerialization['feedKind'] as String,
      sourceId: jsonSerialization['sourceId'] as String,
      sourceName: jsonSerialization['sourceName'] as String,
      domainName: jsonSerialization['domainName'] as String,
      lastAttemptAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['lastAttemptAt'],
      ),
      lastSuccessAt: jsonSerialization['lastSuccessAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(
              jsonSerialization['lastSuccessAt'],
            ),
      lastSucceeded: _is.BoolJsonExtension.fromJson(
        jsonSerialization['lastSucceeded'],
      ),
      consecutiveFailures: jsonSerialization['consecutiveFailures'] as int?,
      lastFetchedCount: jsonSerialization['lastFetchedCount'] as int?,
      lastInsertedCount: jsonSerialization['lastInsertedCount'] as int?,
      lastSkippedCount: jsonSerialization['lastSkippedCount'] as int?,
      lastDurationMs: jsonSerialization['lastDurationMs'] as int?,
      lastErrorSummary: jsonSerialization['lastErrorSummary'] as String?,
    );
  }

  static final t = FeedSourceHealthTable();

  static const db = FeedSourceHealthRepository._();

  @override
  int? id;

  String feedKind;

  String sourceId;

  String sourceName;

  String domainName;

  DateTime lastAttemptAt;

  DateTime? lastSuccessAt;

  bool lastSucceeded;

  int consecutiveFailures;

  int lastFetchedCount;

  int lastInsertedCount;

  int lastSkippedCount;

  int lastDurationMs;

  String? lastErrorSummary;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [FeedSourceHealth]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  FeedSourceHealth copyWith({
    int? id,
    String? feedKind,
    String? sourceId,
    String? sourceName,
    String? domainName,
    DateTime? lastAttemptAt,
    DateTime? lastSuccessAt = const _is.$UndefinedDateTime(),
    bool? lastSucceeded,
    int? consecutiveFailures,
    int? lastFetchedCount,
    int? lastInsertedCount,
    int? lastSkippedCount,
    int? lastDurationMs,
    String? lastErrorSummary,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'FeedSourceHealth',
      if (id != null) 'id': id,
      'feedKind': feedKind,
      'sourceId': sourceId,
      'sourceName': sourceName,
      'domainName': domainName,
      'lastAttemptAt': lastAttemptAt.toJson(),
      if (lastSuccessAt != null) 'lastSuccessAt': lastSuccessAt?.toJson(),
      'lastSucceeded': lastSucceeded,
      'consecutiveFailures': consecutiveFailures,
      'lastFetchedCount': lastFetchedCount,
      'lastInsertedCount': lastInsertedCount,
      'lastSkippedCount': lastSkippedCount,
      'lastDurationMs': lastDurationMs,
      if (lastErrorSummary != null) 'lastErrorSummary': lastErrorSummary,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'FeedSourceHealth',
      if (id != null) 'id': id,
      'feedKind': feedKind,
      'sourceId': sourceId,
      'sourceName': sourceName,
      'domainName': domainName,
      'lastAttemptAt': lastAttemptAt.toJson(),
      if (lastSuccessAt != null) 'lastSuccessAt': lastSuccessAt?.toJson(),
      'lastSucceeded': lastSucceeded,
      'consecutiveFailures': consecutiveFailures,
      'lastFetchedCount': lastFetchedCount,
      'lastInsertedCount': lastInsertedCount,
      'lastSkippedCount': lastSkippedCount,
      'lastDurationMs': lastDurationMs,
      if (lastErrorSummary != null) 'lastErrorSummary': lastErrorSummary,
    };
  }

  static FeedSourceHealthInclude include() {
    return FeedSourceHealthInclude._();
  }

  static FeedSourceHealthIncludeList includeList({
    _is.WhereExpressionBuilder<FeedSourceHealthTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<FeedSourceHealthTable>? orderBy,
    _is.OrderByListBuilder<FeedSourceHealthTable>? orderByList,
    FeedSourceHealthInclude? include,
  }) {
    return FeedSourceHealthIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(FeedSourceHealth.t),
      orderByList: orderByList?.call(FeedSourceHealth.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _FeedSourceHealthImpl extends FeedSourceHealth {
  _FeedSourceHealthImpl({
    int? id,
    required String feedKind,
    required String sourceId,
    required String sourceName,
    required String domainName,
    required DateTime lastAttemptAt,
    DateTime? lastSuccessAt,
    required bool lastSucceeded,
    int? consecutiveFailures,
    int? lastFetchedCount,
    int? lastInsertedCount,
    int? lastSkippedCount,
    int? lastDurationMs,
    String? lastErrorSummary,
  }) : super._(
         id: id,
         feedKind: feedKind,
         sourceId: sourceId,
         sourceName: sourceName,
         domainName: domainName,
         lastAttemptAt: lastAttemptAt,
         lastSuccessAt: lastSuccessAt,
         lastSucceeded: lastSucceeded,
         consecutiveFailures: consecutiveFailures,
         lastFetchedCount: lastFetchedCount,
         lastInsertedCount: lastInsertedCount,
         lastSkippedCount: lastSkippedCount,
         lastDurationMs: lastDurationMs,
         lastErrorSummary: lastErrorSummary,
       );

  /// Returns a shallow copy of this [FeedSourceHealth]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  FeedSourceHealth copyWith({
    Object? id = _Undefined,
    String? feedKind,
    String? sourceId,
    String? sourceName,
    String? domainName,
    DateTime? lastAttemptAt,
    DateTime? lastSuccessAt = const _is.$UndefinedDateTime(),
    bool? lastSucceeded,
    int? consecutiveFailures,
    int? lastFetchedCount,
    int? lastInsertedCount,
    int? lastSkippedCount,
    int? lastDurationMs,
    Object? lastErrorSummary = _Undefined,
  }) {
    return FeedSourceHealth(
      id: id is int? ? id : this.id,
      feedKind: feedKind ?? this.feedKind,
      sourceId: sourceId ?? this.sourceId,
      sourceName: sourceName ?? this.sourceName,
      domainName: domainName ?? this.domainName,
      lastAttemptAt: lastAttemptAt ?? this.lastAttemptAt,
      lastSuccessAt: lastSuccessAt is _is.UndefinedSentinel
          ? this.lastSuccessAt
          : lastSuccessAt,
      lastSucceeded: lastSucceeded ?? this.lastSucceeded,
      consecutiveFailures: consecutiveFailures ?? this.consecutiveFailures,
      lastFetchedCount: lastFetchedCount ?? this.lastFetchedCount,
      lastInsertedCount: lastInsertedCount ?? this.lastInsertedCount,
      lastSkippedCount: lastSkippedCount ?? this.lastSkippedCount,
      lastDurationMs: lastDurationMs ?? this.lastDurationMs,
      lastErrorSummary: lastErrorSummary is String?
          ? lastErrorSummary
          : this.lastErrorSummary,
    );
  }
}

class FeedSourceHealthUpdateTable
    extends _is.UpdateTable<FeedSourceHealthTable> {
  FeedSourceHealthUpdateTable(super.table);

  _is.ColumnValue<String, String> feedKind(String value) => _is.ColumnValue(
    table.feedKind,
    value,
  );

  _is.ColumnValue<String, String> sourceId(String value) => _is.ColumnValue(
    table.sourceId,
    value,
  );

  _is.ColumnValue<String, String> sourceName(String value) => _is.ColumnValue(
    table.sourceName,
    value,
  );

  _is.ColumnValue<String, String> domainName(String value) => _is.ColumnValue(
    table.domainName,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> lastAttemptAt(DateTime value) =>
      _is.ColumnValue(
        table.lastAttemptAt,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> lastSuccessAt(DateTime? value) =>
      _is.ColumnValue(
        table.lastSuccessAt,
        value,
      );

  _is.ColumnValue<bool, bool> lastSucceeded(bool value) => _is.ColumnValue(
    table.lastSucceeded,
    value,
  );

  _is.ColumnValue<int, int> consecutiveFailures(int value) => _is.ColumnValue(
    table.consecutiveFailures,
    value,
  );

  _is.ColumnValue<int, int> lastFetchedCount(int value) => _is.ColumnValue(
    table.lastFetchedCount,
    value,
  );

  _is.ColumnValue<int, int> lastInsertedCount(int value) => _is.ColumnValue(
    table.lastInsertedCount,
    value,
  );

  _is.ColumnValue<int, int> lastSkippedCount(int value) => _is.ColumnValue(
    table.lastSkippedCount,
    value,
  );

  _is.ColumnValue<int, int> lastDurationMs(int value) => _is.ColumnValue(
    table.lastDurationMs,
    value,
  );

  _is.ColumnValue<String, String> lastErrorSummary(String? value) =>
      _is.ColumnValue(
        table.lastErrorSummary,
        value,
      );
}

class FeedSourceHealthTable extends _is.Table<int?> {
  FeedSourceHealthTable({super.tableRelation})
    : super(tableName: 'feed_source_health') {
    updateTable = FeedSourceHealthUpdateTable(this);
    feedKind = _is.ColumnString(
      'feedKind',
      this,
    );
    sourceId = _is.ColumnString(
      'sourceId',
      this,
    );
    sourceName = _is.ColumnString(
      'sourceName',
      this,
    );
    domainName = _is.ColumnString(
      'domainName',
      this,
    );
    lastAttemptAt = _is.ColumnDateTime(
      'lastAttemptAt',
      this,
    );
    lastSuccessAt = _is.ColumnDateTime(
      'lastSuccessAt',
      this,
    );
    lastSucceeded = _is.ColumnBool(
      'lastSucceeded',
      this,
    );
    consecutiveFailures = _is.ColumnInt(
      'consecutiveFailures',
      this,
      hasDefault: true,
    );
    lastFetchedCount = _is.ColumnInt(
      'lastFetchedCount',
      this,
      hasDefault: true,
    );
    lastInsertedCount = _is.ColumnInt(
      'lastInsertedCount',
      this,
      hasDefault: true,
    );
    lastSkippedCount = _is.ColumnInt(
      'lastSkippedCount',
      this,
      hasDefault: true,
    );
    lastDurationMs = _is.ColumnInt(
      'lastDurationMs',
      this,
      hasDefault: true,
    );
    lastErrorSummary = _is.ColumnString(
      'lastErrorSummary',
      this,
    );
  }

  late final FeedSourceHealthUpdateTable updateTable;

  late final _is.ColumnString feedKind;

  late final _is.ColumnString sourceId;

  late final _is.ColumnString sourceName;

  late final _is.ColumnString domainName;

  late final _is.ColumnDateTime lastAttemptAt;

  late final _is.ColumnDateTime lastSuccessAt;

  late final _is.ColumnBool lastSucceeded;

  late final _is.ColumnInt consecutiveFailures;

  late final _is.ColumnInt lastFetchedCount;

  late final _is.ColumnInt lastInsertedCount;

  late final _is.ColumnInt lastSkippedCount;

  late final _is.ColumnInt lastDurationMs;

  late final _is.ColumnString lastErrorSummary;

  @override
  List<_is.Column> get columns => [
    id,
    feedKind,
    sourceId,
    sourceName,
    domainName,
    lastAttemptAt,
    lastSuccessAt,
    lastSucceeded,
    consecutiveFailures,
    lastFetchedCount,
    lastInsertedCount,
    lastSkippedCount,
    lastDurationMs,
    lastErrorSummary,
  ];
}

class FeedSourceHealthInclude extends _is.IncludeObject {
  FeedSourceHealthInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => FeedSourceHealth.t;
}

class FeedSourceHealthIncludeList extends _is.IncludeList {
  FeedSourceHealthIncludeList._({
    _is.WhereExpressionBuilder<FeedSourceHealthTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(FeedSourceHealth.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => FeedSourceHealth.t;
}

class FeedSourceHealthRepository {
  const FeedSourceHealthRepository._();

  /// Returns a list of [FeedSourceHealth]s matching the given query parameters.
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
  Future<List<FeedSourceHealth>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<FeedSourceHealthTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<FeedSourceHealthTable>? orderBy,
    _is.OrderByListBuilder<FeedSourceHealthTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<FeedSourceHealth>(
      where: where?.call(FeedSourceHealth.t),
      orderBy: orderBy?.call(FeedSourceHealth.t),
      orderByList: orderByList?.call(FeedSourceHealth.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [FeedSourceHealth]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `FeedSourceHealth.t`.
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
  _ida.Stream<List<FeedSourceHealth>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<FeedSourceHealthTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<FeedSourceHealthTable>? orderBy,
    _is.OrderByListBuilder<FeedSourceHealthTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<FeedSourceHealth>(
      where: where?.call(FeedSourceHealth.t),
      orderBy: orderBy?.call(FeedSourceHealth.t),
      orderByList: orderByList?.call(FeedSourceHealth.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [FeedSourceHealth] matching the given query parameters.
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
  Future<FeedSourceHealth?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<FeedSourceHealthTable>? where,
    int? offset,
    _is.OrderByBuilder<FeedSourceHealthTable>? orderBy,
    _is.OrderByListBuilder<FeedSourceHealthTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<FeedSourceHealth>(
      where: where?.call(FeedSourceHealth.t),
      orderBy: orderBy?.call(FeedSourceHealth.t),
      orderByList: orderByList?.call(FeedSourceHealth.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [FeedSourceHealth] by its [id] or null if no such row exists.
  Future<FeedSourceHealth?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<FeedSourceHealth>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [FeedSourceHealth]s in the list and returns the inserted rows.
  ///
  /// The returned [FeedSourceHealth]s will have their `id` fields set.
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
  Future<List<FeedSourceHealth>> insert(
    _is.DatabaseSession session,
    List<FeedSourceHealth> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<FeedSourceHealth>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [FeedSourceHealth] and returns the inserted row.
  ///
  /// The returned [FeedSourceHealth] will have its `id` field set.
  Future<FeedSourceHealth> insertRow(
    _is.DatabaseSession session,
    FeedSourceHealth row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<FeedSourceHealth>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [FeedSourceHealth]s in the list and returns the resulting rows.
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
  /// The returned [FeedSourceHealth]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<FeedSourceHealth>> upsert(
    _is.DatabaseSession session,
    List<FeedSourceHealth> rows, {
    required _is.ColumnSelections<FeedSourceHealthTable> conflictColumns,
    _is.ColumnSelections<FeedSourceHealthTable>? updateColumns,
    _is.WhereExpressionBuilder<FeedSourceHealthTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<FeedSourceHealth>(
      rows,
      conflictColumns: conflictColumns(FeedSourceHealth.t),
      updateColumns: updateColumns?.call(FeedSourceHealth.t),
      updateWhere: updateWhere?.call(FeedSourceHealth.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [FeedSourceHealth] and returns the resulting row.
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
  /// The returned [FeedSourceHealth] will have its `id` field set.
  Future<FeedSourceHealth?> upsertRow(
    _is.DatabaseSession session,
    FeedSourceHealth row, {
    required _is.ColumnSelections<FeedSourceHealthTable> conflictColumns,
    _is.ColumnSelections<FeedSourceHealthTable>? updateColumns,
    _is.WhereExpressionBuilder<FeedSourceHealthTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<FeedSourceHealth>(
      row,
      conflictColumns: conflictColumns(FeedSourceHealth.t),
      updateColumns: updateColumns?.call(FeedSourceHealth.t),
      updateWhere: updateWhere?.call(FeedSourceHealth.t),
      transaction: transaction,
    );
  }

  /// Updates all [FeedSourceHealth]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<FeedSourceHealth>> update(
    _is.DatabaseSession session,
    List<FeedSourceHealth> rows, {
    _is.ColumnSelections<FeedSourceHealthTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<FeedSourceHealth>(
      rows,
      columns: columns?.call(FeedSourceHealth.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [FeedSourceHealth]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<FeedSourceHealth> updateRow(
    _is.DatabaseSession session,
    FeedSourceHealth row, {
    _is.ColumnSelections<FeedSourceHealthTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<FeedSourceHealth>(
      row,
      columns: columns?.call(FeedSourceHealth.t),
      transaction: transaction,
    );
  }

  /// Updates a single [FeedSourceHealth] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<FeedSourceHealth?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<FeedSourceHealthUpdateTable>
    columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<FeedSourceHealth>(
      id,
      columnValues: columnValues(FeedSourceHealth.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [FeedSourceHealth]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<FeedSourceHealth>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<FeedSourceHealthUpdateTable>
    columnValues,
    required _is.WhereExpressionBuilder<FeedSourceHealthTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<FeedSourceHealthTable>? orderBy,
    _is.OrderByListBuilder<FeedSourceHealthTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<FeedSourceHealth>(
      columnValues: columnValues(FeedSourceHealth.t.updateTable),
      where: where(FeedSourceHealth.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(FeedSourceHealth.t),
      orderByList: orderByList?.call(FeedSourceHealth.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [FeedSourceHealth]s in the list and returns the deleted rows.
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
  Future<List<FeedSourceHealth>> delete(
    _is.DatabaseSession session,
    List<FeedSourceHealth> rows, {
    _is.OrderByBuilder<FeedSourceHealthTable>? orderBy,
    _is.OrderByListBuilder<FeedSourceHealthTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<FeedSourceHealth>(
      rows,
      orderBy: orderBy?.call(FeedSourceHealth.t),
      orderByList: orderByList?.call(FeedSourceHealth.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [FeedSourceHealth].
  Future<FeedSourceHealth> deleteRow(
    _is.DatabaseSession session,
    FeedSourceHealth row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<FeedSourceHealth>(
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
  Future<List<FeedSourceHealth>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<FeedSourceHealthTable> where,
    _is.OrderByBuilder<FeedSourceHealthTable>? orderBy,
    _is.OrderByListBuilder<FeedSourceHealthTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<FeedSourceHealth>(
      where: where(FeedSourceHealth.t),
      orderBy: orderBy?.call(FeedSourceHealth.t),
      orderByList: orderByList?.call(FeedSourceHealth.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<FeedSourceHealthTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<FeedSourceHealth>(
      where: where?.call(FeedSourceHealth.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [FeedSourceHealth] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<FeedSourceHealthTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<FeedSourceHealth>(
      where: where(FeedSourceHealth.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
