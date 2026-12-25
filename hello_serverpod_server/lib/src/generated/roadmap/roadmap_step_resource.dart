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

abstract class RoadmapStepResource
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  RoadmapStepResource._({
    this.id,
    required this.roadmapId,
    required this.stepId,
    required this.resourceId,
    required this.authUserId,
    required this.attachedAt,
  });

  factory RoadmapStepResource({
    int? id,
    required int roadmapId,
    required int stepId,
    required int resourceId,
    required String authUserId,
    required DateTime attachedAt,
  }) = _RoadmapStepResourceImpl;

  factory RoadmapStepResource.fromJson(Map<String, dynamic> jsonSerialization) {
    return RoadmapStepResource(
      id: jsonSerialization['id'] as int?,
      roadmapId: jsonSerialization['roadmapId'] as int,
      stepId: jsonSerialization['stepId'] as int,
      resourceId: jsonSerialization['resourceId'] as int,
      authUserId: jsonSerialization['authUserId'] as String,
      attachedAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['attachedAt'],
      ),
    );
  }

  static final t = RoadmapStepResourceTable();

  static const db = RoadmapStepResourceRepository._();

  @override
  int? id;

  int roadmapId;

  int stepId;

  int resourceId;

  String authUserId;

  DateTime attachedAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [RoadmapStepResource]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  RoadmapStepResource copyWith({
    int? id,
    int? roadmapId,
    int? stepId,
    int? resourceId,
    String? authUserId,
    DateTime? attachedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'RoadmapStepResource',
      if (id != null) 'id': id,
      'roadmapId': roadmapId,
      'stepId': stepId,
      'resourceId': resourceId,
      'authUserId': authUserId,
      'attachedAt': attachedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'RoadmapStepResource',
      if (id != null) 'id': id,
      'roadmapId': roadmapId,
      'stepId': stepId,
      'resourceId': resourceId,
      'authUserId': authUserId,
      'attachedAt': attachedAt.toJson(),
    };
  }

  static RoadmapStepResourceInclude include() {
    return RoadmapStepResourceInclude._();
  }

  static RoadmapStepResourceIncludeList includeList({
    _is.WhereExpressionBuilder<RoadmapStepResourceTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<RoadmapStepResourceTable>? orderBy,
    _is.OrderByListBuilder<RoadmapStepResourceTable>? orderByList,
    RoadmapStepResourceInclude? include,
  }) {
    return RoadmapStepResourceIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(RoadmapStepResource.t),
      orderByList: orderByList?.call(RoadmapStepResource.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _RoadmapStepResourceImpl extends RoadmapStepResource {
  _RoadmapStepResourceImpl({
    int? id,
    required int roadmapId,
    required int stepId,
    required int resourceId,
    required String authUserId,
    required DateTime attachedAt,
  }) : super._(
         id: id,
         roadmapId: roadmapId,
         stepId: stepId,
         resourceId: resourceId,
         authUserId: authUserId,
         attachedAt: attachedAt,
       );

  /// Returns a shallow copy of this [RoadmapStepResource]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  RoadmapStepResource copyWith({
    Object? id = _Undefined,
    int? roadmapId,
    int? stepId,
    int? resourceId,
    String? authUserId,
    DateTime? attachedAt,
  }) {
    return RoadmapStepResource(
      id: id is int? ? id : this.id,
      roadmapId: roadmapId ?? this.roadmapId,
      stepId: stepId ?? this.stepId,
      resourceId: resourceId ?? this.resourceId,
      authUserId: authUserId ?? this.authUserId,
      attachedAt: attachedAt ?? this.attachedAt,
    );
  }
}

class RoadmapStepResourceUpdateTable
    extends _is.UpdateTable<RoadmapStepResourceTable> {
  RoadmapStepResourceUpdateTable(super.table);

  _is.ColumnValue<int, int> roadmapId(int value) => _is.ColumnValue(
    table.roadmapId,
    value,
  );

  _is.ColumnValue<int, int> stepId(int value) => _is.ColumnValue(
    table.stepId,
    value,
  );

  _is.ColumnValue<int, int> resourceId(int value) => _is.ColumnValue(
    table.resourceId,
    value,
  );

  _is.ColumnValue<String, String> authUserId(String value) => _is.ColumnValue(
    table.authUserId,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> attachedAt(DateTime value) =>
      _is.ColumnValue(
        table.attachedAt,
        value,
      );
}

class RoadmapStepResourceTable extends _is.Table<int?> {
  RoadmapStepResourceTable({super.tableRelation})
    : super(tableName: 'roadmap_step_resource') {
    updateTable = RoadmapStepResourceUpdateTable(this);
    roadmapId = _is.ColumnInt(
      'roadmapId',
      this,
    );
    stepId = _is.ColumnInt(
      'stepId',
      this,
    );
    resourceId = _is.ColumnInt(
      'resourceId',
      this,
    );
    authUserId = _is.ColumnString(
      'authUserId',
      this,
    );
    attachedAt = _is.ColumnDateTime(
      'attachedAt',
      this,
    );
  }

  late final RoadmapStepResourceUpdateTable updateTable;

  late final _is.ColumnInt roadmapId;

  late final _is.ColumnInt stepId;

  late final _is.ColumnInt resourceId;

  late final _is.ColumnString authUserId;

  late final _is.ColumnDateTime attachedAt;

  @override
  List<_is.Column> get columns => [
    id,
    roadmapId,
    stepId,
    resourceId,
    authUserId,
    attachedAt,
  ];
}

class RoadmapStepResourceInclude extends _is.IncludeObject {
  RoadmapStepResourceInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => RoadmapStepResource.t;
}

class RoadmapStepResourceIncludeList extends _is.IncludeList {
  RoadmapStepResourceIncludeList._({
    _is.WhereExpressionBuilder<RoadmapStepResourceTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(RoadmapStepResource.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => RoadmapStepResource.t;
}

class RoadmapStepResourceRepository {
  const RoadmapStepResourceRepository._();

  /// Returns a list of [RoadmapStepResource]s matching the given query parameters.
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
  Future<List<RoadmapStepResource>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<RoadmapStepResourceTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<RoadmapStepResourceTable>? orderBy,
    _is.OrderByListBuilder<RoadmapStepResourceTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<RoadmapStepResource>(
      where: where?.call(RoadmapStepResource.t),
      orderBy: orderBy?.call(RoadmapStepResource.t),
      orderByList: orderByList?.call(RoadmapStepResource.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [RoadmapStepResource]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `RoadmapStepResource.t`.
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
  _ida.Stream<List<RoadmapStepResource>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<RoadmapStepResourceTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<RoadmapStepResourceTable>? orderBy,
    _is.OrderByListBuilder<RoadmapStepResourceTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<RoadmapStepResource>(
      where: where?.call(RoadmapStepResource.t),
      orderBy: orderBy?.call(RoadmapStepResource.t),
      orderByList: orderByList?.call(RoadmapStepResource.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [RoadmapStepResource] matching the given query parameters.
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
  Future<RoadmapStepResource?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<RoadmapStepResourceTable>? where,
    int? offset,
    _is.OrderByBuilder<RoadmapStepResourceTable>? orderBy,
    _is.OrderByListBuilder<RoadmapStepResourceTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<RoadmapStepResource>(
      where: where?.call(RoadmapStepResource.t),
      orderBy: orderBy?.call(RoadmapStepResource.t),
      orderByList: orderByList?.call(RoadmapStepResource.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [RoadmapStepResource] by its [id] or null if no such row exists.
  Future<RoadmapStepResource?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<RoadmapStepResource>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [RoadmapStepResource]s in the list and returns the inserted rows.
  ///
  /// The returned [RoadmapStepResource]s will have their `id` fields set.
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
  Future<List<RoadmapStepResource>> insert(
    _is.DatabaseSession session,
    List<RoadmapStepResource> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<RoadmapStepResource>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [RoadmapStepResource] and returns the inserted row.
  ///
  /// The returned [RoadmapStepResource] will have its `id` field set.
  Future<RoadmapStepResource> insertRow(
    _is.DatabaseSession session,
    RoadmapStepResource row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<RoadmapStepResource>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [RoadmapStepResource]s in the list and returns the resulting rows.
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
  /// The returned [RoadmapStepResource]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<RoadmapStepResource>> upsert(
    _is.DatabaseSession session,
    List<RoadmapStepResource> rows, {
    required _is.ColumnSelections<RoadmapStepResourceTable> conflictColumns,
    _is.ColumnSelections<RoadmapStepResourceTable>? updateColumns,
    _is.WhereExpressionBuilder<RoadmapStepResourceTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<RoadmapStepResource>(
      rows,
      conflictColumns: conflictColumns(RoadmapStepResource.t),
      updateColumns: updateColumns?.call(RoadmapStepResource.t),
      updateWhere: updateWhere?.call(RoadmapStepResource.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [RoadmapStepResource] and returns the resulting row.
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
  /// The returned [RoadmapStepResource] will have its `id` field set.
  Future<RoadmapStepResource?> upsertRow(
    _is.DatabaseSession session,
    RoadmapStepResource row, {
    required _is.ColumnSelections<RoadmapStepResourceTable> conflictColumns,
    _is.ColumnSelections<RoadmapStepResourceTable>? updateColumns,
    _is.WhereExpressionBuilder<RoadmapStepResourceTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<RoadmapStepResource>(
      row,
      conflictColumns: conflictColumns(RoadmapStepResource.t),
      updateColumns: updateColumns?.call(RoadmapStepResource.t),
      updateWhere: updateWhere?.call(RoadmapStepResource.t),
      transaction: transaction,
    );
  }

  /// Updates all [RoadmapStepResource]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<RoadmapStepResource>> update(
    _is.DatabaseSession session,
    List<RoadmapStepResource> rows, {
    _is.ColumnSelections<RoadmapStepResourceTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<RoadmapStepResource>(
      rows,
      columns: columns?.call(RoadmapStepResource.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [RoadmapStepResource]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<RoadmapStepResource> updateRow(
    _is.DatabaseSession session,
    RoadmapStepResource row, {
    _is.ColumnSelections<RoadmapStepResourceTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<RoadmapStepResource>(
      row,
      columns: columns?.call(RoadmapStepResource.t),
      transaction: transaction,
    );
  }

  /// Updates a single [RoadmapStepResource] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<RoadmapStepResource?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<RoadmapStepResourceUpdateTable>
    columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<RoadmapStepResource>(
      id,
      columnValues: columnValues(RoadmapStepResource.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [RoadmapStepResource]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<RoadmapStepResource>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<RoadmapStepResourceUpdateTable>
    columnValues,
    required _is.WhereExpressionBuilder<RoadmapStepResourceTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<RoadmapStepResourceTable>? orderBy,
    _is.OrderByListBuilder<RoadmapStepResourceTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<RoadmapStepResource>(
      columnValues: columnValues(RoadmapStepResource.t.updateTable),
      where: where(RoadmapStepResource.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(RoadmapStepResource.t),
      orderByList: orderByList?.call(RoadmapStepResource.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [RoadmapStepResource]s in the list and returns the deleted rows.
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
  Future<List<RoadmapStepResource>> delete(
    _is.DatabaseSession session,
    List<RoadmapStepResource> rows, {
    _is.OrderByBuilder<RoadmapStepResourceTable>? orderBy,
    _is.OrderByListBuilder<RoadmapStepResourceTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<RoadmapStepResource>(
      rows,
      orderBy: orderBy?.call(RoadmapStepResource.t),
      orderByList: orderByList?.call(RoadmapStepResource.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [RoadmapStepResource].
  Future<RoadmapStepResource> deleteRow(
    _is.DatabaseSession session,
    RoadmapStepResource row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<RoadmapStepResource>(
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
  Future<List<RoadmapStepResource>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<RoadmapStepResourceTable> where,
    _is.OrderByBuilder<RoadmapStepResourceTable>? orderBy,
    _is.OrderByListBuilder<RoadmapStepResourceTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<RoadmapStepResource>(
      where: where(RoadmapStepResource.t),
      orderBy: orderBy?.call(RoadmapStepResource.t),
      orderByList: orderByList?.call(RoadmapStepResource.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<RoadmapStepResourceTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<RoadmapStepResource>(
      where: where?.call(RoadmapStepResource.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [RoadmapStepResource] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<RoadmapStepResourceTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<RoadmapStepResource>(
      where: where(RoadmapStepResource.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
