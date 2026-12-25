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

abstract class DevicePushToken
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  DevicePushToken._({
    this.id,
    required this.authUserId,
    required this.platform,
    required this.token,
    this.appVersion,
    bool? isActive,
    required this.lastSeenAt,
    required this.createdAt,
    required this.updatedAt,
  }) : isActive = isActive ?? true;

  factory DevicePushToken({
    int? id,
    required String authUserId,
    required String platform,
    required String token,
    String? appVersion,
    bool? isActive,
    required DateTime lastSeenAt,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _DevicePushTokenImpl;

  factory DevicePushToken.fromJson(Map<String, dynamic> jsonSerialization) {
    return DevicePushToken(
      id: jsonSerialization['id'] as int?,
      authUserId: jsonSerialization['authUserId'] as String,
      platform: jsonSerialization['platform'] as String,
      token: jsonSerialization['token'] as String,
      appVersion: jsonSerialization['appVersion'] as String?,
      isActive: jsonSerialization['isActive'] == null
          ? null
          : _is.BoolJsonExtension.fromJson(jsonSerialization['isActive']),
      lastSeenAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['lastSeenAt'],
      ),
      createdAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
      updatedAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['updatedAt'],
      ),
    );
  }

  static final t = DevicePushTokenTable();

  static const db = DevicePushTokenRepository._();

  @override
  int? id;

  String authUserId;

  String platform;

  String token;

  String? appVersion;

  bool isActive;

  DateTime lastSeenAt;

  DateTime createdAt;

  DateTime updatedAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [DevicePushToken]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  DevicePushToken copyWith({
    int? id,
    String? authUserId,
    String? platform,
    String? token,
    String? appVersion,
    bool? isActive,
    DateTime? lastSeenAt,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'DevicePushToken',
      if (id != null) 'id': id,
      'authUserId': authUserId,
      'platform': platform,
      'token': token,
      if (appVersion != null) 'appVersion': appVersion,
      'isActive': isActive,
      'lastSeenAt': lastSeenAt.toJson(),
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'DevicePushToken',
      if (id != null) 'id': id,
      'authUserId': authUserId,
      'platform': platform,
      'token': token,
      if (appVersion != null) 'appVersion': appVersion,
      'isActive': isActive,
      'lastSeenAt': lastSeenAt.toJson(),
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  static DevicePushTokenInclude include() {
    return DevicePushTokenInclude._();
  }

  static DevicePushTokenIncludeList includeList({
    _is.WhereExpressionBuilder<DevicePushTokenTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<DevicePushTokenTable>? orderBy,
    _is.OrderByListBuilder<DevicePushTokenTable>? orderByList,
    DevicePushTokenInclude? include,
  }) {
    return DevicePushTokenIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(DevicePushToken.t),
      orderByList: orderByList?.call(DevicePushToken.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _DevicePushTokenImpl extends DevicePushToken {
  _DevicePushTokenImpl({
    int? id,
    required String authUserId,
    required String platform,
    required String token,
    String? appVersion,
    bool? isActive,
    required DateTime lastSeenAt,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) : super._(
         id: id,
         authUserId: authUserId,
         platform: platform,
         token: token,
         appVersion: appVersion,
         isActive: isActive,
         lastSeenAt: lastSeenAt,
         createdAt: createdAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [DevicePushToken]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  DevicePushToken copyWith({
    Object? id = _Undefined,
    String? authUserId,
    String? platform,
    String? token,
    Object? appVersion = _Undefined,
    bool? isActive,
    DateTime? lastSeenAt,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return DevicePushToken(
      id: id is int? ? id : this.id,
      authUserId: authUserId ?? this.authUserId,
      platform: platform ?? this.platform,
      token: token ?? this.token,
      appVersion: appVersion is String? ? appVersion : this.appVersion,
      isActive: isActive ?? this.isActive,
      lastSeenAt: lastSeenAt ?? this.lastSeenAt,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}

class DevicePushTokenUpdateTable extends _is.UpdateTable<DevicePushTokenTable> {
  DevicePushTokenUpdateTable(super.table);

  _is.ColumnValue<String, String> authUserId(String value) => _is.ColumnValue(
    table.authUserId,
    value,
  );

  _is.ColumnValue<String, String> platform(String value) => _is.ColumnValue(
    table.platform,
    value,
  );

  _is.ColumnValue<String, String> token(String value) => _is.ColumnValue(
    table.token,
    value,
  );

  _is.ColumnValue<String, String> appVersion(String? value) => _is.ColumnValue(
    table.appVersion,
    value,
  );

  _is.ColumnValue<bool, bool> isActive(bool value) => _is.ColumnValue(
    table.isActive,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> lastSeenAt(DateTime value) =>
      _is.ColumnValue(
        table.lastSeenAt,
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

class DevicePushTokenTable extends _is.Table<int?> {
  DevicePushTokenTable({super.tableRelation})
    : super(tableName: 'push_device_token') {
    updateTable = DevicePushTokenUpdateTable(this);
    authUserId = _is.ColumnString(
      'authUserId',
      this,
    );
    platform = _is.ColumnString(
      'platform',
      this,
    );
    token = _is.ColumnString(
      'token',
      this,
    );
    appVersion = _is.ColumnString(
      'appVersion',
      this,
    );
    isActive = _is.ColumnBool(
      'isActive',
      this,
      hasDefault: true,
    );
    lastSeenAt = _is.ColumnDateTime(
      'lastSeenAt',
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

  late final DevicePushTokenUpdateTable updateTable;

  late final _is.ColumnString authUserId;

  late final _is.ColumnString platform;

  late final _is.ColumnString token;

  late final _is.ColumnString appVersion;

  late final _is.ColumnBool isActive;

  late final _is.ColumnDateTime lastSeenAt;

  late final _is.ColumnDateTime createdAt;

  late final _is.ColumnDateTime updatedAt;

  @override
  List<_is.Column> get columns => [
    id,
    authUserId,
    platform,
    token,
    appVersion,
    isActive,
    lastSeenAt,
    createdAt,
    updatedAt,
  ];
}

class DevicePushTokenInclude extends _is.IncludeObject {
  DevicePushTokenInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => DevicePushToken.t;
}

class DevicePushTokenIncludeList extends _is.IncludeList {
  DevicePushTokenIncludeList._({
    _is.WhereExpressionBuilder<DevicePushTokenTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(DevicePushToken.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => DevicePushToken.t;
}

class DevicePushTokenRepository {
  const DevicePushTokenRepository._();

  /// Returns a list of [DevicePushToken]s matching the given query parameters.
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
  Future<List<DevicePushToken>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<DevicePushTokenTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<DevicePushTokenTable>? orderBy,
    _is.OrderByListBuilder<DevicePushTokenTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<DevicePushToken>(
      where: where?.call(DevicePushToken.t),
      orderBy: orderBy?.call(DevicePushToken.t),
      orderByList: orderByList?.call(DevicePushToken.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [DevicePushToken]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `DevicePushToken.t`.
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
  _ida.Stream<List<DevicePushToken>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<DevicePushTokenTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<DevicePushTokenTable>? orderBy,
    _is.OrderByListBuilder<DevicePushTokenTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<DevicePushToken>(
      where: where?.call(DevicePushToken.t),
      orderBy: orderBy?.call(DevicePushToken.t),
      orderByList: orderByList?.call(DevicePushToken.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [DevicePushToken] matching the given query parameters.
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
  Future<DevicePushToken?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<DevicePushTokenTable>? where,
    int? offset,
    _is.OrderByBuilder<DevicePushTokenTable>? orderBy,
    _is.OrderByListBuilder<DevicePushTokenTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<DevicePushToken>(
      where: where?.call(DevicePushToken.t),
      orderBy: orderBy?.call(DevicePushToken.t),
      orderByList: orderByList?.call(DevicePushToken.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [DevicePushToken] by its [id] or null if no such row exists.
  Future<DevicePushToken?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<DevicePushToken>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [DevicePushToken]s in the list and returns the inserted rows.
  ///
  /// The returned [DevicePushToken]s will have their `id` fields set.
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
  Future<List<DevicePushToken>> insert(
    _is.DatabaseSession session,
    List<DevicePushToken> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<DevicePushToken>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [DevicePushToken] and returns the inserted row.
  ///
  /// The returned [DevicePushToken] will have its `id` field set.
  Future<DevicePushToken> insertRow(
    _is.DatabaseSession session,
    DevicePushToken row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<DevicePushToken>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [DevicePushToken]s in the list and returns the resulting rows.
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
  /// The returned [DevicePushToken]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<DevicePushToken>> upsert(
    _is.DatabaseSession session,
    List<DevicePushToken> rows, {
    required _is.ColumnSelections<DevicePushTokenTable> conflictColumns,
    _is.ColumnSelections<DevicePushTokenTable>? updateColumns,
    _is.WhereExpressionBuilder<DevicePushTokenTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<DevicePushToken>(
      rows,
      conflictColumns: conflictColumns(DevicePushToken.t),
      updateColumns: updateColumns?.call(DevicePushToken.t),
      updateWhere: updateWhere?.call(DevicePushToken.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [DevicePushToken] and returns the resulting row.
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
  /// The returned [DevicePushToken] will have its `id` field set.
  Future<DevicePushToken?> upsertRow(
    _is.DatabaseSession session,
    DevicePushToken row, {
    required _is.ColumnSelections<DevicePushTokenTable> conflictColumns,
    _is.ColumnSelections<DevicePushTokenTable>? updateColumns,
    _is.WhereExpressionBuilder<DevicePushTokenTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<DevicePushToken>(
      row,
      conflictColumns: conflictColumns(DevicePushToken.t),
      updateColumns: updateColumns?.call(DevicePushToken.t),
      updateWhere: updateWhere?.call(DevicePushToken.t),
      transaction: transaction,
    );
  }

  /// Updates all [DevicePushToken]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<DevicePushToken>> update(
    _is.DatabaseSession session,
    List<DevicePushToken> rows, {
    _is.ColumnSelections<DevicePushTokenTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<DevicePushToken>(
      rows,
      columns: columns?.call(DevicePushToken.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [DevicePushToken]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<DevicePushToken> updateRow(
    _is.DatabaseSession session,
    DevicePushToken row, {
    _is.ColumnSelections<DevicePushTokenTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<DevicePushToken>(
      row,
      columns: columns?.call(DevicePushToken.t),
      transaction: transaction,
    );
  }

  /// Updates a single [DevicePushToken] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<DevicePushToken?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<DevicePushTokenUpdateTable>
    columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<DevicePushToken>(
      id,
      columnValues: columnValues(DevicePushToken.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [DevicePushToken]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<DevicePushToken>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<DevicePushTokenUpdateTable>
    columnValues,
    required _is.WhereExpressionBuilder<DevicePushTokenTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<DevicePushTokenTable>? orderBy,
    _is.OrderByListBuilder<DevicePushTokenTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<DevicePushToken>(
      columnValues: columnValues(DevicePushToken.t.updateTable),
      where: where(DevicePushToken.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(DevicePushToken.t),
      orderByList: orderByList?.call(DevicePushToken.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [DevicePushToken]s in the list and returns the deleted rows.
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
  Future<List<DevicePushToken>> delete(
    _is.DatabaseSession session,
    List<DevicePushToken> rows, {
    _is.OrderByBuilder<DevicePushTokenTable>? orderBy,
    _is.OrderByListBuilder<DevicePushTokenTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<DevicePushToken>(
      rows,
      orderBy: orderBy?.call(DevicePushToken.t),
      orderByList: orderByList?.call(DevicePushToken.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [DevicePushToken].
  Future<DevicePushToken> deleteRow(
    _is.DatabaseSession session,
    DevicePushToken row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<DevicePushToken>(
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
  Future<List<DevicePushToken>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<DevicePushTokenTable> where,
    _is.OrderByBuilder<DevicePushTokenTable>? orderBy,
    _is.OrderByListBuilder<DevicePushTokenTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<DevicePushToken>(
      where: where(DevicePushToken.t),
      orderBy: orderBy?.call(DevicePushToken.t),
      orderByList: orderByList?.call(DevicePushToken.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<DevicePushTokenTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<DevicePushToken>(
      where: where?.call(DevicePushToken.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [DevicePushToken] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<DevicePushTokenTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<DevicePushToken>(
      where: where(DevicePushToken.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
