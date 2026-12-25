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
import '../notifications/notification_channel.dart' as _ikaunnpy;
import '../notifications/notification_delivery_status.dart' as _ie1gdsm4;

abstract class NotificationDeliveryAttempt
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  NotificationDeliveryAttempt._({
    this.id,
    required this.authUserId,
    required this.notificationId,
    required this.channel,
    required this.attemptNumber,
    required this.status,
    this.errorSummary,
    required this.attemptedAt,
  });

  factory NotificationDeliveryAttempt({
    int? id,
    required String authUserId,
    required int notificationId,
    required _ikaunnpy.NotificationChannel channel,
    required int attemptNumber,
    required _ie1gdsm4.NotificationDeliveryStatus status,
    String? errorSummary,
    required DateTime attemptedAt,
  }) = _NotificationDeliveryAttemptImpl;

  factory NotificationDeliveryAttempt.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return NotificationDeliveryAttempt(
      id: jsonSerialization['id'] as int?,
      authUserId: jsonSerialization['authUserId'] as String,
      notificationId: jsonSerialization['notificationId'] as int,
      channel: _ikaunnpy.NotificationChannel.fromJson(
        (jsonSerialization['channel'] as String),
      ),
      attemptNumber: jsonSerialization['attemptNumber'] as int,
      status: _ie1gdsm4.NotificationDeliveryStatus.fromJson(
        (jsonSerialization['status'] as String),
      ),
      errorSummary: jsonSerialization['errorSummary'] as String?,
      attemptedAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['attemptedAt'],
      ),
    );
  }

  static final t = NotificationDeliveryAttemptTable();

  static const db = NotificationDeliveryAttemptRepository._();

  @override
  int? id;

  String authUserId;

  int notificationId;

  _ikaunnpy.NotificationChannel channel;

  int attemptNumber;

  _ie1gdsm4.NotificationDeliveryStatus status;

  String? errorSummary;

  DateTime attemptedAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [NotificationDeliveryAttempt]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  NotificationDeliveryAttempt copyWith({
    int? id,
    String? authUserId,
    int? notificationId,
    _ikaunnpy.NotificationChannel? channel,
    int? attemptNumber,
    _ie1gdsm4.NotificationDeliveryStatus? status,
    String? errorSummary,
    DateTime? attemptedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'NotificationDeliveryAttempt',
      if (id != null) 'id': id,
      'authUserId': authUserId,
      'notificationId': notificationId,
      'channel': channel.toJson(),
      'attemptNumber': attemptNumber,
      'status': status.toJson(),
      if (errorSummary != null) 'errorSummary': errorSummary,
      'attemptedAt': attemptedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'NotificationDeliveryAttempt',
      if (id != null) 'id': id,
      'authUserId': authUserId,
      'notificationId': notificationId,
      'channel': channel.toJson(),
      'attemptNumber': attemptNumber,
      'status': status.toJson(),
      if (errorSummary != null) 'errorSummary': errorSummary,
      'attemptedAt': attemptedAt.toJson(),
    };
  }

  static NotificationDeliveryAttemptInclude include() {
    return NotificationDeliveryAttemptInclude._();
  }

  static NotificationDeliveryAttemptIncludeList includeList({
    _is.WhereExpressionBuilder<NotificationDeliveryAttemptTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<NotificationDeliveryAttemptTable>? orderBy,
    _is.OrderByListBuilder<NotificationDeliveryAttemptTable>? orderByList,
    NotificationDeliveryAttemptInclude? include,
  }) {
    return NotificationDeliveryAttemptIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(NotificationDeliveryAttempt.t),
      orderByList: orderByList?.call(NotificationDeliveryAttempt.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _NotificationDeliveryAttemptImpl extends NotificationDeliveryAttempt {
  _NotificationDeliveryAttemptImpl({
    int? id,
    required String authUserId,
    required int notificationId,
    required _ikaunnpy.NotificationChannel channel,
    required int attemptNumber,
    required _ie1gdsm4.NotificationDeliveryStatus status,
    String? errorSummary,
    required DateTime attemptedAt,
  }) : super._(
         id: id,
         authUserId: authUserId,
         notificationId: notificationId,
         channel: channel,
         attemptNumber: attemptNumber,
         status: status,
         errorSummary: errorSummary,
         attemptedAt: attemptedAt,
       );

  /// Returns a shallow copy of this [NotificationDeliveryAttempt]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  NotificationDeliveryAttempt copyWith({
    Object? id = _Undefined,
    String? authUserId,
    int? notificationId,
    _ikaunnpy.NotificationChannel? channel,
    int? attemptNumber,
    _ie1gdsm4.NotificationDeliveryStatus? status,
    Object? errorSummary = _Undefined,
    DateTime? attemptedAt,
  }) {
    return NotificationDeliveryAttempt(
      id: id is int? ? id : this.id,
      authUserId: authUserId ?? this.authUserId,
      notificationId: notificationId ?? this.notificationId,
      channel: channel ?? this.channel,
      attemptNumber: attemptNumber ?? this.attemptNumber,
      status: status ?? this.status,
      errorSummary: errorSummary is String? ? errorSummary : this.errorSummary,
      attemptedAt: attemptedAt ?? this.attemptedAt,
    );
  }
}

class NotificationDeliveryAttemptUpdateTable
    extends _is.UpdateTable<NotificationDeliveryAttemptTable> {
  NotificationDeliveryAttemptUpdateTable(super.table);

  _is.ColumnValue<String, String> authUserId(String value) => _is.ColumnValue(
    table.authUserId,
    value,
  );

  _is.ColumnValue<int, int> notificationId(int value) => _is.ColumnValue(
    table.notificationId,
    value,
  );

  _is.ColumnValue<_ikaunnpy.NotificationChannel, _ikaunnpy.NotificationChannel>
  channel(_ikaunnpy.NotificationChannel value) => _is.ColumnValue(
    table.channel,
    value,
  );

  _is.ColumnValue<int, int> attemptNumber(int value) => _is.ColumnValue(
    table.attemptNumber,
    value,
  );

  _is.ColumnValue<
    _ie1gdsm4.NotificationDeliveryStatus,
    _ie1gdsm4.NotificationDeliveryStatus
  >
  status(_ie1gdsm4.NotificationDeliveryStatus value) => _is.ColumnValue(
    table.status,
    value,
  );

  _is.ColumnValue<String, String> errorSummary(String? value) =>
      _is.ColumnValue(
        table.errorSummary,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> attemptedAt(DateTime value) =>
      _is.ColumnValue(
        table.attemptedAt,
        value,
      );
}

class NotificationDeliveryAttemptTable extends _is.Table<int?> {
  NotificationDeliveryAttemptTable({super.tableRelation})
    : super(tableName: 'notification_delivery_attempt') {
    updateTable = NotificationDeliveryAttemptUpdateTable(this);
    authUserId = _is.ColumnString(
      'authUserId',
      this,
    );
    notificationId = _is.ColumnInt(
      'notificationId',
      this,
    );
    channel = _is.ColumnEnum(
      'channel',
      this,
      _is.EnumSerialization.byName,
    );
    attemptNumber = _is.ColumnInt(
      'attemptNumber',
      this,
    );
    status = _is.ColumnEnum(
      'status',
      this,
      _is.EnumSerialization.byName,
    );
    errorSummary = _is.ColumnString(
      'errorSummary',
      this,
    );
    attemptedAt = _is.ColumnDateTime(
      'attemptedAt',
      this,
    );
  }

  late final NotificationDeliveryAttemptUpdateTable updateTable;

  late final _is.ColumnString authUserId;

  late final _is.ColumnInt notificationId;

  late final _is.ColumnEnum<_ikaunnpy.NotificationChannel> channel;

  late final _is.ColumnInt attemptNumber;

  late final _is.ColumnEnum<_ie1gdsm4.NotificationDeliveryStatus> status;

  late final _is.ColumnString errorSummary;

  late final _is.ColumnDateTime attemptedAt;

  @override
  List<_is.Column> get columns => [
    id,
    authUserId,
    notificationId,
    channel,
    attemptNumber,
    status,
    errorSummary,
    attemptedAt,
  ];
}

class NotificationDeliveryAttemptInclude extends _is.IncludeObject {
  NotificationDeliveryAttemptInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => NotificationDeliveryAttempt.t;
}

class NotificationDeliveryAttemptIncludeList extends _is.IncludeList {
  NotificationDeliveryAttemptIncludeList._({
    _is.WhereExpressionBuilder<NotificationDeliveryAttemptTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(NotificationDeliveryAttempt.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => NotificationDeliveryAttempt.t;
}

class NotificationDeliveryAttemptRepository {
  const NotificationDeliveryAttemptRepository._();

  /// Returns a list of [NotificationDeliveryAttempt]s matching the given query parameters.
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
  Future<List<NotificationDeliveryAttempt>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<NotificationDeliveryAttemptTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<NotificationDeliveryAttemptTable>? orderBy,
    _is.OrderByListBuilder<NotificationDeliveryAttemptTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<NotificationDeliveryAttempt>(
      where: where?.call(NotificationDeliveryAttempt.t),
      orderBy: orderBy?.call(NotificationDeliveryAttempt.t),
      orderByList: orderByList?.call(NotificationDeliveryAttempt.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [NotificationDeliveryAttempt]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `NotificationDeliveryAttempt.t`.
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
  _ida.Stream<List<NotificationDeliveryAttempt>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<NotificationDeliveryAttemptTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<NotificationDeliveryAttemptTable>? orderBy,
    _is.OrderByListBuilder<NotificationDeliveryAttemptTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<NotificationDeliveryAttempt>(
      where: where?.call(NotificationDeliveryAttempt.t),
      orderBy: orderBy?.call(NotificationDeliveryAttempt.t),
      orderByList: orderByList?.call(NotificationDeliveryAttempt.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [NotificationDeliveryAttempt] matching the given query parameters.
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
  Future<NotificationDeliveryAttempt?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<NotificationDeliveryAttemptTable>? where,
    int? offset,
    _is.OrderByBuilder<NotificationDeliveryAttemptTable>? orderBy,
    _is.OrderByListBuilder<NotificationDeliveryAttemptTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<NotificationDeliveryAttempt>(
      where: where?.call(NotificationDeliveryAttempt.t),
      orderBy: orderBy?.call(NotificationDeliveryAttempt.t),
      orderByList: orderByList?.call(NotificationDeliveryAttempt.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [NotificationDeliveryAttempt] by its [id] or null if no such row exists.
  Future<NotificationDeliveryAttempt?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<NotificationDeliveryAttempt>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [NotificationDeliveryAttempt]s in the list and returns the inserted rows.
  ///
  /// The returned [NotificationDeliveryAttempt]s will have their `id` fields set.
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
  Future<List<NotificationDeliveryAttempt>> insert(
    _is.DatabaseSession session,
    List<NotificationDeliveryAttempt> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<NotificationDeliveryAttempt>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [NotificationDeliveryAttempt] and returns the inserted row.
  ///
  /// The returned [NotificationDeliveryAttempt] will have its `id` field set.
  Future<NotificationDeliveryAttempt> insertRow(
    _is.DatabaseSession session,
    NotificationDeliveryAttempt row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<NotificationDeliveryAttempt>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [NotificationDeliveryAttempt]s in the list and returns the resulting rows.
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
  /// The returned [NotificationDeliveryAttempt]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<NotificationDeliveryAttempt>> upsert(
    _is.DatabaseSession session,
    List<NotificationDeliveryAttempt> rows, {
    required _is.ColumnSelections<NotificationDeliveryAttemptTable>
    conflictColumns,
    _is.ColumnSelections<NotificationDeliveryAttemptTable>? updateColumns,
    _is.WhereExpressionBuilder<NotificationDeliveryAttemptTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<NotificationDeliveryAttempt>(
      rows,
      conflictColumns: conflictColumns(NotificationDeliveryAttempt.t),
      updateColumns: updateColumns?.call(NotificationDeliveryAttempt.t),
      updateWhere: updateWhere?.call(NotificationDeliveryAttempt.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [NotificationDeliveryAttempt] and returns the resulting row.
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
  /// The returned [NotificationDeliveryAttempt] will have its `id` field set.
  Future<NotificationDeliveryAttempt?> upsertRow(
    _is.DatabaseSession session,
    NotificationDeliveryAttempt row, {
    required _is.ColumnSelections<NotificationDeliveryAttemptTable>
    conflictColumns,
    _is.ColumnSelections<NotificationDeliveryAttemptTable>? updateColumns,
    _is.WhereExpressionBuilder<NotificationDeliveryAttemptTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<NotificationDeliveryAttempt>(
      row,
      conflictColumns: conflictColumns(NotificationDeliveryAttempt.t),
      updateColumns: updateColumns?.call(NotificationDeliveryAttempt.t),
      updateWhere: updateWhere?.call(NotificationDeliveryAttempt.t),
      transaction: transaction,
    );
  }

  /// Updates all [NotificationDeliveryAttempt]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<NotificationDeliveryAttempt>> update(
    _is.DatabaseSession session,
    List<NotificationDeliveryAttempt> rows, {
    _is.ColumnSelections<NotificationDeliveryAttemptTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<NotificationDeliveryAttempt>(
      rows,
      columns: columns?.call(NotificationDeliveryAttempt.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [NotificationDeliveryAttempt]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<NotificationDeliveryAttempt> updateRow(
    _is.DatabaseSession session,
    NotificationDeliveryAttempt row, {
    _is.ColumnSelections<NotificationDeliveryAttemptTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<NotificationDeliveryAttempt>(
      row,
      columns: columns?.call(NotificationDeliveryAttempt.t),
      transaction: transaction,
    );
  }

  /// Updates a single [NotificationDeliveryAttempt] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<NotificationDeliveryAttempt?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<NotificationDeliveryAttemptUpdateTable>
    columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<NotificationDeliveryAttempt>(
      id,
      columnValues: columnValues(NotificationDeliveryAttempt.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [NotificationDeliveryAttempt]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<NotificationDeliveryAttempt>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<NotificationDeliveryAttemptUpdateTable>
    columnValues,
    required _is.WhereExpressionBuilder<NotificationDeliveryAttemptTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<NotificationDeliveryAttemptTable>? orderBy,
    _is.OrderByListBuilder<NotificationDeliveryAttemptTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<NotificationDeliveryAttempt>(
      columnValues: columnValues(NotificationDeliveryAttempt.t.updateTable),
      where: where(NotificationDeliveryAttempt.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(NotificationDeliveryAttempt.t),
      orderByList: orderByList?.call(NotificationDeliveryAttempt.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [NotificationDeliveryAttempt]s in the list and returns the deleted rows.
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
  Future<List<NotificationDeliveryAttempt>> delete(
    _is.DatabaseSession session,
    List<NotificationDeliveryAttempt> rows, {
    _is.OrderByBuilder<NotificationDeliveryAttemptTable>? orderBy,
    _is.OrderByListBuilder<NotificationDeliveryAttemptTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<NotificationDeliveryAttempt>(
      rows,
      orderBy: orderBy?.call(NotificationDeliveryAttempt.t),
      orderByList: orderByList?.call(NotificationDeliveryAttempt.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [NotificationDeliveryAttempt].
  Future<NotificationDeliveryAttempt> deleteRow(
    _is.DatabaseSession session,
    NotificationDeliveryAttempt row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<NotificationDeliveryAttempt>(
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
  Future<List<NotificationDeliveryAttempt>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<NotificationDeliveryAttemptTable> where,
    _is.OrderByBuilder<NotificationDeliveryAttemptTable>? orderBy,
    _is.OrderByListBuilder<NotificationDeliveryAttemptTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<NotificationDeliveryAttempt>(
      where: where(NotificationDeliveryAttempt.t),
      orderBy: orderBy?.call(NotificationDeliveryAttempt.t),
      orderByList: orderByList?.call(NotificationDeliveryAttempt.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<NotificationDeliveryAttemptTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<NotificationDeliveryAttempt>(
      where: where?.call(NotificationDeliveryAttempt.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [NotificationDeliveryAttempt] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<NotificationDeliveryAttemptTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<NotificationDeliveryAttempt>(
      where: where(NotificationDeliveryAttempt.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
