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
import '../learning_goals/goal_status.dart' as _ivgog20u;

abstract class LearningGoal
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  LearningGoal._({
    this.id,
    this.authUserId,
    required this.title,
    required this.description,
    required this.category,
    this.targetDate,
    _ivgog20u.GoalStatus? status,
    required this.createdAt,
    required this.updatedAt,
  }) : status = status ?? _ivgog20u.GoalStatus.active;

  factory LearningGoal({
    int? id,
    String? authUserId,
    required String title,
    required String description,
    required String category,
    DateTime? targetDate,
    _ivgog20u.GoalStatus? status,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _LearningGoalImpl;

  factory LearningGoal.fromJson(Map<String, dynamic> jsonSerialization) {
    return LearningGoal(
      id: jsonSerialization['id'] as int?,
      authUserId: jsonSerialization['authUserId'] as String?,
      title: jsonSerialization['title'] as String,
      description: jsonSerialization['description'] as String,
      category: jsonSerialization['category'] as String,
      targetDate: jsonSerialization['targetDate'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['targetDate']),
      status: jsonSerialization['status'] == null
          ? null
          : _ivgog20u.GoalStatus.fromJson(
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

  static final t = LearningGoalTable();

  static const db = LearningGoalRepository._();

  @override
  int? id;

  String? authUserId;

  String title;

  String description;

  String category;

  DateTime? targetDate;

  _ivgog20u.GoalStatus status;

  DateTime createdAt;

  DateTime updatedAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [LearningGoal]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  LearningGoal copyWith({
    int? id,
    String? authUserId,
    String? title,
    String? description,
    String? category,
    DateTime? targetDate = const _is.$UndefinedDateTime(),
    _ivgog20u.GoalStatus? status,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'LearningGoal',
      if (id != null) 'id': id,
      if (authUserId != null) 'authUserId': authUserId,
      'title': title,
      'description': description,
      'category': category,
      if (targetDate != null) 'targetDate': targetDate?.toJson(),
      'status': status.toJson(),
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'LearningGoal',
      if (id != null) 'id': id,
      if (authUserId != null) 'authUserId': authUserId,
      'title': title,
      'description': description,
      'category': category,
      if (targetDate != null) 'targetDate': targetDate?.toJson(),
      'status': status.toJson(),
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  static LearningGoalInclude include() {
    return LearningGoalInclude._();
  }

  static LearningGoalIncludeList includeList({
    _is.WhereExpressionBuilder<LearningGoalTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<LearningGoalTable>? orderBy,
    _is.OrderByListBuilder<LearningGoalTable>? orderByList,
    LearningGoalInclude? include,
  }) {
    return LearningGoalIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(LearningGoal.t),
      orderByList: orderByList?.call(LearningGoal.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _LearningGoalImpl extends LearningGoal {
  _LearningGoalImpl({
    int? id,
    String? authUserId,
    required String title,
    required String description,
    required String category,
    DateTime? targetDate,
    _ivgog20u.GoalStatus? status,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) : super._(
         id: id,
         authUserId: authUserId,
         title: title,
         description: description,
         category: category,
         targetDate: targetDate,
         status: status,
         createdAt: createdAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [LearningGoal]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  LearningGoal copyWith({
    Object? id = _Undefined,
    Object? authUserId = _Undefined,
    String? title,
    String? description,
    String? category,
    DateTime? targetDate = const _is.$UndefinedDateTime(),
    _ivgog20u.GoalStatus? status,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return LearningGoal(
      id: id is int? ? id : this.id,
      authUserId: authUserId is String? ? authUserId : this.authUserId,
      title: title ?? this.title,
      description: description ?? this.description,
      category: category ?? this.category,
      targetDate: targetDate is _is.UndefinedSentinel
          ? this.targetDate
          : targetDate,
      status: status ?? this.status,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}

class LearningGoalUpdateTable extends _is.UpdateTable<LearningGoalTable> {
  LearningGoalUpdateTable(super.table);

  _is.ColumnValue<String, String> authUserId(String? value) => _is.ColumnValue(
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

  _is.ColumnValue<String, String> category(String value) => _is.ColumnValue(
    table.category,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> targetDate(DateTime? value) =>
      _is.ColumnValue(
        table.targetDate,
        value,
      );

  _is.ColumnValue<_ivgog20u.GoalStatus, _ivgog20u.GoalStatus> status(
    _ivgog20u.GoalStatus value,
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

class LearningGoalTable extends _is.Table<int?> {
  LearningGoalTable({super.tableRelation}) : super(tableName: 'learning_goal') {
    updateTable = LearningGoalUpdateTable(this);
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
    category = _is.ColumnString(
      'category',
      this,
    );
    targetDate = _is.ColumnDateTime(
      'targetDate',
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

  late final LearningGoalUpdateTable updateTable;

  late final _is.ColumnString authUserId;

  late final _is.ColumnString title;

  late final _is.ColumnString description;

  late final _is.ColumnString category;

  late final _is.ColumnDateTime targetDate;

  late final _is.ColumnEnum<_ivgog20u.GoalStatus> status;

  late final _is.ColumnDateTime createdAt;

  late final _is.ColumnDateTime updatedAt;

  @override
  List<_is.Column> get columns => [
    id,
    authUserId,
    title,
    description,
    category,
    targetDate,
    status,
    createdAt,
    updatedAt,
  ];
}

class LearningGoalInclude extends _is.IncludeObject {
  LearningGoalInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => LearningGoal.t;
}

class LearningGoalIncludeList extends _is.IncludeList {
  LearningGoalIncludeList._({
    _is.WhereExpressionBuilder<LearningGoalTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(LearningGoal.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => LearningGoal.t;
}

class LearningGoalRepository {
  const LearningGoalRepository._();

  /// Returns a list of [LearningGoal]s matching the given query parameters.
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
  Future<List<LearningGoal>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<LearningGoalTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<LearningGoalTable>? orderBy,
    _is.OrderByListBuilder<LearningGoalTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<LearningGoal>(
      where: where?.call(LearningGoal.t),
      orderBy: orderBy?.call(LearningGoal.t),
      orderByList: orderByList?.call(LearningGoal.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [LearningGoal]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `LearningGoal.t`.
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
  _ida.Stream<List<LearningGoal>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<LearningGoalTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<LearningGoalTable>? orderBy,
    _is.OrderByListBuilder<LearningGoalTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<LearningGoal>(
      where: where?.call(LearningGoal.t),
      orderBy: orderBy?.call(LearningGoal.t),
      orderByList: orderByList?.call(LearningGoal.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [LearningGoal] matching the given query parameters.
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
  Future<LearningGoal?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<LearningGoalTable>? where,
    int? offset,
    _is.OrderByBuilder<LearningGoalTable>? orderBy,
    _is.OrderByListBuilder<LearningGoalTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<LearningGoal>(
      where: where?.call(LearningGoal.t),
      orderBy: orderBy?.call(LearningGoal.t),
      orderByList: orderByList?.call(LearningGoal.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [LearningGoal] by its [id] or null if no such row exists.
  Future<LearningGoal?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<LearningGoal>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [LearningGoal]s in the list and returns the inserted rows.
  ///
  /// The returned [LearningGoal]s will have their `id` fields set.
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
  Future<List<LearningGoal>> insert(
    _is.DatabaseSession session,
    List<LearningGoal> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<LearningGoal>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [LearningGoal] and returns the inserted row.
  ///
  /// The returned [LearningGoal] will have its `id` field set.
  Future<LearningGoal> insertRow(
    _is.DatabaseSession session,
    LearningGoal row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<LearningGoal>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [LearningGoal]s in the list and returns the resulting rows.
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
  /// The returned [LearningGoal]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<LearningGoal>> upsert(
    _is.DatabaseSession session,
    List<LearningGoal> rows, {
    required _is.ColumnSelections<LearningGoalTable> conflictColumns,
    _is.ColumnSelections<LearningGoalTable>? updateColumns,
    _is.WhereExpressionBuilder<LearningGoalTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<LearningGoal>(
      rows,
      conflictColumns: conflictColumns(LearningGoal.t),
      updateColumns: updateColumns?.call(LearningGoal.t),
      updateWhere: updateWhere?.call(LearningGoal.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [LearningGoal] and returns the resulting row.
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
  /// The returned [LearningGoal] will have its `id` field set.
  Future<LearningGoal?> upsertRow(
    _is.DatabaseSession session,
    LearningGoal row, {
    required _is.ColumnSelections<LearningGoalTable> conflictColumns,
    _is.ColumnSelections<LearningGoalTable>? updateColumns,
    _is.WhereExpressionBuilder<LearningGoalTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<LearningGoal>(
      row,
      conflictColumns: conflictColumns(LearningGoal.t),
      updateColumns: updateColumns?.call(LearningGoal.t),
      updateWhere: updateWhere?.call(LearningGoal.t),
      transaction: transaction,
    );
  }

  /// Updates all [LearningGoal]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<LearningGoal>> update(
    _is.DatabaseSession session,
    List<LearningGoal> rows, {
    _is.ColumnSelections<LearningGoalTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<LearningGoal>(
      rows,
      columns: columns?.call(LearningGoal.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [LearningGoal]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<LearningGoal> updateRow(
    _is.DatabaseSession session,
    LearningGoal row, {
    _is.ColumnSelections<LearningGoalTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<LearningGoal>(
      row,
      columns: columns?.call(LearningGoal.t),
      transaction: transaction,
    );
  }

  /// Updates a single [LearningGoal] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<LearningGoal?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<LearningGoalUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<LearningGoal>(
      id,
      columnValues: columnValues(LearningGoal.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [LearningGoal]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<LearningGoal>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<LearningGoalUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<LearningGoalTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<LearningGoalTable>? orderBy,
    _is.OrderByListBuilder<LearningGoalTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<LearningGoal>(
      columnValues: columnValues(LearningGoal.t.updateTable),
      where: where(LearningGoal.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(LearningGoal.t),
      orderByList: orderByList?.call(LearningGoal.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [LearningGoal]s in the list and returns the deleted rows.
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
  Future<List<LearningGoal>> delete(
    _is.DatabaseSession session,
    List<LearningGoal> rows, {
    _is.OrderByBuilder<LearningGoalTable>? orderBy,
    _is.OrderByListBuilder<LearningGoalTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<LearningGoal>(
      rows,
      orderBy: orderBy?.call(LearningGoal.t),
      orderByList: orderByList?.call(LearningGoal.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [LearningGoal].
  Future<LearningGoal> deleteRow(
    _is.DatabaseSession session,
    LearningGoal row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<LearningGoal>(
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
  Future<List<LearningGoal>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<LearningGoalTable> where,
    _is.OrderByBuilder<LearningGoalTable>? orderBy,
    _is.OrderByListBuilder<LearningGoalTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<LearningGoal>(
      where: where(LearningGoal.t),
      orderBy: orderBy?.call(LearningGoal.t),
      orderByList: orderByList?.call(LearningGoal.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<LearningGoalTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<LearningGoal>(
      where: where?.call(LearningGoal.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [LearningGoal] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<LearningGoalTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<LearningGoal>(
      where: where(LearningGoal.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
