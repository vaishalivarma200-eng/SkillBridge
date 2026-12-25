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
import '../growth_intelligence/growth_evidence_event_type.dart' as _ioqo5go5;
import '../profile/skill_verification_status.dart' as _i7p2rhcl;

abstract class GrowthEvidenceAudit
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  GrowthEvidenceAudit._({
    this.id,
    required this.authUserId,
    required this.evidenceId,
    required this.eventType,
    this.previousStatus,
    required this.newStatus,
    this.note,
    this.referenceSnapshot,
    required this.recordedAt,
  });

  factory GrowthEvidenceAudit({
    int? id,
    required String authUserId,
    required int evidenceId,
    required _ioqo5go5.GrowthEvidenceEventType eventType,
    _i7p2rhcl.SkillVerificationStatus? previousStatus,
    required _i7p2rhcl.SkillVerificationStatus newStatus,
    String? note,
    String? referenceSnapshot,
    required DateTime recordedAt,
  }) = _GrowthEvidenceAuditImpl;

  factory GrowthEvidenceAudit.fromJson(Map<String, dynamic> jsonSerialization) {
    return GrowthEvidenceAudit(
      id: jsonSerialization['id'] as int?,
      authUserId: jsonSerialization['authUserId'] as String,
      evidenceId: jsonSerialization['evidenceId'] as int,
      eventType: _ioqo5go5.GrowthEvidenceEventType.fromJson(
        (jsonSerialization['eventType'] as String),
      ),
      previousStatus: jsonSerialization['previousStatus'] == null
          ? null
          : _i7p2rhcl.SkillVerificationStatus.fromJson(
              (jsonSerialization['previousStatus'] as String),
            ),
      newStatus: _i7p2rhcl.SkillVerificationStatus.fromJson(
        (jsonSerialization['newStatus'] as String),
      ),
      note: jsonSerialization['note'] as String?,
      referenceSnapshot: jsonSerialization['referenceSnapshot'] as String?,
      recordedAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['recordedAt'],
      ),
    );
  }

  static final t = GrowthEvidenceAuditTable();

  static const db = GrowthEvidenceAuditRepository._();

  @override
  int? id;

  String authUserId;

  int evidenceId;

  _ioqo5go5.GrowthEvidenceEventType eventType;

  _i7p2rhcl.SkillVerificationStatus? previousStatus;

  _i7p2rhcl.SkillVerificationStatus newStatus;

  String? note;

  String? referenceSnapshot;

  DateTime recordedAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [GrowthEvidenceAudit]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  GrowthEvidenceAudit copyWith({
    int? id,
    String? authUserId,
    int? evidenceId,
    _ioqo5go5.GrowthEvidenceEventType? eventType,
    _i7p2rhcl.SkillVerificationStatus? previousStatus,
    _i7p2rhcl.SkillVerificationStatus? newStatus,
    String? note,
    String? referenceSnapshot,
    DateTime? recordedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'GrowthEvidenceAudit',
      if (id != null) 'id': id,
      'authUserId': authUserId,
      'evidenceId': evidenceId,
      'eventType': eventType.toJson(),
      if (previousStatus != null) 'previousStatus': previousStatus?.toJson(),
      'newStatus': newStatus.toJson(),
      if (note != null) 'note': note,
      if (referenceSnapshot != null) 'referenceSnapshot': referenceSnapshot,
      'recordedAt': recordedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'GrowthEvidenceAudit',
      if (id != null) 'id': id,
      'authUserId': authUserId,
      'evidenceId': evidenceId,
      'eventType': eventType.toJson(),
      if (previousStatus != null) 'previousStatus': previousStatus?.toJson(),
      'newStatus': newStatus.toJson(),
      if (note != null) 'note': note,
      if (referenceSnapshot != null) 'referenceSnapshot': referenceSnapshot,
      'recordedAt': recordedAt.toJson(),
    };
  }

  static GrowthEvidenceAuditInclude include() {
    return GrowthEvidenceAuditInclude._();
  }

  static GrowthEvidenceAuditIncludeList includeList({
    _is.WhereExpressionBuilder<GrowthEvidenceAuditTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<GrowthEvidenceAuditTable>? orderBy,
    _is.OrderByListBuilder<GrowthEvidenceAuditTable>? orderByList,
    GrowthEvidenceAuditInclude? include,
  }) {
    return GrowthEvidenceAuditIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(GrowthEvidenceAudit.t),
      orderByList: orderByList?.call(GrowthEvidenceAudit.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _GrowthEvidenceAuditImpl extends GrowthEvidenceAudit {
  _GrowthEvidenceAuditImpl({
    int? id,
    required String authUserId,
    required int evidenceId,
    required _ioqo5go5.GrowthEvidenceEventType eventType,
    _i7p2rhcl.SkillVerificationStatus? previousStatus,
    required _i7p2rhcl.SkillVerificationStatus newStatus,
    String? note,
    String? referenceSnapshot,
    required DateTime recordedAt,
  }) : super._(
         id: id,
         authUserId: authUserId,
         evidenceId: evidenceId,
         eventType: eventType,
         previousStatus: previousStatus,
         newStatus: newStatus,
         note: note,
         referenceSnapshot: referenceSnapshot,
         recordedAt: recordedAt,
       );

  /// Returns a shallow copy of this [GrowthEvidenceAudit]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  GrowthEvidenceAudit copyWith({
    Object? id = _Undefined,
    String? authUserId,
    int? evidenceId,
    _ioqo5go5.GrowthEvidenceEventType? eventType,
    Object? previousStatus = _Undefined,
    _i7p2rhcl.SkillVerificationStatus? newStatus,
    Object? note = _Undefined,
    Object? referenceSnapshot = _Undefined,
    DateTime? recordedAt,
  }) {
    return GrowthEvidenceAudit(
      id: id is int? ? id : this.id,
      authUserId: authUserId ?? this.authUserId,
      evidenceId: evidenceId ?? this.evidenceId,
      eventType: eventType ?? this.eventType,
      previousStatus: previousStatus is _i7p2rhcl.SkillVerificationStatus?
          ? previousStatus
          : this.previousStatus,
      newStatus: newStatus ?? this.newStatus,
      note: note is String? ? note : this.note,
      referenceSnapshot: referenceSnapshot is String?
          ? referenceSnapshot
          : this.referenceSnapshot,
      recordedAt: recordedAt ?? this.recordedAt,
    );
  }
}

class GrowthEvidenceAuditUpdateTable
    extends _is.UpdateTable<GrowthEvidenceAuditTable> {
  GrowthEvidenceAuditUpdateTable(super.table);

  _is.ColumnValue<String, String> authUserId(String value) => _is.ColumnValue(
    table.authUserId,
    value,
  );

  _is.ColumnValue<int, int> evidenceId(int value) => _is.ColumnValue(
    table.evidenceId,
    value,
  );

  _is.ColumnValue<
    _ioqo5go5.GrowthEvidenceEventType,
    _ioqo5go5.GrowthEvidenceEventType
  >
  eventType(_ioqo5go5.GrowthEvidenceEventType value) => _is.ColumnValue(
    table.eventType,
    value,
  );

  _is.ColumnValue<
    _i7p2rhcl.SkillVerificationStatus,
    _i7p2rhcl.SkillVerificationStatus
  >
  previousStatus(_i7p2rhcl.SkillVerificationStatus? value) => _is.ColumnValue(
    table.previousStatus,
    value,
  );

  _is.ColumnValue<
    _i7p2rhcl.SkillVerificationStatus,
    _i7p2rhcl.SkillVerificationStatus
  >
  newStatus(_i7p2rhcl.SkillVerificationStatus value) => _is.ColumnValue(
    table.newStatus,
    value,
  );

  _is.ColumnValue<String, String> note(String? value) => _is.ColumnValue(
    table.note,
    value,
  );

  _is.ColumnValue<String, String> referenceSnapshot(String? value) =>
      _is.ColumnValue(
        table.referenceSnapshot,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> recordedAt(DateTime value) =>
      _is.ColumnValue(
        table.recordedAt,
        value,
      );
}

class GrowthEvidenceAuditTable extends _is.Table<int?> {
  GrowthEvidenceAuditTable({super.tableRelation})
    : super(tableName: 'growth_evidence_audit') {
    updateTable = GrowthEvidenceAuditUpdateTable(this);
    authUserId = _is.ColumnString(
      'authUserId',
      this,
    );
    evidenceId = _is.ColumnInt(
      'evidenceId',
      this,
    );
    eventType = _is.ColumnEnum(
      'eventType',
      this,
      _is.EnumSerialization.byName,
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
    referenceSnapshot = _is.ColumnString(
      'referenceSnapshot',
      this,
    );
    recordedAt = _is.ColumnDateTime(
      'recordedAt',
      this,
    );
  }

  late final GrowthEvidenceAuditUpdateTable updateTable;

  late final _is.ColumnString authUserId;

  late final _is.ColumnInt evidenceId;

  late final _is.ColumnEnum<_ioqo5go5.GrowthEvidenceEventType> eventType;

  late final _is.ColumnEnum<_i7p2rhcl.SkillVerificationStatus> previousStatus;

  late final _is.ColumnEnum<_i7p2rhcl.SkillVerificationStatus> newStatus;

  late final _is.ColumnString note;

  late final _is.ColumnString referenceSnapshot;

  late final _is.ColumnDateTime recordedAt;

  @override
  List<_is.Column> get columns => [
    id,
    authUserId,
    evidenceId,
    eventType,
    previousStatus,
    newStatus,
    note,
    referenceSnapshot,
    recordedAt,
  ];
}

class GrowthEvidenceAuditInclude extends _is.IncludeObject {
  GrowthEvidenceAuditInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => GrowthEvidenceAudit.t;
}

class GrowthEvidenceAuditIncludeList extends _is.IncludeList {
  GrowthEvidenceAuditIncludeList._({
    _is.WhereExpressionBuilder<GrowthEvidenceAuditTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(GrowthEvidenceAudit.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => GrowthEvidenceAudit.t;
}

class GrowthEvidenceAuditRepository {
  const GrowthEvidenceAuditRepository._();

  /// Returns a list of [GrowthEvidenceAudit]s matching the given query parameters.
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
  Future<List<GrowthEvidenceAudit>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<GrowthEvidenceAuditTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<GrowthEvidenceAuditTable>? orderBy,
    _is.OrderByListBuilder<GrowthEvidenceAuditTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<GrowthEvidenceAudit>(
      where: where?.call(GrowthEvidenceAudit.t),
      orderBy: orderBy?.call(GrowthEvidenceAudit.t),
      orderByList: orderByList?.call(GrowthEvidenceAudit.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [GrowthEvidenceAudit]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `GrowthEvidenceAudit.t`.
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
  _ida.Stream<List<GrowthEvidenceAudit>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<GrowthEvidenceAuditTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<GrowthEvidenceAuditTable>? orderBy,
    _is.OrderByListBuilder<GrowthEvidenceAuditTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<GrowthEvidenceAudit>(
      where: where?.call(GrowthEvidenceAudit.t),
      orderBy: orderBy?.call(GrowthEvidenceAudit.t),
      orderByList: orderByList?.call(GrowthEvidenceAudit.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [GrowthEvidenceAudit] matching the given query parameters.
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
  Future<GrowthEvidenceAudit?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<GrowthEvidenceAuditTable>? where,
    int? offset,
    _is.OrderByBuilder<GrowthEvidenceAuditTable>? orderBy,
    _is.OrderByListBuilder<GrowthEvidenceAuditTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<GrowthEvidenceAudit>(
      where: where?.call(GrowthEvidenceAudit.t),
      orderBy: orderBy?.call(GrowthEvidenceAudit.t),
      orderByList: orderByList?.call(GrowthEvidenceAudit.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [GrowthEvidenceAudit] by its [id] or null if no such row exists.
  Future<GrowthEvidenceAudit?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<GrowthEvidenceAudit>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [GrowthEvidenceAudit]s in the list and returns the inserted rows.
  ///
  /// The returned [GrowthEvidenceAudit]s will have their `id` fields set.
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
  Future<List<GrowthEvidenceAudit>> insert(
    _is.DatabaseSession session,
    List<GrowthEvidenceAudit> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<GrowthEvidenceAudit>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [GrowthEvidenceAudit] and returns the inserted row.
  ///
  /// The returned [GrowthEvidenceAudit] will have its `id` field set.
  Future<GrowthEvidenceAudit> insertRow(
    _is.DatabaseSession session,
    GrowthEvidenceAudit row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<GrowthEvidenceAudit>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [GrowthEvidenceAudit]s in the list and returns the resulting rows.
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
  /// The returned [GrowthEvidenceAudit]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<GrowthEvidenceAudit>> upsert(
    _is.DatabaseSession session,
    List<GrowthEvidenceAudit> rows, {
    required _is.ColumnSelections<GrowthEvidenceAuditTable> conflictColumns,
    _is.ColumnSelections<GrowthEvidenceAuditTable>? updateColumns,
    _is.WhereExpressionBuilder<GrowthEvidenceAuditTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<GrowthEvidenceAudit>(
      rows,
      conflictColumns: conflictColumns(GrowthEvidenceAudit.t),
      updateColumns: updateColumns?.call(GrowthEvidenceAudit.t),
      updateWhere: updateWhere?.call(GrowthEvidenceAudit.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [GrowthEvidenceAudit] and returns the resulting row.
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
  /// The returned [GrowthEvidenceAudit] will have its `id` field set.
  Future<GrowthEvidenceAudit?> upsertRow(
    _is.DatabaseSession session,
    GrowthEvidenceAudit row, {
    required _is.ColumnSelections<GrowthEvidenceAuditTable> conflictColumns,
    _is.ColumnSelections<GrowthEvidenceAuditTable>? updateColumns,
    _is.WhereExpressionBuilder<GrowthEvidenceAuditTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<GrowthEvidenceAudit>(
      row,
      conflictColumns: conflictColumns(GrowthEvidenceAudit.t),
      updateColumns: updateColumns?.call(GrowthEvidenceAudit.t),
      updateWhere: updateWhere?.call(GrowthEvidenceAudit.t),
      transaction: transaction,
    );
  }

  /// Updates all [GrowthEvidenceAudit]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<GrowthEvidenceAudit>> update(
    _is.DatabaseSession session,
    List<GrowthEvidenceAudit> rows, {
    _is.ColumnSelections<GrowthEvidenceAuditTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<GrowthEvidenceAudit>(
      rows,
      columns: columns?.call(GrowthEvidenceAudit.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [GrowthEvidenceAudit]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<GrowthEvidenceAudit> updateRow(
    _is.DatabaseSession session,
    GrowthEvidenceAudit row, {
    _is.ColumnSelections<GrowthEvidenceAuditTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<GrowthEvidenceAudit>(
      row,
      columns: columns?.call(GrowthEvidenceAudit.t),
      transaction: transaction,
    );
  }

  /// Updates a single [GrowthEvidenceAudit] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<GrowthEvidenceAudit?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<GrowthEvidenceAuditUpdateTable>
    columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<GrowthEvidenceAudit>(
      id,
      columnValues: columnValues(GrowthEvidenceAudit.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [GrowthEvidenceAudit]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<GrowthEvidenceAudit>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<GrowthEvidenceAuditUpdateTable>
    columnValues,
    required _is.WhereExpressionBuilder<GrowthEvidenceAuditTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<GrowthEvidenceAuditTable>? orderBy,
    _is.OrderByListBuilder<GrowthEvidenceAuditTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<GrowthEvidenceAudit>(
      columnValues: columnValues(GrowthEvidenceAudit.t.updateTable),
      where: where(GrowthEvidenceAudit.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(GrowthEvidenceAudit.t),
      orderByList: orderByList?.call(GrowthEvidenceAudit.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [GrowthEvidenceAudit]s in the list and returns the deleted rows.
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
  Future<List<GrowthEvidenceAudit>> delete(
    _is.DatabaseSession session,
    List<GrowthEvidenceAudit> rows, {
    _is.OrderByBuilder<GrowthEvidenceAuditTable>? orderBy,
    _is.OrderByListBuilder<GrowthEvidenceAuditTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<GrowthEvidenceAudit>(
      rows,
      orderBy: orderBy?.call(GrowthEvidenceAudit.t),
      orderByList: orderByList?.call(GrowthEvidenceAudit.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [GrowthEvidenceAudit].
  Future<GrowthEvidenceAudit> deleteRow(
    _is.DatabaseSession session,
    GrowthEvidenceAudit row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<GrowthEvidenceAudit>(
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
  Future<List<GrowthEvidenceAudit>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<GrowthEvidenceAuditTable> where,
    _is.OrderByBuilder<GrowthEvidenceAuditTable>? orderBy,
    _is.OrderByListBuilder<GrowthEvidenceAuditTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<GrowthEvidenceAudit>(
      where: where(GrowthEvidenceAudit.t),
      orderBy: orderBy?.call(GrowthEvidenceAudit.t),
      orderByList: orderByList?.call(GrowthEvidenceAudit.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<GrowthEvidenceAuditTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<GrowthEvidenceAudit>(
      where: where?.call(GrowthEvidenceAudit.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [GrowthEvidenceAudit] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<GrowthEvidenceAuditTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<GrowthEvidenceAudit>(
      where: where(GrowthEvidenceAudit.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
