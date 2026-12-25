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
import '../profile/skill_verification_status.dart' as _i7p2rhcl;

abstract class SkillHistoryEntry
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  SkillHistoryEntry._({
    this.id,
    required this.authUserId,
    this.skillId,
    required this.skillNameSnapshot,
    this.previousProficiencyDescription,
    required this.newProficiencyDescription,
    this.previousVerificationStatus,
    required this.newVerificationStatus,
    this.changeNote,
    required this.recordedAt,
  });

  factory SkillHistoryEntry({
    int? id,
    required String authUserId,
    int? skillId,
    required String skillNameSnapshot,
    String? previousProficiencyDescription,
    required String newProficiencyDescription,
    _i7p2rhcl.SkillVerificationStatus? previousVerificationStatus,
    required _i7p2rhcl.SkillVerificationStatus newVerificationStatus,
    String? changeNote,
    required DateTime recordedAt,
  }) = _SkillHistoryEntryImpl;

  factory SkillHistoryEntry.fromJson(Map<String, dynamic> jsonSerialization) {
    return SkillHistoryEntry(
      id: jsonSerialization['id'] as int?,
      authUserId: jsonSerialization['authUserId'] as String,
      skillId: jsonSerialization['skillId'] as int?,
      skillNameSnapshot: jsonSerialization['skillNameSnapshot'] as String,
      previousProficiencyDescription:
          jsonSerialization['previousProficiencyDescription'] as String?,
      newProficiencyDescription:
          jsonSerialization['newProficiencyDescription'] as String,
      previousVerificationStatus:
          jsonSerialization['previousVerificationStatus'] == null
          ? null
          : _i7p2rhcl.SkillVerificationStatus.fromJson(
              (jsonSerialization['previousVerificationStatus'] as String),
            ),
      newVerificationStatus: _i7p2rhcl.SkillVerificationStatus.fromJson(
        (jsonSerialization['newVerificationStatus'] as String),
      ),
      changeNote: jsonSerialization['changeNote'] as String?,
      recordedAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['recordedAt'],
      ),
    );
  }

  static final t = SkillHistoryEntryTable();

  static const db = SkillHistoryEntryRepository._();

  @override
  int? id;

  String authUserId;

  int? skillId;

  String skillNameSnapshot;

  String? previousProficiencyDescription;

  String newProficiencyDescription;

  _i7p2rhcl.SkillVerificationStatus? previousVerificationStatus;

  _i7p2rhcl.SkillVerificationStatus newVerificationStatus;

  String? changeNote;

  DateTime recordedAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [SkillHistoryEntry]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  SkillHistoryEntry copyWith({
    int? id,
    String? authUserId,
    int? skillId,
    String? skillNameSnapshot,
    String? previousProficiencyDescription,
    String? newProficiencyDescription,
    _i7p2rhcl.SkillVerificationStatus? previousVerificationStatus,
    _i7p2rhcl.SkillVerificationStatus? newVerificationStatus,
    String? changeNote,
    DateTime? recordedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'SkillHistoryEntry',
      if (id != null) 'id': id,
      'authUserId': authUserId,
      if (skillId != null) 'skillId': skillId,
      'skillNameSnapshot': skillNameSnapshot,
      if (previousProficiencyDescription != null)
        'previousProficiencyDescription': previousProficiencyDescription,
      'newProficiencyDescription': newProficiencyDescription,
      if (previousVerificationStatus != null)
        'previousVerificationStatus': previousVerificationStatus?.toJson(),
      'newVerificationStatus': newVerificationStatus.toJson(),
      if (changeNote != null) 'changeNote': changeNote,
      'recordedAt': recordedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'SkillHistoryEntry',
      if (id != null) 'id': id,
      'authUserId': authUserId,
      if (skillId != null) 'skillId': skillId,
      'skillNameSnapshot': skillNameSnapshot,
      if (previousProficiencyDescription != null)
        'previousProficiencyDescription': previousProficiencyDescription,
      'newProficiencyDescription': newProficiencyDescription,
      if (previousVerificationStatus != null)
        'previousVerificationStatus': previousVerificationStatus?.toJson(),
      'newVerificationStatus': newVerificationStatus.toJson(),
      if (changeNote != null) 'changeNote': changeNote,
      'recordedAt': recordedAt.toJson(),
    };
  }

  static SkillHistoryEntryInclude include() {
    return SkillHistoryEntryInclude._();
  }

  static SkillHistoryEntryIncludeList includeList({
    _is.WhereExpressionBuilder<SkillHistoryEntryTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<SkillHistoryEntryTable>? orderBy,
    _is.OrderByListBuilder<SkillHistoryEntryTable>? orderByList,
    SkillHistoryEntryInclude? include,
  }) {
    return SkillHistoryEntryIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(SkillHistoryEntry.t),
      orderByList: orderByList?.call(SkillHistoryEntry.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _SkillHistoryEntryImpl extends SkillHistoryEntry {
  _SkillHistoryEntryImpl({
    int? id,
    required String authUserId,
    int? skillId,
    required String skillNameSnapshot,
    String? previousProficiencyDescription,
    required String newProficiencyDescription,
    _i7p2rhcl.SkillVerificationStatus? previousVerificationStatus,
    required _i7p2rhcl.SkillVerificationStatus newVerificationStatus,
    String? changeNote,
    required DateTime recordedAt,
  }) : super._(
         id: id,
         authUserId: authUserId,
         skillId: skillId,
         skillNameSnapshot: skillNameSnapshot,
         previousProficiencyDescription: previousProficiencyDescription,
         newProficiencyDescription: newProficiencyDescription,
         previousVerificationStatus: previousVerificationStatus,
         newVerificationStatus: newVerificationStatus,
         changeNote: changeNote,
         recordedAt: recordedAt,
       );

  /// Returns a shallow copy of this [SkillHistoryEntry]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  SkillHistoryEntry copyWith({
    Object? id = _Undefined,
    String? authUserId,
    Object? skillId = _Undefined,
    String? skillNameSnapshot,
    Object? previousProficiencyDescription = _Undefined,
    String? newProficiencyDescription,
    Object? previousVerificationStatus = _Undefined,
    _i7p2rhcl.SkillVerificationStatus? newVerificationStatus,
    Object? changeNote = _Undefined,
    DateTime? recordedAt,
  }) {
    return SkillHistoryEntry(
      id: id is int? ? id : this.id,
      authUserId: authUserId ?? this.authUserId,
      skillId: skillId is int? ? skillId : this.skillId,
      skillNameSnapshot: skillNameSnapshot ?? this.skillNameSnapshot,
      previousProficiencyDescription: previousProficiencyDescription is String?
          ? previousProficiencyDescription
          : this.previousProficiencyDescription,
      newProficiencyDescription:
          newProficiencyDescription ?? this.newProficiencyDescription,
      previousVerificationStatus:
          previousVerificationStatus is _i7p2rhcl.SkillVerificationStatus?
          ? previousVerificationStatus
          : this.previousVerificationStatus,
      newVerificationStatus:
          newVerificationStatus ?? this.newVerificationStatus,
      changeNote: changeNote is String? ? changeNote : this.changeNote,
      recordedAt: recordedAt ?? this.recordedAt,
    );
  }
}

class SkillHistoryEntryUpdateTable
    extends _is.UpdateTable<SkillHistoryEntryTable> {
  SkillHistoryEntryUpdateTable(super.table);

  _is.ColumnValue<String, String> authUserId(String value) => _is.ColumnValue(
    table.authUserId,
    value,
  );

  _is.ColumnValue<int, int> skillId(int? value) => _is.ColumnValue(
    table.skillId,
    value,
  );

  _is.ColumnValue<String, String> skillNameSnapshot(String value) =>
      _is.ColumnValue(
        table.skillNameSnapshot,
        value,
      );

  _is.ColumnValue<String, String> previousProficiencyDescription(
    String? value,
  ) => _is.ColumnValue(
    table.previousProficiencyDescription,
    value,
  );

  _is.ColumnValue<String, String> newProficiencyDescription(String value) =>
      _is.ColumnValue(
        table.newProficiencyDescription,
        value,
      );

  _is.ColumnValue<
    _i7p2rhcl.SkillVerificationStatus,
    _i7p2rhcl.SkillVerificationStatus
  >
  previousVerificationStatus(_i7p2rhcl.SkillVerificationStatus? value) =>
      _is.ColumnValue(
        table.previousVerificationStatus,
        value,
      );

  _is.ColumnValue<
    _i7p2rhcl.SkillVerificationStatus,
    _i7p2rhcl.SkillVerificationStatus
  >
  newVerificationStatus(_i7p2rhcl.SkillVerificationStatus value) =>
      _is.ColumnValue(
        table.newVerificationStatus,
        value,
      );

  _is.ColumnValue<String, String> changeNote(String? value) => _is.ColumnValue(
    table.changeNote,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> recordedAt(DateTime value) =>
      _is.ColumnValue(
        table.recordedAt,
        value,
      );
}

class SkillHistoryEntryTable extends _is.Table<int?> {
  SkillHistoryEntryTable({super.tableRelation})
    : super(tableName: 'skill_history_entry') {
    updateTable = SkillHistoryEntryUpdateTable(this);
    authUserId = _is.ColumnString(
      'authUserId',
      this,
    );
    skillId = _is.ColumnInt(
      'skillId',
      this,
    );
    skillNameSnapshot = _is.ColumnString(
      'skillNameSnapshot',
      this,
    );
    previousProficiencyDescription = _is.ColumnString(
      'previousProficiencyDescription',
      this,
    );
    newProficiencyDescription = _is.ColumnString(
      'newProficiencyDescription',
      this,
    );
    previousVerificationStatus = _is.ColumnEnum(
      'previousVerificationStatus',
      this,
      _is.EnumSerialization.byName,
    );
    newVerificationStatus = _is.ColumnEnum(
      'newVerificationStatus',
      this,
      _is.EnumSerialization.byName,
    );
    changeNote = _is.ColumnString(
      'changeNote',
      this,
    );
    recordedAt = _is.ColumnDateTime(
      'recordedAt',
      this,
    );
  }

  late final SkillHistoryEntryUpdateTable updateTable;

  late final _is.ColumnString authUserId;

  late final _is.ColumnInt skillId;

  late final _is.ColumnString skillNameSnapshot;

  late final _is.ColumnString previousProficiencyDescription;

  late final _is.ColumnString newProficiencyDescription;

  late final _is.ColumnEnum<_i7p2rhcl.SkillVerificationStatus>
  previousVerificationStatus;

  late final _is.ColumnEnum<_i7p2rhcl.SkillVerificationStatus>
  newVerificationStatus;

  late final _is.ColumnString changeNote;

  late final _is.ColumnDateTime recordedAt;

  @override
  List<_is.Column> get columns => [
    id,
    authUserId,
    skillId,
    skillNameSnapshot,
    previousProficiencyDescription,
    newProficiencyDescription,
    previousVerificationStatus,
    newVerificationStatus,
    changeNote,
    recordedAt,
  ];
}

class SkillHistoryEntryInclude extends _is.IncludeObject {
  SkillHistoryEntryInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => SkillHistoryEntry.t;
}

class SkillHistoryEntryIncludeList extends _is.IncludeList {
  SkillHistoryEntryIncludeList._({
    _is.WhereExpressionBuilder<SkillHistoryEntryTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(SkillHistoryEntry.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => SkillHistoryEntry.t;
}

class SkillHistoryEntryRepository {
  const SkillHistoryEntryRepository._();

  /// Returns a list of [SkillHistoryEntry]s matching the given query parameters.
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
  Future<List<SkillHistoryEntry>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<SkillHistoryEntryTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<SkillHistoryEntryTable>? orderBy,
    _is.OrderByListBuilder<SkillHistoryEntryTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<SkillHistoryEntry>(
      where: where?.call(SkillHistoryEntry.t),
      orderBy: orderBy?.call(SkillHistoryEntry.t),
      orderByList: orderByList?.call(SkillHistoryEntry.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [SkillHistoryEntry]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `SkillHistoryEntry.t`.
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
  _ida.Stream<List<SkillHistoryEntry>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<SkillHistoryEntryTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<SkillHistoryEntryTable>? orderBy,
    _is.OrderByListBuilder<SkillHistoryEntryTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<SkillHistoryEntry>(
      where: where?.call(SkillHistoryEntry.t),
      orderBy: orderBy?.call(SkillHistoryEntry.t),
      orderByList: orderByList?.call(SkillHistoryEntry.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [SkillHistoryEntry] matching the given query parameters.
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
  Future<SkillHistoryEntry?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<SkillHistoryEntryTable>? where,
    int? offset,
    _is.OrderByBuilder<SkillHistoryEntryTable>? orderBy,
    _is.OrderByListBuilder<SkillHistoryEntryTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<SkillHistoryEntry>(
      where: where?.call(SkillHistoryEntry.t),
      orderBy: orderBy?.call(SkillHistoryEntry.t),
      orderByList: orderByList?.call(SkillHistoryEntry.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [SkillHistoryEntry] by its [id] or null if no such row exists.
  Future<SkillHistoryEntry?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<SkillHistoryEntry>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [SkillHistoryEntry]s in the list and returns the inserted rows.
  ///
  /// The returned [SkillHistoryEntry]s will have their `id` fields set.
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
  Future<List<SkillHistoryEntry>> insert(
    _is.DatabaseSession session,
    List<SkillHistoryEntry> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<SkillHistoryEntry>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [SkillHistoryEntry] and returns the inserted row.
  ///
  /// The returned [SkillHistoryEntry] will have its `id` field set.
  Future<SkillHistoryEntry> insertRow(
    _is.DatabaseSession session,
    SkillHistoryEntry row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<SkillHistoryEntry>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [SkillHistoryEntry]s in the list and returns the resulting rows.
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
  /// The returned [SkillHistoryEntry]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<SkillHistoryEntry>> upsert(
    _is.DatabaseSession session,
    List<SkillHistoryEntry> rows, {
    required _is.ColumnSelections<SkillHistoryEntryTable> conflictColumns,
    _is.ColumnSelections<SkillHistoryEntryTable>? updateColumns,
    _is.WhereExpressionBuilder<SkillHistoryEntryTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<SkillHistoryEntry>(
      rows,
      conflictColumns: conflictColumns(SkillHistoryEntry.t),
      updateColumns: updateColumns?.call(SkillHistoryEntry.t),
      updateWhere: updateWhere?.call(SkillHistoryEntry.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [SkillHistoryEntry] and returns the resulting row.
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
  /// The returned [SkillHistoryEntry] will have its `id` field set.
  Future<SkillHistoryEntry?> upsertRow(
    _is.DatabaseSession session,
    SkillHistoryEntry row, {
    required _is.ColumnSelections<SkillHistoryEntryTable> conflictColumns,
    _is.ColumnSelections<SkillHistoryEntryTable>? updateColumns,
    _is.WhereExpressionBuilder<SkillHistoryEntryTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<SkillHistoryEntry>(
      row,
      conflictColumns: conflictColumns(SkillHistoryEntry.t),
      updateColumns: updateColumns?.call(SkillHistoryEntry.t),
      updateWhere: updateWhere?.call(SkillHistoryEntry.t),
      transaction: transaction,
    );
  }

  /// Updates all [SkillHistoryEntry]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<SkillHistoryEntry>> update(
    _is.DatabaseSession session,
    List<SkillHistoryEntry> rows, {
    _is.ColumnSelections<SkillHistoryEntryTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<SkillHistoryEntry>(
      rows,
      columns: columns?.call(SkillHistoryEntry.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [SkillHistoryEntry]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<SkillHistoryEntry> updateRow(
    _is.DatabaseSession session,
    SkillHistoryEntry row, {
    _is.ColumnSelections<SkillHistoryEntryTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<SkillHistoryEntry>(
      row,
      columns: columns?.call(SkillHistoryEntry.t),
      transaction: transaction,
    );
  }

  /// Updates a single [SkillHistoryEntry] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<SkillHistoryEntry?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<SkillHistoryEntryUpdateTable>
    columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<SkillHistoryEntry>(
      id,
      columnValues: columnValues(SkillHistoryEntry.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [SkillHistoryEntry]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<SkillHistoryEntry>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<SkillHistoryEntryUpdateTable>
    columnValues,
    required _is.WhereExpressionBuilder<SkillHistoryEntryTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<SkillHistoryEntryTable>? orderBy,
    _is.OrderByListBuilder<SkillHistoryEntryTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<SkillHistoryEntry>(
      columnValues: columnValues(SkillHistoryEntry.t.updateTable),
      where: where(SkillHistoryEntry.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(SkillHistoryEntry.t),
      orderByList: orderByList?.call(SkillHistoryEntry.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [SkillHistoryEntry]s in the list and returns the deleted rows.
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
  Future<List<SkillHistoryEntry>> delete(
    _is.DatabaseSession session,
    List<SkillHistoryEntry> rows, {
    _is.OrderByBuilder<SkillHistoryEntryTable>? orderBy,
    _is.OrderByListBuilder<SkillHistoryEntryTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<SkillHistoryEntry>(
      rows,
      orderBy: orderBy?.call(SkillHistoryEntry.t),
      orderByList: orderByList?.call(SkillHistoryEntry.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [SkillHistoryEntry].
  Future<SkillHistoryEntry> deleteRow(
    _is.DatabaseSession session,
    SkillHistoryEntry row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<SkillHistoryEntry>(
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
  Future<List<SkillHistoryEntry>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<SkillHistoryEntryTable> where,
    _is.OrderByBuilder<SkillHistoryEntryTable>? orderBy,
    _is.OrderByListBuilder<SkillHistoryEntryTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<SkillHistoryEntry>(
      where: where(SkillHistoryEntry.t),
      orderBy: orderBy?.call(SkillHistoryEntry.t),
      orderByList: orderByList?.call(SkillHistoryEntry.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<SkillHistoryEntryTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<SkillHistoryEntry>(
      where: where?.call(SkillHistoryEntry.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [SkillHistoryEntry] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<SkillHistoryEntryTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<SkillHistoryEntry>(
      where: where(SkillHistoryEntry.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
