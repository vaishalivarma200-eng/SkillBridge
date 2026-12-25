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
import '../notifications/digest_cadence.dart' as _iwipnu9x;

abstract class NotificationScheduleSettings
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  NotificationScheduleSettings._({
    this.id,
    required this.authUserId,
    int? timezoneOffsetMinutes,
    this.timezoneName,
    bool? quietHoursEnabled,
    int? quietHoursStartHour,
    int? quietHoursEndHour,
    _iwipnu9x.DigestCadence? digestCadence,
    int? dailyDigestHourLocal,
    int? weeklyDigestWeekday,
    required this.updatedAt,
  }) : timezoneOffsetMinutes = timezoneOffsetMinutes ?? 0,
       quietHoursEnabled = quietHoursEnabled ?? false,
       quietHoursStartHour = quietHoursStartHour ?? 22,
       quietHoursEndHour = quietHoursEndHour ?? 7,
       digestCadence = digestCadence ?? _iwipnu9x.DigestCadence.daily,
       dailyDigestHourLocal = dailyDigestHourLocal ?? 8,
       weeklyDigestWeekday = weeklyDigestWeekday ?? 1;

  factory NotificationScheduleSettings({
    int? id,
    required String authUserId,
    int? timezoneOffsetMinutes,
    String? timezoneName,
    bool? quietHoursEnabled,
    int? quietHoursStartHour,
    int? quietHoursEndHour,
    _iwipnu9x.DigestCadence? digestCadence,
    int? dailyDigestHourLocal,
    int? weeklyDigestWeekday,
    required DateTime updatedAt,
  }) = _NotificationScheduleSettingsImpl;

  factory NotificationScheduleSettings.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return NotificationScheduleSettings(
      id: jsonSerialization['id'] as int?,
      authUserId: jsonSerialization['authUserId'] as String,
      timezoneOffsetMinutes: jsonSerialization['timezoneOffsetMinutes'] as int?,
      timezoneName: jsonSerialization['timezoneName'] as String?,
      quietHoursEnabled: jsonSerialization['quietHoursEnabled'] == null
          ? null
          : _is.BoolJsonExtension.fromJson(
              jsonSerialization['quietHoursEnabled'],
            ),
      quietHoursStartHour: jsonSerialization['quietHoursStartHour'] as int?,
      quietHoursEndHour: jsonSerialization['quietHoursEndHour'] as int?,
      digestCadence: jsonSerialization['digestCadence'] == null
          ? null
          : _iwipnu9x.DigestCadence.fromJson(
              (jsonSerialization['digestCadence'] as String),
            ),
      dailyDigestHourLocal: jsonSerialization['dailyDigestHourLocal'] as int?,
      weeklyDigestWeekday: jsonSerialization['weeklyDigestWeekday'] as int?,
      updatedAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['updatedAt'],
      ),
    );
  }

  static final t = NotificationScheduleSettingsTable();

  static const db = NotificationScheduleSettingsRepository._();

  @override
  int? id;

  String authUserId;

  int timezoneOffsetMinutes;

  String? timezoneName;

  bool quietHoursEnabled;

  int quietHoursStartHour;

  int quietHoursEndHour;

  _iwipnu9x.DigestCadence digestCadence;

  int dailyDigestHourLocal;

  int weeklyDigestWeekday;

  DateTime updatedAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [NotificationScheduleSettings]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  NotificationScheduleSettings copyWith({
    int? id,
    String? authUserId,
    int? timezoneOffsetMinutes,
    String? timezoneName,
    bool? quietHoursEnabled,
    int? quietHoursStartHour,
    int? quietHoursEndHour,
    _iwipnu9x.DigestCadence? digestCadence,
    int? dailyDigestHourLocal,
    int? weeklyDigestWeekday,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'NotificationScheduleSettings',
      if (id != null) 'id': id,
      'authUserId': authUserId,
      'timezoneOffsetMinutes': timezoneOffsetMinutes,
      if (timezoneName != null) 'timezoneName': timezoneName,
      'quietHoursEnabled': quietHoursEnabled,
      'quietHoursStartHour': quietHoursStartHour,
      'quietHoursEndHour': quietHoursEndHour,
      'digestCadence': digestCadence.toJson(),
      'dailyDigestHourLocal': dailyDigestHourLocal,
      'weeklyDigestWeekday': weeklyDigestWeekday,
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'NotificationScheduleSettings',
      if (id != null) 'id': id,
      'authUserId': authUserId,
      'timezoneOffsetMinutes': timezoneOffsetMinutes,
      if (timezoneName != null) 'timezoneName': timezoneName,
      'quietHoursEnabled': quietHoursEnabled,
      'quietHoursStartHour': quietHoursStartHour,
      'quietHoursEndHour': quietHoursEndHour,
      'digestCadence': digestCadence.toJson(),
      'dailyDigestHourLocal': dailyDigestHourLocal,
      'weeklyDigestWeekday': weeklyDigestWeekday,
      'updatedAt': updatedAt.toJson(),
    };
  }

  static NotificationScheduleSettingsInclude include() {
    return NotificationScheduleSettingsInclude._();
  }

  static NotificationScheduleSettingsIncludeList includeList({
    _is.WhereExpressionBuilder<NotificationScheduleSettingsTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<NotificationScheduleSettingsTable>? orderBy,
    _is.OrderByListBuilder<NotificationScheduleSettingsTable>? orderByList,
    NotificationScheduleSettingsInclude? include,
  }) {
    return NotificationScheduleSettingsIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(NotificationScheduleSettings.t),
      orderByList: orderByList?.call(NotificationScheduleSettings.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _NotificationScheduleSettingsImpl extends NotificationScheduleSettings {
  _NotificationScheduleSettingsImpl({
    int? id,
    required String authUserId,
    int? timezoneOffsetMinutes,
    String? timezoneName,
    bool? quietHoursEnabled,
    int? quietHoursStartHour,
    int? quietHoursEndHour,
    _iwipnu9x.DigestCadence? digestCadence,
    int? dailyDigestHourLocal,
    int? weeklyDigestWeekday,
    required DateTime updatedAt,
  }) : super._(
         id: id,
         authUserId: authUserId,
         timezoneOffsetMinutes: timezoneOffsetMinutes,
         timezoneName: timezoneName,
         quietHoursEnabled: quietHoursEnabled,
         quietHoursStartHour: quietHoursStartHour,
         quietHoursEndHour: quietHoursEndHour,
         digestCadence: digestCadence,
         dailyDigestHourLocal: dailyDigestHourLocal,
         weeklyDigestWeekday: weeklyDigestWeekday,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [NotificationScheduleSettings]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  NotificationScheduleSettings copyWith({
    Object? id = _Undefined,
    String? authUserId,
    int? timezoneOffsetMinutes,
    Object? timezoneName = _Undefined,
    bool? quietHoursEnabled,
    int? quietHoursStartHour,
    int? quietHoursEndHour,
    _iwipnu9x.DigestCadence? digestCadence,
    int? dailyDigestHourLocal,
    int? weeklyDigestWeekday,
    DateTime? updatedAt,
  }) {
    return NotificationScheduleSettings(
      id: id is int? ? id : this.id,
      authUserId: authUserId ?? this.authUserId,
      timezoneOffsetMinutes:
          timezoneOffsetMinutes ?? this.timezoneOffsetMinutes,
      timezoneName: timezoneName is String? ? timezoneName : this.timezoneName,
      quietHoursEnabled: quietHoursEnabled ?? this.quietHoursEnabled,
      quietHoursStartHour: quietHoursStartHour ?? this.quietHoursStartHour,
      quietHoursEndHour: quietHoursEndHour ?? this.quietHoursEndHour,
      digestCadence: digestCadence ?? this.digestCadence,
      dailyDigestHourLocal: dailyDigestHourLocal ?? this.dailyDigestHourLocal,
      weeklyDigestWeekday: weeklyDigestWeekday ?? this.weeklyDigestWeekday,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}

class NotificationScheduleSettingsUpdateTable
    extends _is.UpdateTable<NotificationScheduleSettingsTable> {
  NotificationScheduleSettingsUpdateTable(super.table);

  _is.ColumnValue<String, String> authUserId(String value) => _is.ColumnValue(
    table.authUserId,
    value,
  );

  _is.ColumnValue<int, int> timezoneOffsetMinutes(int value) => _is.ColumnValue(
    table.timezoneOffsetMinutes,
    value,
  );

  _is.ColumnValue<String, String> timezoneName(String? value) =>
      _is.ColumnValue(
        table.timezoneName,
        value,
      );

  _is.ColumnValue<bool, bool> quietHoursEnabled(bool value) => _is.ColumnValue(
    table.quietHoursEnabled,
    value,
  );

  _is.ColumnValue<int, int> quietHoursStartHour(int value) => _is.ColumnValue(
    table.quietHoursStartHour,
    value,
  );

  _is.ColumnValue<int, int> quietHoursEndHour(int value) => _is.ColumnValue(
    table.quietHoursEndHour,
    value,
  );

  _is.ColumnValue<_iwipnu9x.DigestCadence, _iwipnu9x.DigestCadence>
  digestCadence(_iwipnu9x.DigestCadence value) => _is.ColumnValue(
    table.digestCadence,
    value,
  );

  _is.ColumnValue<int, int> dailyDigestHourLocal(int value) => _is.ColumnValue(
    table.dailyDigestHourLocal,
    value,
  );

  _is.ColumnValue<int, int> weeklyDigestWeekday(int value) => _is.ColumnValue(
    table.weeklyDigestWeekday,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> updatedAt(DateTime value) =>
      _is.ColumnValue(
        table.updatedAt,
        value,
      );
}

class NotificationScheduleSettingsTable extends _is.Table<int?> {
  NotificationScheduleSettingsTable({super.tableRelation})
    : super(tableName: 'notification_schedule_settings') {
    updateTable = NotificationScheduleSettingsUpdateTable(this);
    authUserId = _is.ColumnString(
      'authUserId',
      this,
    );
    timezoneOffsetMinutes = _is.ColumnInt(
      'timezoneOffsetMinutes',
      this,
      hasDefault: true,
    );
    timezoneName = _is.ColumnString(
      'timezoneName',
      this,
    );
    quietHoursEnabled = _is.ColumnBool(
      'quietHoursEnabled',
      this,
      hasDefault: true,
    );
    quietHoursStartHour = _is.ColumnInt(
      'quietHoursStartHour',
      this,
      hasDefault: true,
    );
    quietHoursEndHour = _is.ColumnInt(
      'quietHoursEndHour',
      this,
      hasDefault: true,
    );
    digestCadence = _is.ColumnEnum(
      'digestCadence',
      this,
      _is.EnumSerialization.byName,
      hasDefault: true,
    );
    dailyDigestHourLocal = _is.ColumnInt(
      'dailyDigestHourLocal',
      this,
      hasDefault: true,
    );
    weeklyDigestWeekday = _is.ColumnInt(
      'weeklyDigestWeekday',
      this,
      hasDefault: true,
    );
    updatedAt = _is.ColumnDateTime(
      'updatedAt',
      this,
    );
  }

  late final NotificationScheduleSettingsUpdateTable updateTable;

  late final _is.ColumnString authUserId;

  late final _is.ColumnInt timezoneOffsetMinutes;

  late final _is.ColumnString timezoneName;

  late final _is.ColumnBool quietHoursEnabled;

  late final _is.ColumnInt quietHoursStartHour;

  late final _is.ColumnInt quietHoursEndHour;

  late final _is.ColumnEnum<_iwipnu9x.DigestCadence> digestCadence;

  late final _is.ColumnInt dailyDigestHourLocal;

  late final _is.ColumnInt weeklyDigestWeekday;

  late final _is.ColumnDateTime updatedAt;

  @override
  List<_is.Column> get columns => [
    id,
    authUserId,
    timezoneOffsetMinutes,
    timezoneName,
    quietHoursEnabled,
    quietHoursStartHour,
    quietHoursEndHour,
    digestCadence,
    dailyDigestHourLocal,
    weeklyDigestWeekday,
    updatedAt,
  ];
}

class NotificationScheduleSettingsInclude extends _is.IncludeObject {
  NotificationScheduleSettingsInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => NotificationScheduleSettings.t;
}

class NotificationScheduleSettingsIncludeList extends _is.IncludeList {
  NotificationScheduleSettingsIncludeList._({
    _is.WhereExpressionBuilder<NotificationScheduleSettingsTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(NotificationScheduleSettings.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => NotificationScheduleSettings.t;
}

class NotificationScheduleSettingsRepository {
  const NotificationScheduleSettingsRepository._();

  /// Returns a list of [NotificationScheduleSettings]s matching the given query parameters.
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
  Future<List<NotificationScheduleSettings>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<NotificationScheduleSettingsTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<NotificationScheduleSettingsTable>? orderBy,
    _is.OrderByListBuilder<NotificationScheduleSettingsTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<NotificationScheduleSettings>(
      where: where?.call(NotificationScheduleSettings.t),
      orderBy: orderBy?.call(NotificationScheduleSettings.t),
      orderByList: orderByList?.call(NotificationScheduleSettings.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [NotificationScheduleSettings]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `NotificationScheduleSettings.t`.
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
  _ida.Stream<List<NotificationScheduleSettings>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<NotificationScheduleSettingsTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<NotificationScheduleSettingsTable>? orderBy,
    _is.OrderByListBuilder<NotificationScheduleSettingsTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<NotificationScheduleSettings>(
      where: where?.call(NotificationScheduleSettings.t),
      orderBy: orderBy?.call(NotificationScheduleSettings.t),
      orderByList: orderByList?.call(NotificationScheduleSettings.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [NotificationScheduleSettings] matching the given query parameters.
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
  Future<NotificationScheduleSettings?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<NotificationScheduleSettingsTable>? where,
    int? offset,
    _is.OrderByBuilder<NotificationScheduleSettingsTable>? orderBy,
    _is.OrderByListBuilder<NotificationScheduleSettingsTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<NotificationScheduleSettings>(
      where: where?.call(NotificationScheduleSettings.t),
      orderBy: orderBy?.call(NotificationScheduleSettings.t),
      orderByList: orderByList?.call(NotificationScheduleSettings.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [NotificationScheduleSettings] by its [id] or null if no such row exists.
  Future<NotificationScheduleSettings?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<NotificationScheduleSettings>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [NotificationScheduleSettings]s in the list and returns the inserted rows.
  ///
  /// The returned [NotificationScheduleSettings]s will have their `id` fields set.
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
  Future<List<NotificationScheduleSettings>> insert(
    _is.DatabaseSession session,
    List<NotificationScheduleSettings> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<NotificationScheduleSettings>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [NotificationScheduleSettings] and returns the inserted row.
  ///
  /// The returned [NotificationScheduleSettings] will have its `id` field set.
  Future<NotificationScheduleSettings> insertRow(
    _is.DatabaseSession session,
    NotificationScheduleSettings row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<NotificationScheduleSettings>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [NotificationScheduleSettings]s in the list and returns the resulting rows.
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
  /// The returned [NotificationScheduleSettings]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<NotificationScheduleSettings>> upsert(
    _is.DatabaseSession session,
    List<NotificationScheduleSettings> rows, {
    required _is.ColumnSelections<NotificationScheduleSettingsTable>
    conflictColumns,
    _is.ColumnSelections<NotificationScheduleSettingsTable>? updateColumns,
    _is.WhereExpressionBuilder<NotificationScheduleSettingsTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<NotificationScheduleSettings>(
      rows,
      conflictColumns: conflictColumns(NotificationScheduleSettings.t),
      updateColumns: updateColumns?.call(NotificationScheduleSettings.t),
      updateWhere: updateWhere?.call(NotificationScheduleSettings.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [NotificationScheduleSettings] and returns the resulting row.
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
  /// The returned [NotificationScheduleSettings] will have its `id` field set.
  Future<NotificationScheduleSettings?> upsertRow(
    _is.DatabaseSession session,
    NotificationScheduleSettings row, {
    required _is.ColumnSelections<NotificationScheduleSettingsTable>
    conflictColumns,
    _is.ColumnSelections<NotificationScheduleSettingsTable>? updateColumns,
    _is.WhereExpressionBuilder<NotificationScheduleSettingsTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<NotificationScheduleSettings>(
      row,
      conflictColumns: conflictColumns(NotificationScheduleSettings.t),
      updateColumns: updateColumns?.call(NotificationScheduleSettings.t),
      updateWhere: updateWhere?.call(NotificationScheduleSettings.t),
      transaction: transaction,
    );
  }

  /// Updates all [NotificationScheduleSettings]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<NotificationScheduleSettings>> update(
    _is.DatabaseSession session,
    List<NotificationScheduleSettings> rows, {
    _is.ColumnSelections<NotificationScheduleSettingsTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<NotificationScheduleSettings>(
      rows,
      columns: columns?.call(NotificationScheduleSettings.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [NotificationScheduleSettings]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<NotificationScheduleSettings> updateRow(
    _is.DatabaseSession session,
    NotificationScheduleSettings row, {
    _is.ColumnSelections<NotificationScheduleSettingsTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<NotificationScheduleSettings>(
      row,
      columns: columns?.call(NotificationScheduleSettings.t),
      transaction: transaction,
    );
  }

  /// Updates a single [NotificationScheduleSettings] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<NotificationScheduleSettings?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<NotificationScheduleSettingsUpdateTable>
    columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<NotificationScheduleSettings>(
      id,
      columnValues: columnValues(NotificationScheduleSettings.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [NotificationScheduleSettings]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<NotificationScheduleSettings>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<NotificationScheduleSettingsUpdateTable>
    columnValues,
    required _is.WhereExpressionBuilder<NotificationScheduleSettingsTable>
    where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<NotificationScheduleSettingsTable>? orderBy,
    _is.OrderByListBuilder<NotificationScheduleSettingsTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<NotificationScheduleSettings>(
      columnValues: columnValues(NotificationScheduleSettings.t.updateTable),
      where: where(NotificationScheduleSettings.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(NotificationScheduleSettings.t),
      orderByList: orderByList?.call(NotificationScheduleSettings.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [NotificationScheduleSettings]s in the list and returns the deleted rows.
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
  Future<List<NotificationScheduleSettings>> delete(
    _is.DatabaseSession session,
    List<NotificationScheduleSettings> rows, {
    _is.OrderByBuilder<NotificationScheduleSettingsTable>? orderBy,
    _is.OrderByListBuilder<NotificationScheduleSettingsTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<NotificationScheduleSettings>(
      rows,
      orderBy: orderBy?.call(NotificationScheduleSettings.t),
      orderByList: orderByList?.call(NotificationScheduleSettings.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [NotificationScheduleSettings].
  Future<NotificationScheduleSettings> deleteRow(
    _is.DatabaseSession session,
    NotificationScheduleSettings row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<NotificationScheduleSettings>(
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
  Future<List<NotificationScheduleSettings>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<NotificationScheduleSettingsTable>
    where,
    _is.OrderByBuilder<NotificationScheduleSettingsTable>? orderBy,
    _is.OrderByListBuilder<NotificationScheduleSettingsTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<NotificationScheduleSettings>(
      where: where(NotificationScheduleSettings.t),
      orderBy: orderBy?.call(NotificationScheduleSettings.t),
      orderByList: orderByList?.call(NotificationScheduleSettings.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<NotificationScheduleSettingsTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<NotificationScheduleSettings>(
      where: where?.call(NotificationScheduleSettings.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [NotificationScheduleSettings] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<NotificationScheduleSettingsTable>
    where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<NotificationScheduleSettings>(
      where: where(NotificationScheduleSettings.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
