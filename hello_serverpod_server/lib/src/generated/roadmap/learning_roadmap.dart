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
import '../roadmap/roadmap_status.dart' as _i0og1rcz;

abstract class LearningRoadmap
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  LearningRoadmap._({
    this.id,
    required this.authUserId,
    required this.title,
    required this.description,
    this.relatedLearningGoalId,
    _i0og1rcz.RoadmapStatus? status,
    required this.createdAt,
    required this.updatedAt,
  }) : status = status ?? _i0og1rcz.RoadmapStatus.draft;

  factory LearningRoadmap({
    int? id,
    required String authUserId,
    required String title,
    required String description,
    int? relatedLearningGoalId,
    _i0og1rcz.RoadmapStatus? status,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _LearningRoadmapImpl;

  factory LearningRoadmap.fromJson(Map<String, dynamic> jsonSerialization) {
    return LearningRoadmap(
      id: jsonSerialization['id'] as int?,
      authUserId: jsonSerialization['authUserId'] as String,
      title: jsonSerialization['title'] as String,
      description: jsonSerialization['description'] as String,
      relatedLearningGoalId: jsonSerialization['relatedLearningGoalId'] as int?,
      status: jsonSerialization['status'] == null
          ? null
          : _i0og1rcz.RoadmapStatus.fromJson(
              (jsonSerialization['status'] as String),
            ),
      createdAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
      updatedAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['updatedAt'],
      ),
    );
  }

  static final t = LearningRoadmapTable();

  static const db = LearningRoadmapRepository._();

  @override
  int? id;

  String authUserId;

  String title;

  String description;

  int? relatedLearningGoalId;

  _i0og1rcz.RoadmapStatus status;

  DateTime createdAt;

  DateTime updatedAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [LearningRoadmap]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  LearningRoadmap copyWith({
    int? id,
    String? authUserId,
    String? title,
    String? description,
    int? relatedLearningGoalId,
    _i0og1rcz.RoadmapStatus? status,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'LearningRoadmap',
      if (id != null) 'id': id,
      'authUserId': authUserId,
      'title': title,
      'description': description,
      if (relatedLearningGoalId != null)
        'relatedLearningGoalId': relatedLearningGoalId,
      'status': status.toJson(),
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'LearningRoadmap',
      if (id != null) 'id': id,
      'authUserId': authUserId,
      'title': title,
      'description': description,
      if (relatedLearningGoalId != null)
        'relatedLearningGoalId': relatedLearningGoalId,
      'status': status.toJson(),
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  static LearningRoadmapInclude include() {
    return LearningRoadmapInclude._();
  }

  static LearningRoadmapIncludeList includeList({
    _is.WhereExpressionBuilder<LearningRoadmapTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<LearningRoadmapTable>? orderBy,
    _is.OrderByListBuilder<LearningRoadmapTable>? orderByList,
    LearningRoadmapInclude? include,
  }) {
    return LearningRoadmapIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(LearningRoadmap.t),
      orderByList: orderByList?.call(LearningRoadmap.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _LearningRoadmapImpl extends LearningRoadmap {
  _LearningRoadmapImpl({
    int? id,
    required String authUserId,
    required String title,
    required String description,
    int? relatedLearningGoalId,
    _i0og1rcz.RoadmapStatus? status,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) : super._(
         id: id,
         authUserId: authUserId,
         title: title,
         description: description,
         relatedLearningGoalId: relatedLearningGoalId,
         status: status,
         createdAt: createdAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [LearningRoadmap]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  LearningRoadmap copyWith({
    Object? id = _Undefined,
    String? authUserId,
    String? title,
    String? description,
    Object? relatedLearningGoalId = _Undefined,
    _i0og1rcz.RoadmapStatus? status,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return LearningRoadmap(
      id: id is int? ? id : this.id,
      authUserId: authUserId ?? this.authUserId,
      title: title ?? this.title,
      description: description ?? this.description,
      relatedLearningGoalId: relatedLearningGoalId is int?
          ? relatedLearningGoalId
          : this.relatedLearningGoalId,
      status: status ?? this.status,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}

class LearningRoadmapUpdateTable extends _is.UpdateTable<LearningRoadmapTable> {
  LearningRoadmapUpdateTable(super.table);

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

  _is.ColumnValue<int, int> relatedLearningGoalId(int? value) =>
      _is.ColumnValue(
        table.relatedLearningGoalId,
        value,
      );

  _is.ColumnValue<_i0og1rcz.RoadmapStatus, _i0og1rcz.RoadmapStatus> status(
    _i0og1rcz.RoadmapStatus value,
  ) => _is.ColumnValue(
    table.status,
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

class LearningRoadmapTable extends _is.Table<int?> {
  LearningRoadmapTable({super.tableRelation})
    : super(tableName: 'learning_roadmap') {
    updateTable = LearningRoadmapUpdateTable(this);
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
    relatedLearningGoalId = _is.ColumnInt(
      'relatedLearningGoalId',
      this,
    );
    status = _is.ColumnEnum(
      'status',
      this,
      _is.EnumSerialization.byName,
      hasDefault: true,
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

  late final LearningRoadmapUpdateTable updateTable;

  late final _is.ColumnString authUserId;

  late final _is.ColumnString title;

  late final _is.ColumnString description;

  late final _is.ColumnInt relatedLearningGoalId;

  late final _is.ColumnEnum<_i0og1rcz.RoadmapStatus> status;

  late final _is.ColumnDateTime createdAt;

  late final _is.ColumnDateTime updatedAt;

  @override
  List<_is.Column> get columns => [
    id,
    authUserId,
    title,
    description,
    relatedLearningGoalId,
    status,
    createdAt,
    updatedAt,
  ];
}

class LearningRoadmapInclude extends _is.IncludeObject {
  LearningRoadmapInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => LearningRoadmap.t;
}

class LearningRoadmapIncludeList extends _is.IncludeList {
  LearningRoadmapIncludeList._({
    _is.WhereExpressionBuilder<LearningRoadmapTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(LearningRoadmap.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => LearningRoadmap.t;
}

class LearningRoadmapRepository {
  const LearningRoadmapRepository._();

  /// Returns a list of [LearningRoadmap]s matching the given query parameters.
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
  Future<List<LearningRoadmap>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<LearningRoadmapTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<LearningRoadmapTable>? orderBy,
    _is.OrderByListBuilder<LearningRoadmapTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<LearningRoadmap>(
      where: where?.call(LearningRoadmap.t),
      orderBy: orderBy?.call(LearningRoadmap.t),
      orderByList: orderByList?.call(LearningRoadmap.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [LearningRoadmap]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `LearningRoadmap.t`.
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
  _ida.Stream<List<LearningRoadmap>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<LearningRoadmapTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<LearningRoadmapTable>? orderBy,
    _is.OrderByListBuilder<LearningRoadmapTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<LearningRoadmap>(
      where: where?.call(LearningRoadmap.t),
      orderBy: orderBy?.call(LearningRoadmap.t),
      orderByList: orderByList?.call(LearningRoadmap.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [LearningRoadmap] matching the given query parameters.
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
  Future<LearningRoadmap?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<LearningRoadmapTable>? where,
    int? offset,
    _is.OrderByBuilder<LearningRoadmapTable>? orderBy,
    _is.OrderByListBuilder<LearningRoadmapTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<LearningRoadmap>(
      where: where?.call(LearningRoadmap.t),
      orderBy: orderBy?.call(LearningRoadmap.t),
      orderByList: orderByList?.call(LearningRoadmap.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [LearningRoadmap] by its [id] or null if no such row exists.
  Future<LearningRoadmap?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<LearningRoadmap>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [LearningRoadmap]s in the list and returns the inserted rows.
  ///
  /// The returned [LearningRoadmap]s will have their `id` fields set.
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
  Future<List<LearningRoadmap>> insert(
    _is.DatabaseSession session,
    List<LearningRoadmap> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<LearningRoadmap>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [LearningRoadmap] and returns the inserted row.
  ///
  /// The returned [LearningRoadmap] will have its `id` field set.
  Future<LearningRoadmap> insertRow(
    _is.DatabaseSession session,
    LearningRoadmap row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<LearningRoadmap>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [LearningRoadmap]s in the list and returns the resulting rows.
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
  /// The returned [LearningRoadmap]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<LearningRoadmap>> upsert(
    _is.DatabaseSession session,
    List<LearningRoadmap> rows, {
    required _is.ColumnSelections<LearningRoadmapTable> conflictColumns,
    _is.ColumnSelections<LearningRoadmapTable>? updateColumns,
    _is.WhereExpressionBuilder<LearningRoadmapTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<LearningRoadmap>(
      rows,
      conflictColumns: conflictColumns(LearningRoadmap.t),
      updateColumns: updateColumns?.call(LearningRoadmap.t),
      updateWhere: updateWhere?.call(LearningRoadmap.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [LearningRoadmap] and returns the resulting row.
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
  /// The returned [LearningRoadmap] will have its `id` field set.
  Future<LearningRoadmap?> upsertRow(
    _is.DatabaseSession session,
    LearningRoadmap row, {
    required _is.ColumnSelections<LearningRoadmapTable> conflictColumns,
    _is.ColumnSelections<LearningRoadmapTable>? updateColumns,
    _is.WhereExpressionBuilder<LearningRoadmapTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<LearningRoadmap>(
      row,
      conflictColumns: conflictColumns(LearningRoadmap.t),
      updateColumns: updateColumns?.call(LearningRoadmap.t),
      updateWhere: updateWhere?.call(LearningRoadmap.t),
      transaction: transaction,
    );
  }

  /// Updates all [LearningRoadmap]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<LearningRoadmap>> update(
    _is.DatabaseSession session,
    List<LearningRoadmap> rows, {
    _is.ColumnSelections<LearningRoadmapTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<LearningRoadmap>(
      rows,
      columns: columns?.call(LearningRoadmap.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [LearningRoadmap]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<LearningRoadmap> updateRow(
    _is.DatabaseSession session,
    LearningRoadmap row, {
    _is.ColumnSelections<LearningRoadmapTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<LearningRoadmap>(
      row,
      columns: columns?.call(LearningRoadmap.t),
      transaction: transaction,
    );
  }

  /// Updates a single [LearningRoadmap] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<LearningRoadmap?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<LearningRoadmapUpdateTable>
    columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<LearningRoadmap>(
      id,
      columnValues: columnValues(LearningRoadmap.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [LearningRoadmap]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<LearningRoadmap>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<LearningRoadmapUpdateTable>
    columnValues,
    required _is.WhereExpressionBuilder<LearningRoadmapTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<LearningRoadmapTable>? orderBy,
    _is.OrderByListBuilder<LearningRoadmapTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<LearningRoadmap>(
      columnValues: columnValues(LearningRoadmap.t.updateTable),
      where: where(LearningRoadmap.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(LearningRoadmap.t),
      orderByList: orderByList?.call(LearningRoadmap.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [LearningRoadmap]s in the list and returns the deleted rows.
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
  Future<List<LearningRoadmap>> delete(
    _is.DatabaseSession session,
    List<LearningRoadmap> rows, {
    _is.OrderByBuilder<LearningRoadmapTable>? orderBy,
    _is.OrderByListBuilder<LearningRoadmapTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<LearningRoadmap>(
      rows,
      orderBy: orderBy?.call(LearningRoadmap.t),
      orderByList: orderByList?.call(LearningRoadmap.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [LearningRoadmap].
  Future<LearningRoadmap> deleteRow(
    _is.DatabaseSession session,
    LearningRoadmap row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<LearningRoadmap>(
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
  Future<List<LearningRoadmap>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<LearningRoadmapTable> where,
    _is.OrderByBuilder<LearningRoadmapTable>? orderBy,
    _is.OrderByListBuilder<LearningRoadmapTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<LearningRoadmap>(
      where: where(LearningRoadmap.t),
      orderBy: orderBy?.call(LearningRoadmap.t),
      orderByList: orderByList?.call(LearningRoadmap.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<LearningRoadmapTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<LearningRoadmap>(
      where: where?.call(LearningRoadmap.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [LearningRoadmap] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<LearningRoadmapTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<LearningRoadmap>(
      where: where(LearningRoadmap.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
