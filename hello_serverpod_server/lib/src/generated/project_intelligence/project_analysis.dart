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
import '../project_intelligence/project_analysis_type.dart' as _ij1sacjg;

abstract class ProjectAnalysis
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  ProjectAnalysis._({
    this.id,
    required this.workspaceId,
    required this.authUserId,
    required this.analysisType,
    required this.findings,
    required this.assumptions,
    required this.limitations,
    required this.evidenceReferences,
    required this.createdAt,
    required this.updatedAt,
  });

  factory ProjectAnalysis({
    int? id,
    required int workspaceId,
    required String authUserId,
    required _ij1sacjg.ProjectAnalysisType analysisType,
    required String findings,
    required String assumptions,
    required String limitations,
    required List<String> evidenceReferences,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _ProjectAnalysisImpl;

  factory ProjectAnalysis.fromJson(Map<String, dynamic> jsonSerialization) {
    return ProjectAnalysis(
      id: jsonSerialization['id'] as int?,
      workspaceId: jsonSerialization['workspaceId'] as int,
      authUserId: jsonSerialization['authUserId'] as String,
      analysisType: _ij1sacjg.ProjectAnalysisType.fromJson(
        (jsonSerialization['analysisType'] as String),
      ),
      findings: jsonSerialization['findings'] as String,
      assumptions: jsonSerialization['assumptions'] as String,
      limitations: jsonSerialization['limitations'] as String,
      evidenceReferences: _ihk6okpt.Protocol().deserialize<List<String>>(
        jsonSerialization['evidenceReferences'],
      ),
      createdAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
      updatedAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['updatedAt'],
      ),
    );
  }

  static final t = ProjectAnalysisTable();

  static const db = ProjectAnalysisRepository._();

  @override
  int? id;

  int workspaceId;

  String authUserId;

  _ij1sacjg.ProjectAnalysisType analysisType;

  String findings;

  String assumptions;

  String limitations;

  List<String> evidenceReferences;

  DateTime createdAt;

  DateTime updatedAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [ProjectAnalysis]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  ProjectAnalysis copyWith({
    int? id,
    int? workspaceId,
    String? authUserId,
    _ij1sacjg.ProjectAnalysisType? analysisType,
    String? findings,
    String? assumptions,
    String? limitations,
    List<String>? evidenceReferences,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ProjectAnalysis',
      if (id != null) 'id': id,
      'workspaceId': workspaceId,
      'authUserId': authUserId,
      'analysisType': analysisType.toJson(),
      'findings': findings,
      'assumptions': assumptions,
      'limitations': limitations,
      'evidenceReferences': evidenceReferences.toJson(),
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'ProjectAnalysis',
      if (id != null) 'id': id,
      'workspaceId': workspaceId,
      'authUserId': authUserId,
      'analysisType': analysisType.toJson(),
      'findings': findings,
      'assumptions': assumptions,
      'limitations': limitations,
      'evidenceReferences': evidenceReferences.toJson(),
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  static ProjectAnalysisInclude include() {
    return ProjectAnalysisInclude._();
  }

  static ProjectAnalysisIncludeList includeList({
    _is.WhereExpressionBuilder<ProjectAnalysisTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ProjectAnalysisTable>? orderBy,
    _is.OrderByListBuilder<ProjectAnalysisTable>? orderByList,
    ProjectAnalysisInclude? include,
  }) {
    return ProjectAnalysisIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(ProjectAnalysis.t),
      orderByList: orderByList?.call(ProjectAnalysis.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _ProjectAnalysisImpl extends ProjectAnalysis {
  _ProjectAnalysisImpl({
    int? id,
    required int workspaceId,
    required String authUserId,
    required _ij1sacjg.ProjectAnalysisType analysisType,
    required String findings,
    required String assumptions,
    required String limitations,
    required List<String> evidenceReferences,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) : super._(
         id: id,
         workspaceId: workspaceId,
         authUserId: authUserId,
         analysisType: analysisType,
         findings: findings,
         assumptions: assumptions,
         limitations: limitations,
         evidenceReferences: evidenceReferences,
         createdAt: createdAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [ProjectAnalysis]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  ProjectAnalysis copyWith({
    Object? id = _Undefined,
    int? workspaceId,
    String? authUserId,
    _ij1sacjg.ProjectAnalysisType? analysisType,
    String? findings,
    String? assumptions,
    String? limitations,
    List<String>? evidenceReferences,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return ProjectAnalysis(
      id: id is int? ? id : this.id,
      workspaceId: workspaceId ?? this.workspaceId,
      authUserId: authUserId ?? this.authUserId,
      analysisType: analysisType ?? this.analysisType,
      findings: findings ?? this.findings,
      assumptions: assumptions ?? this.assumptions,
      limitations: limitations ?? this.limitations,
      evidenceReferences:
          evidenceReferences ??
          this.evidenceReferences.map((e0) => e0).toList(),
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}

class ProjectAnalysisUpdateTable extends _is.UpdateTable<ProjectAnalysisTable> {
  ProjectAnalysisUpdateTable(super.table);

  _is.ColumnValue<int, int> workspaceId(int value) => _is.ColumnValue(
    table.workspaceId,
    value,
  );

  _is.ColumnValue<String, String> authUserId(String value) => _is.ColumnValue(
    table.authUserId,
    value,
  );

  _is.ColumnValue<_ij1sacjg.ProjectAnalysisType, _ij1sacjg.ProjectAnalysisType>
  analysisType(_ij1sacjg.ProjectAnalysisType value) => _is.ColumnValue(
    table.analysisType,
    value,
  );

  _is.ColumnValue<String, String> findings(String value) => _is.ColumnValue(
    table.findings,
    value,
  );

  _is.ColumnValue<String, String> assumptions(String value) => _is.ColumnValue(
    table.assumptions,
    value,
  );

  _is.ColumnValue<String, String> limitations(String value) => _is.ColumnValue(
    table.limitations,
    value,
  );

  _is.ColumnValue<List<String>, List<String>> evidenceReferences(
    List<String> value,
  ) => _is.ColumnValue(
    table.evidenceReferences,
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

class ProjectAnalysisTable extends _is.Table<int?> {
  ProjectAnalysisTable({super.tableRelation})
    : super(tableName: 'project_analysis') {
    updateTable = ProjectAnalysisUpdateTable(this);
    workspaceId = _is.ColumnInt(
      'workspaceId',
      this,
    );
    authUserId = _is.ColumnString(
      'authUserId',
      this,
    );
    analysisType = _is.ColumnEnum(
      'analysisType',
      this,
      _is.EnumSerialization.byName,
    );
    findings = _is.ColumnString(
      'findings',
      this,
    );
    assumptions = _is.ColumnString(
      'assumptions',
      this,
    );
    limitations = _is.ColumnString(
      'limitations',
      this,
    );
    evidenceReferences = _is.ColumnSerializable<List<String>>(
      'evidenceReferences',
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

  late final ProjectAnalysisUpdateTable updateTable;

  late final _is.ColumnInt workspaceId;

  late final _is.ColumnString authUserId;

  late final _is.ColumnEnum<_ij1sacjg.ProjectAnalysisType> analysisType;

  late final _is.ColumnString findings;

  late final _is.ColumnString assumptions;

  late final _is.ColumnString limitations;

  late final _is.ColumnSerializable<List<String>> evidenceReferences;

  late final _is.ColumnDateTime createdAt;

  late final _is.ColumnDateTime updatedAt;

  @override
  List<_is.Column> get columns => [
    id,
    workspaceId,
    authUserId,
    analysisType,
    findings,
    assumptions,
    limitations,
    evidenceReferences,
    createdAt,
    updatedAt,
  ];
}

class ProjectAnalysisInclude extends _is.IncludeObject {
  ProjectAnalysisInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => ProjectAnalysis.t;
}

class ProjectAnalysisIncludeList extends _is.IncludeList {
  ProjectAnalysisIncludeList._({
    _is.WhereExpressionBuilder<ProjectAnalysisTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(ProjectAnalysis.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => ProjectAnalysis.t;
}

class ProjectAnalysisRepository {
  const ProjectAnalysisRepository._();

  /// Returns a list of [ProjectAnalysis]s matching the given query parameters.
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
  Future<List<ProjectAnalysis>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ProjectAnalysisTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ProjectAnalysisTable>? orderBy,
    _is.OrderByListBuilder<ProjectAnalysisTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<ProjectAnalysis>(
      where: where?.call(ProjectAnalysis.t),
      orderBy: orderBy?.call(ProjectAnalysis.t),
      orderByList: orderByList?.call(ProjectAnalysis.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [ProjectAnalysis]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `ProjectAnalysis.t`.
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
  _ida.Stream<List<ProjectAnalysis>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ProjectAnalysisTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ProjectAnalysisTable>? orderBy,
    _is.OrderByListBuilder<ProjectAnalysisTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<ProjectAnalysis>(
      where: where?.call(ProjectAnalysis.t),
      orderBy: orderBy?.call(ProjectAnalysis.t),
      orderByList: orderByList?.call(ProjectAnalysis.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [ProjectAnalysis] matching the given query parameters.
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
  Future<ProjectAnalysis?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ProjectAnalysisTable>? where,
    int? offset,
    _is.OrderByBuilder<ProjectAnalysisTable>? orderBy,
    _is.OrderByListBuilder<ProjectAnalysisTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<ProjectAnalysis>(
      where: where?.call(ProjectAnalysis.t),
      orderBy: orderBy?.call(ProjectAnalysis.t),
      orderByList: orderByList?.call(ProjectAnalysis.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [ProjectAnalysis] by its [id] or null if no such row exists.
  Future<ProjectAnalysis?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<ProjectAnalysis>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [ProjectAnalysis]s in the list and returns the inserted rows.
  ///
  /// The returned [ProjectAnalysis]s will have their `id` fields set.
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
  Future<List<ProjectAnalysis>> insert(
    _is.DatabaseSession session,
    List<ProjectAnalysis> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<ProjectAnalysis>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [ProjectAnalysis] and returns the inserted row.
  ///
  /// The returned [ProjectAnalysis] will have its `id` field set.
  Future<ProjectAnalysis> insertRow(
    _is.DatabaseSession session,
    ProjectAnalysis row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<ProjectAnalysis>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [ProjectAnalysis]s in the list and returns the resulting rows.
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
  /// The returned [ProjectAnalysis]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ProjectAnalysis>> upsert(
    _is.DatabaseSession session,
    List<ProjectAnalysis> rows, {
    required _is.ColumnSelections<ProjectAnalysisTable> conflictColumns,
    _is.ColumnSelections<ProjectAnalysisTable>? updateColumns,
    _is.WhereExpressionBuilder<ProjectAnalysisTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<ProjectAnalysis>(
      rows,
      conflictColumns: conflictColumns(ProjectAnalysis.t),
      updateColumns: updateColumns?.call(ProjectAnalysis.t),
      updateWhere: updateWhere?.call(ProjectAnalysis.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [ProjectAnalysis] and returns the resulting row.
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
  /// The returned [ProjectAnalysis] will have its `id` field set.
  Future<ProjectAnalysis?> upsertRow(
    _is.DatabaseSession session,
    ProjectAnalysis row, {
    required _is.ColumnSelections<ProjectAnalysisTable> conflictColumns,
    _is.ColumnSelections<ProjectAnalysisTable>? updateColumns,
    _is.WhereExpressionBuilder<ProjectAnalysisTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<ProjectAnalysis>(
      row,
      conflictColumns: conflictColumns(ProjectAnalysis.t),
      updateColumns: updateColumns?.call(ProjectAnalysis.t),
      updateWhere: updateWhere?.call(ProjectAnalysis.t),
      transaction: transaction,
    );
  }

  /// Updates all [ProjectAnalysis]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ProjectAnalysis>> update(
    _is.DatabaseSession session,
    List<ProjectAnalysis> rows, {
    _is.ColumnSelections<ProjectAnalysisTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<ProjectAnalysis>(
      rows,
      columns: columns?.call(ProjectAnalysis.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [ProjectAnalysis]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<ProjectAnalysis> updateRow(
    _is.DatabaseSession session,
    ProjectAnalysis row, {
    _is.ColumnSelections<ProjectAnalysisTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<ProjectAnalysis>(
      row,
      columns: columns?.call(ProjectAnalysis.t),
      transaction: transaction,
    );
  }

  /// Updates a single [ProjectAnalysis] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<ProjectAnalysis?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<ProjectAnalysisUpdateTable>
    columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<ProjectAnalysis>(
      id,
      columnValues: columnValues(ProjectAnalysis.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [ProjectAnalysis]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ProjectAnalysis>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<ProjectAnalysisUpdateTable>
    columnValues,
    required _is.WhereExpressionBuilder<ProjectAnalysisTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ProjectAnalysisTable>? orderBy,
    _is.OrderByListBuilder<ProjectAnalysisTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<ProjectAnalysis>(
      columnValues: columnValues(ProjectAnalysis.t.updateTable),
      where: where(ProjectAnalysis.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(ProjectAnalysis.t),
      orderByList: orderByList?.call(ProjectAnalysis.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [ProjectAnalysis]s in the list and returns the deleted rows.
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
  Future<List<ProjectAnalysis>> delete(
    _is.DatabaseSession session,
    List<ProjectAnalysis> rows, {
    _is.OrderByBuilder<ProjectAnalysisTable>? orderBy,
    _is.OrderByListBuilder<ProjectAnalysisTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<ProjectAnalysis>(
      rows,
      orderBy: orderBy?.call(ProjectAnalysis.t),
      orderByList: orderByList?.call(ProjectAnalysis.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [ProjectAnalysis].
  Future<ProjectAnalysis> deleteRow(
    _is.DatabaseSession session,
    ProjectAnalysis row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<ProjectAnalysis>(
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
  Future<List<ProjectAnalysis>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<ProjectAnalysisTable> where,
    _is.OrderByBuilder<ProjectAnalysisTable>? orderBy,
    _is.OrderByListBuilder<ProjectAnalysisTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<ProjectAnalysis>(
      where: where(ProjectAnalysis.t),
      orderBy: orderBy?.call(ProjectAnalysis.t),
      orderByList: orderByList?.call(ProjectAnalysis.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ProjectAnalysisTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<ProjectAnalysis>(
      where: where?.call(ProjectAnalysis.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [ProjectAnalysis] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<ProjectAnalysisTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<ProjectAnalysis>(
      where: where(ProjectAnalysis.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
