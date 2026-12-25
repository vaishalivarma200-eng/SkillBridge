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
import 'package:hello_serverpod_server/src/generated/protocol.dart'
    as _ihk6okpt;
import 'package:serverpod/serverpod.dart' as _is;
import '../profile/experience_level.dart' as _io385a0u;

abstract class LearnerProfile
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  LearnerProfile._({
    this.id,
    required this.authUserId,
    required this.displayName,
    required this.areasOfInterest,
    required this.learningPreferences,
    _io385a0u.ExperienceLevel? experienceLevel,
    required this.preferredTechDomains,
    required this.createdAt,
    required this.updatedAt,
  }) : experienceLevel = experienceLevel ?? _io385a0u.ExperienceLevel.beginner;

  factory LearnerProfile({
    int? id,
    required String authUserId,
    required String displayName,
    required List<String> areasOfInterest,
    required List<String> learningPreferences,
    _io385a0u.ExperienceLevel? experienceLevel,
    required List<String> preferredTechDomains,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _LearnerProfileImpl;

  factory LearnerProfile.fromJson(Map<String, dynamic> jsonSerialization) {
    return LearnerProfile(
      id: jsonSerialization['id'] as int?,
      authUserId: jsonSerialization['authUserId'] as String,
      displayName: jsonSerialization['displayName'] as String,
      areasOfInterest: _ihk6okpt.Protocol().deserialize<List<String>>(
        jsonSerialization['areasOfInterest'],
      ),
      learningPreferences: _ihk6okpt.Protocol().deserialize<List<String>>(
        jsonSerialization['learningPreferences'],
      ),
      experienceLevel: jsonSerialization['experienceLevel'] == null
          ? null
          : _io385a0u.ExperienceLevel.fromJson(
              (jsonSerialization['experienceLevel'] as String),
            ),
      preferredTechDomains: _ihk6okpt.Protocol().deserialize<List<String>>(
        jsonSerialization['preferredTechDomains'],
      ),
      createdAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
      updatedAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['updatedAt'],
      ),
    );
  }

  static final t = LearnerProfileTable();

  static const db = LearnerProfileRepository._();

  @override
  int? id;

  String authUserId;

  String displayName;

  List<String> areasOfInterest;

  List<String> learningPreferences;

  _io385a0u.ExperienceLevel experienceLevel;

  List<String> preferredTechDomains;

  DateTime createdAt;

  DateTime updatedAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [LearnerProfile]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  LearnerProfile copyWith({
    int? id,
    String? authUserId,
    String? displayName,
    List<String>? areasOfInterest,
    List<String>? learningPreferences,
    _io385a0u.ExperienceLevel? experienceLevel,
    List<String>? preferredTechDomains,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'LearnerProfile',
      if (id != null) 'id': id,
      'authUserId': authUserId,
      'displayName': displayName,
      'areasOfInterest': areasOfInterest.toJson(),
      'learningPreferences': learningPreferences.toJson(),
      'experienceLevel': experienceLevel.toJson(),
      'preferredTechDomains': preferredTechDomains.toJson(),
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'LearnerProfile',
      if (id != null) 'id': id,
      'authUserId': authUserId,
      'displayName': displayName,
      'areasOfInterest': areasOfInterest.toJson(),
      'learningPreferences': learningPreferences.toJson(),
      'experienceLevel': experienceLevel.toJson(),
      'preferredTechDomains': preferredTechDomains.toJson(),
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  static LearnerProfileInclude include() {
    return LearnerProfileInclude._();
  }

  static LearnerProfileIncludeList includeList({
    _is.WhereExpressionBuilder<LearnerProfileTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<LearnerProfileTable>? orderBy,
    _is.OrderByListBuilder<LearnerProfileTable>? orderByList,
    LearnerProfileInclude? include,
  }) {
    return LearnerProfileIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(LearnerProfile.t),
      orderByList: orderByList?.call(LearnerProfile.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _LearnerProfileImpl extends LearnerProfile {
  _LearnerProfileImpl({
    int? id,
    required String authUserId,
    required String displayName,
    required List<String> areasOfInterest,
    required List<String> learningPreferences,
    _io385a0u.ExperienceLevel? experienceLevel,
    required List<String> preferredTechDomains,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) : super._(
         id: id,
         authUserId: authUserId,
         displayName: displayName,
         areasOfInterest: areasOfInterest,
         learningPreferences: learningPreferences,
         experienceLevel: experienceLevel,
         preferredTechDomains: preferredTechDomains,
         createdAt: createdAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [LearnerProfile]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  LearnerProfile copyWith({
    Object? id = _Undefined,
    String? authUserId,
    String? displayName,
    List<String>? areasOfInterest,
    List<String>? learningPreferences,
    _io385a0u.ExperienceLevel? experienceLevel,
    List<String>? preferredTechDomains,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return LearnerProfile(
      id: id is int? ? id : this.id,
      authUserId: authUserId ?? this.authUserId,
      displayName: displayName ?? this.displayName,
      areasOfInterest:
          areasOfInterest ?? this.areasOfInterest.map((e0) => e0).toList(),
      learningPreferences:
          learningPreferences ??
          this.learningPreferences.map((e0) => e0).toList(),
      experienceLevel: experienceLevel ?? this.experienceLevel,
      preferredTechDomains:
          preferredTechDomains ??
          this.preferredTechDomains.map((e0) => e0).toList(),
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}

class LearnerProfileUpdateTable extends _is.UpdateTable<LearnerProfileTable> {
  LearnerProfileUpdateTable(super.table);

  _is.ColumnValue<String, String> authUserId(String value) => _is.ColumnValue(
    table.authUserId,
    value,
  );

  _is.ColumnValue<String, String> displayName(String value) => _is.ColumnValue(
    table.displayName,
    value,
  );

  _is.ColumnValue<List<String>, List<String>> areasOfInterest(
    List<String> value,
  ) => _is.ColumnValue(
    table.areasOfInterest,
    value,
  );

  _is.ColumnValue<List<String>, List<String>> learningPreferences(
    List<String> value,
  ) => _is.ColumnValue(
    table.learningPreferences,
    value,
  );

  _is.ColumnValue<_io385a0u.ExperienceLevel, _io385a0u.ExperienceLevel>
  experienceLevel(_io385a0u.ExperienceLevel value) => _is.ColumnValue(
    table.experienceLevel,
    value,
  );

  _is.ColumnValue<List<String>, List<String>> preferredTechDomains(
    List<String> value,
  ) => _is.ColumnValue(
    table.preferredTechDomains,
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

class LearnerProfileTable extends _is.Table<int?> {
  LearnerProfileTable({super.tableRelation})
    : super(tableName: 'learner_profile') {
    updateTable = LearnerProfileUpdateTable(this);
    authUserId = _is.ColumnString(
      'authUserId',
      this,
    );
    displayName = _is.ColumnString(
      'displayName',
      this,
    );
    areasOfInterest = _is.ColumnSerializable<List<String>>(
      'areasOfInterest',
      this,
    );
    learningPreferences = _is.ColumnSerializable<List<String>>(
      'learningPreferences',
      this,
    );
    experienceLevel = _is.ColumnEnum(
      'experienceLevel',
      this,
      _is.EnumSerialization.byName,
      hasDefault: true,
    );
    preferredTechDomains = _is.ColumnSerializable<List<String>>(
      'preferredTechDomains',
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

  late final LearnerProfileUpdateTable updateTable;

  late final _is.ColumnString authUserId;

  late final _is.ColumnString displayName;

  late final _is.ColumnSerializable<List<String>> areasOfInterest;

  late final _is.ColumnSerializable<List<String>> learningPreferences;

  late final _is.ColumnEnum<_io385a0u.ExperienceLevel> experienceLevel;

  late final _is.ColumnSerializable<List<String>> preferredTechDomains;

  late final _is.ColumnDateTime createdAt;

  late final _is.ColumnDateTime updatedAt;

  @override
  List<_is.Column> get columns => [
    id,
    authUserId,
    displayName,
    areasOfInterest,
    learningPreferences,
    experienceLevel,
    preferredTechDomains,
    createdAt,
    updatedAt,
  ];
}

class LearnerProfileInclude extends _is.IncludeObject {
  LearnerProfileInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => LearnerProfile.t;
}

class LearnerProfileIncludeList extends _is.IncludeList {
  LearnerProfileIncludeList._({
    _is.WhereExpressionBuilder<LearnerProfileTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(LearnerProfile.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => LearnerProfile.t;
}

class LearnerProfileRepository {
  const LearnerProfileRepository._();

  /// Returns a list of [LearnerProfile]s matching the given query parameters.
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
  Future<List<LearnerProfile>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<LearnerProfileTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<LearnerProfileTable>? orderBy,
    _is.OrderByListBuilder<LearnerProfileTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<LearnerProfile>(
      where: where?.call(LearnerProfile.t),
      orderBy: orderBy?.call(LearnerProfile.t),
      orderByList: orderByList?.call(LearnerProfile.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [LearnerProfile]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `LearnerProfile.t`.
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
  _ida.Stream<List<LearnerProfile>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<LearnerProfileTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<LearnerProfileTable>? orderBy,
    _is.OrderByListBuilder<LearnerProfileTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<LearnerProfile>(
      where: where?.call(LearnerProfile.t),
      orderBy: orderBy?.call(LearnerProfile.t),
      orderByList: orderByList?.call(LearnerProfile.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [LearnerProfile] matching the given query parameters.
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
  Future<LearnerProfile?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<LearnerProfileTable>? where,
    int? offset,
    _is.OrderByBuilder<LearnerProfileTable>? orderBy,
    _is.OrderByListBuilder<LearnerProfileTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<LearnerProfile>(
      where: where?.call(LearnerProfile.t),
      orderBy: orderBy?.call(LearnerProfile.t),
      orderByList: orderByList?.call(LearnerProfile.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [LearnerProfile] by its [id] or null if no such row exists.
  Future<LearnerProfile?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<LearnerProfile>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [LearnerProfile]s in the list and returns the inserted rows.
  ///
  /// The returned [LearnerProfile]s will have their `id` fields set.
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
  Future<List<LearnerProfile>> insert(
    _is.DatabaseSession session,
    List<LearnerProfile> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<LearnerProfile>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [LearnerProfile] and returns the inserted row.
  ///
  /// The returned [LearnerProfile] will have its `id` field set.
  Future<LearnerProfile> insertRow(
    _is.DatabaseSession session,
    LearnerProfile row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<LearnerProfile>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [LearnerProfile]s in the list and returns the resulting rows.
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
  /// The returned [LearnerProfile]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<LearnerProfile>> upsert(
    _is.DatabaseSession session,
    List<LearnerProfile> rows, {
    required _is.ColumnSelections<LearnerProfileTable> conflictColumns,
    _is.ColumnSelections<LearnerProfileTable>? updateColumns,
    _is.WhereExpressionBuilder<LearnerProfileTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<LearnerProfile>(
      rows,
      conflictColumns: conflictColumns(LearnerProfile.t),
      updateColumns: updateColumns?.call(LearnerProfile.t),
      updateWhere: updateWhere?.call(LearnerProfile.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [LearnerProfile] and returns the resulting row.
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
  /// The returned [LearnerProfile] will have its `id` field set.
  Future<LearnerProfile?> upsertRow(
    _is.DatabaseSession session,
    LearnerProfile row, {
    required _is.ColumnSelections<LearnerProfileTable> conflictColumns,
    _is.ColumnSelections<LearnerProfileTable>? updateColumns,
    _is.WhereExpressionBuilder<LearnerProfileTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<LearnerProfile>(
      row,
      conflictColumns: conflictColumns(LearnerProfile.t),
      updateColumns: updateColumns?.call(LearnerProfile.t),
      updateWhere: updateWhere?.call(LearnerProfile.t),
      transaction: transaction,
    );
  }

  /// Updates all [LearnerProfile]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<LearnerProfile>> update(
    _is.DatabaseSession session,
    List<LearnerProfile> rows, {
    _is.ColumnSelections<LearnerProfileTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<LearnerProfile>(
      rows,
      columns: columns?.call(LearnerProfile.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [LearnerProfile]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<LearnerProfile> updateRow(
    _is.DatabaseSession session,
    LearnerProfile row, {
    _is.ColumnSelections<LearnerProfileTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<LearnerProfile>(
      row,
      columns: columns?.call(LearnerProfile.t),
      transaction: transaction,
    );
  }

  /// Updates a single [LearnerProfile] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<LearnerProfile?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<LearnerProfileUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<LearnerProfile>(
      id,
      columnValues: columnValues(LearnerProfile.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [LearnerProfile]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<LearnerProfile>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<LearnerProfileUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<LearnerProfileTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<LearnerProfileTable>? orderBy,
    _is.OrderByListBuilder<LearnerProfileTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<LearnerProfile>(
      columnValues: columnValues(LearnerProfile.t.updateTable),
      where: where(LearnerProfile.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(LearnerProfile.t),
      orderByList: orderByList?.call(LearnerProfile.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [LearnerProfile]s in the list and returns the deleted rows.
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
  Future<List<LearnerProfile>> delete(
    _is.DatabaseSession session,
    List<LearnerProfile> rows, {
    _is.OrderByBuilder<LearnerProfileTable>? orderBy,
    _is.OrderByListBuilder<LearnerProfileTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<LearnerProfile>(
      rows,
      orderBy: orderBy?.call(LearnerProfile.t),
      orderByList: orderByList?.call(LearnerProfile.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [LearnerProfile].
  Future<LearnerProfile> deleteRow(
    _is.DatabaseSession session,
    LearnerProfile row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<LearnerProfile>(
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
  Future<List<LearnerProfile>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<LearnerProfileTable> where,
    _is.OrderByBuilder<LearnerProfileTable>? orderBy,
    _is.OrderByListBuilder<LearnerProfileTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<LearnerProfile>(
      where: where(LearnerProfile.t),
      orderBy: orderBy?.call(LearnerProfile.t),
      orderByList: orderByList?.call(LearnerProfile.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<LearnerProfileTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<LearnerProfile>(
      where: where?.call(LearnerProfile.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [LearnerProfile] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<LearnerProfileTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<LearnerProfile>(
      where: where(LearnerProfile.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
