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
import '../project_intelligence/project_plan_status.dart' as _ii84pth9;

abstract class ProjectPlan
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  ProjectPlan._({
    this.id,
    required this.workspaceId,
    required this.authUserId,
    required this.title,
    required this.architectureDescription,
    required this.suggestedTechnologyStack,
    required this.mvpScope,
    required this.dependencies,
    required this.risks,
    required this.validationQuestions,
    _ii84pth9.ProjectPlanStatus? status,
    required this.createdAt,
    required this.updatedAt,
  }) : status = status ?? _ii84pth9.ProjectPlanStatus.draft;

  factory ProjectPlan({
    int? id,
    required int workspaceId,
    required String authUserId,
    required String title,
    required String architectureDescription,
    required List<String> suggestedTechnologyStack,
    required String mvpScope,
    required List<String> dependencies,
    required List<String> risks,
    required List<String> validationQuestions,
    _ii84pth9.ProjectPlanStatus? status,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _ProjectPlanImpl;

  factory ProjectPlan.fromJson(Map<String, dynamic> jsonSerialization) {
    return ProjectPlan(
      id: jsonSerialization['id'] as int?,
      workspaceId: jsonSerialization['workspaceId'] as int,
      authUserId: jsonSerialization['authUserId'] as String,
      title: jsonSerialization['title'] as String,
      architectureDescription:
          jsonSerialization['architectureDescription'] as String,
      suggestedTechnologyStack: _ihk6okpt.Protocol().deserialize<List<String>>(
        jsonSerialization['suggestedTechnologyStack'],
      ),
      mvpScope: jsonSerialization['mvpScope'] as String,
      dependencies: _ihk6okpt.Protocol().deserialize<List<String>>(
        jsonSerialization['dependencies'],
      ),
      risks: _ihk6okpt.Protocol().deserialize<List<String>>(
        jsonSerialization['risks'],
      ),
      validationQuestions: _ihk6okpt.Protocol().deserialize<List<String>>(
        jsonSerialization['validationQuestions'],
      ),
      status: jsonSerialization['status'] == null
          ? null
          : _ii84pth9.ProjectPlanStatus.fromJson(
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

  static final t = ProjectPlanTable();

  static const db = ProjectPlanRepository._();

  @override
  int? id;

  int workspaceId;

  String authUserId;

  String title;

  String architectureDescription;

  List<String> suggestedTechnologyStack;

  String mvpScope;

  List<String> dependencies;

  List<String> risks;

  List<String> validationQuestions;

  _ii84pth9.ProjectPlanStatus status;

  DateTime createdAt;

  DateTime updatedAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [ProjectPlan]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  ProjectPlan copyWith({
    int? id,
    int? workspaceId,
    String? authUserId,
    String? title,
    String? architectureDescription,
    List<String>? suggestedTechnologyStack,
    String? mvpScope,
    List<String>? dependencies,
    List<String>? risks,
    List<String>? validationQuestions,
    _ii84pth9.ProjectPlanStatus? status,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ProjectPlan',
      if (id != null) 'id': id,
      'workspaceId': workspaceId,
      'authUserId': authUserId,
      'title': title,
      'architectureDescription': architectureDescription,
      'suggestedTechnologyStack': suggestedTechnologyStack.toJson(),
      'mvpScope': mvpScope,
      'dependencies': dependencies.toJson(),
      'risks': risks.toJson(),
      'validationQuestions': validationQuestions.toJson(),
      'status': status.toJson(),
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'ProjectPlan',
      if (id != null) 'id': id,
      'workspaceId': workspaceId,
      'authUserId': authUserId,
      'title': title,
      'architectureDescription': architectureDescription,
      'suggestedTechnologyStack': suggestedTechnologyStack.toJson(),
      'mvpScope': mvpScope,
      'dependencies': dependencies.toJson(),
      'risks': risks.toJson(),
      'validationQuestions': validationQuestions.toJson(),
      'status': status.toJson(),
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  static ProjectPlanInclude include() {
    return ProjectPlanInclude._();
  }

  static ProjectPlanIncludeList includeList({
    _is.WhereExpressionBuilder<ProjectPlanTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ProjectPlanTable>? orderBy,
    _is.OrderByListBuilder<ProjectPlanTable>? orderByList,
    ProjectPlanInclude? include,
  }) {
    return ProjectPlanIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(ProjectPlan.t),
      orderByList: orderByList?.call(ProjectPlan.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _ProjectPlanImpl extends ProjectPlan {
  _ProjectPlanImpl({
    int? id,
    required int workspaceId,
    required String authUserId,
    required String title,
    required String architectureDescription,
    required List<String> suggestedTechnologyStack,
    required String mvpScope,
    required List<String> dependencies,
    required List<String> risks,
    required List<String> validationQuestions,
    _ii84pth9.ProjectPlanStatus? status,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) : super._(
         id: id,
         workspaceId: workspaceId,
         authUserId: authUserId,
         title: title,
         architectureDescription: architectureDescription,
         suggestedTechnologyStack: suggestedTechnologyStack,
         mvpScope: mvpScope,
         dependencies: dependencies,
         risks: risks,
         validationQuestions: validationQuestions,
         status: status,
         createdAt: createdAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [ProjectPlan]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  ProjectPlan copyWith({
    Object? id = _Undefined,
    int? workspaceId,
    String? authUserId,
    String? title,
    String? architectureDescription,
    List<String>? suggestedTechnologyStack,
    String? mvpScope,
    List<String>? dependencies,
    List<String>? risks,
    List<String>? validationQuestions,
    _ii84pth9.ProjectPlanStatus? status,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return ProjectPlan(
      id: id is int? ? id : this.id,
      workspaceId: workspaceId ?? this.workspaceId,
      authUserId: authUserId ?? this.authUserId,
      title: title ?? this.title,
      architectureDescription:
          architectureDescription ?? this.architectureDescription,
      suggestedTechnologyStack:
          suggestedTechnologyStack ??
          this.suggestedTechnologyStack.map((e0) => e0).toList(),
      mvpScope: mvpScope ?? this.mvpScope,
      dependencies: dependencies ?? this.dependencies.map((e0) => e0).toList(),
      risks: risks ?? this.risks.map((e0) => e0).toList(),
      validationQuestions:
          validationQuestions ??
          this.validationQuestions.map((e0) => e0).toList(),
      status: status ?? this.status,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}

class ProjectPlanUpdateTable extends _is.UpdateTable<ProjectPlanTable> {
  ProjectPlanUpdateTable(super.table);

  _is.ColumnValue<int, int> workspaceId(int value) => _is.ColumnValue(
    table.workspaceId,
    value,
  );

  _is.ColumnValue<String, String> authUserId(String value) => _is.ColumnValue(
    table.authUserId,
    value,
  );

  _is.ColumnValue<String, String> title(String value) => _is.ColumnValue(
    table.title,
    value,
  );

  _is.ColumnValue<String, String> architectureDescription(String value) =>
      _is.ColumnValue(
        table.architectureDescription,
        value,
      );

  _is.ColumnValue<List<String>, List<String>> suggestedTechnologyStack(
    List<String> value,
  ) => _is.ColumnValue(
    table.suggestedTechnologyStack,
    value,
  );

  _is.ColumnValue<String, String> mvpScope(String value) => _is.ColumnValue(
    table.mvpScope,
    value,
  );

  _is.ColumnValue<List<String>, List<String>> dependencies(
    List<String> value,
  ) => _is.ColumnValue(
    table.dependencies,
    value,
  );

  _is.ColumnValue<List<String>, List<String>> risks(List<String> value) =>
      _is.ColumnValue(
        table.risks,
        value,
      );

  _is.ColumnValue<List<String>, List<String>> validationQuestions(
    List<String> value,
  ) => _is.ColumnValue(
    table.validationQuestions,
    value,
  );

  _is.ColumnValue<_ii84pth9.ProjectPlanStatus, _ii84pth9.ProjectPlanStatus>
  status(_ii84pth9.ProjectPlanStatus value) => _is.ColumnValue(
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

class ProjectPlanTable extends _is.Table<int?> {
  ProjectPlanTable({super.tableRelation}) : super(tableName: 'project_plan') {
    updateTable = ProjectPlanUpdateTable(this);
    workspaceId = _is.ColumnInt(
      'workspaceId',
      this,
    );
    authUserId = _is.ColumnString(
      'authUserId',
      this,
    );
    title = _is.ColumnString(
      'title',
      this,
    );
    architectureDescription = _is.ColumnString(
      'architectureDescription',
      this,
    );
    suggestedTechnologyStack = _is.ColumnSerializable<List<String>>(
      'suggestedTechnologyStack',
      this,
    );
    mvpScope = _is.ColumnString(
      'mvpScope',
      this,
    );
    dependencies = _is.ColumnSerializable<List<String>>(
      'dependencies',
      this,
    );
    risks = _is.ColumnSerializable<List<String>>(
      'risks',
      this,
    );
    validationQuestions = _is.ColumnSerializable<List<String>>(
      'validationQuestions',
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

  late final ProjectPlanUpdateTable updateTable;

  late final _is.ColumnInt workspaceId;

  late final _is.ColumnString authUserId;

  late final _is.ColumnString title;

  late final _is.ColumnString architectureDescription;

  late final _is.ColumnSerializable<List<String>> suggestedTechnologyStack;

  late final _is.ColumnString mvpScope;

  late final _is.ColumnSerializable<List<String>> dependencies;

  late final _is.ColumnSerializable<List<String>> risks;

  late final _is.ColumnSerializable<List<String>> validationQuestions;

  late final _is.ColumnEnum<_ii84pth9.ProjectPlanStatus> status;

  late final _is.ColumnDateTime createdAt;

  late final _is.ColumnDateTime updatedAt;

  @override
  List<_is.Column> get columns => [
    id,
    workspaceId,
    authUserId,
    title,
    architectureDescription,
    suggestedTechnologyStack,
    mvpScope,
    dependencies,
    risks,
    validationQuestions,
    status,
    createdAt,
    updatedAt,
  ];
}

class ProjectPlanInclude extends _is.IncludeObject {
  ProjectPlanInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => ProjectPlan.t;
}

class ProjectPlanIncludeList extends _is.IncludeList {
  ProjectPlanIncludeList._({
    _is.WhereExpressionBuilder<ProjectPlanTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(ProjectPlan.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => ProjectPlan.t;
}

class ProjectPlanRepository {
  const ProjectPlanRepository._();

  /// Returns a list of [ProjectPlan]s matching the given query parameters.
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
  Future<List<ProjectPlan>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ProjectPlanTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ProjectPlanTable>? orderBy,
    _is.OrderByListBuilder<ProjectPlanTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<ProjectPlan>(
      where: where?.call(ProjectPlan.t),
      orderBy: orderBy?.call(ProjectPlan.t),
      orderByList: orderByList?.call(ProjectPlan.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [ProjectPlan]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `ProjectPlan.t`.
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
  _ida.Stream<List<ProjectPlan>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ProjectPlanTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ProjectPlanTable>? orderBy,
    _is.OrderByListBuilder<ProjectPlanTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<ProjectPlan>(
      where: where?.call(ProjectPlan.t),
      orderBy: orderBy?.call(ProjectPlan.t),
      orderByList: orderByList?.call(ProjectPlan.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [ProjectPlan] matching the given query parameters.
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
  Future<ProjectPlan?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ProjectPlanTable>? where,
    int? offset,
    _is.OrderByBuilder<ProjectPlanTable>? orderBy,
    _is.OrderByListBuilder<ProjectPlanTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<ProjectPlan>(
      where: where?.call(ProjectPlan.t),
      orderBy: orderBy?.call(ProjectPlan.t),
      orderByList: orderByList?.call(ProjectPlan.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [ProjectPlan] by its [id] or null if no such row exists.
  Future<ProjectPlan?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<ProjectPlan>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [ProjectPlan]s in the list and returns the inserted rows.
  ///
  /// The returned [ProjectPlan]s will have their `id` fields set.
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
  Future<List<ProjectPlan>> insert(
    _is.DatabaseSession session,
    List<ProjectPlan> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<ProjectPlan>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [ProjectPlan] and returns the inserted row.
  ///
  /// The returned [ProjectPlan] will have its `id` field set.
  Future<ProjectPlan> insertRow(
    _is.DatabaseSession session,
    ProjectPlan row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<ProjectPlan>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [ProjectPlan]s in the list and returns the resulting rows.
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
  /// The returned [ProjectPlan]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ProjectPlan>> upsert(
    _is.DatabaseSession session,
    List<ProjectPlan> rows, {
    required _is.ColumnSelections<ProjectPlanTable> conflictColumns,
    _is.ColumnSelections<ProjectPlanTable>? updateColumns,
    _is.WhereExpressionBuilder<ProjectPlanTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<ProjectPlan>(
      rows,
      conflictColumns: conflictColumns(ProjectPlan.t),
      updateColumns: updateColumns?.call(ProjectPlan.t),
      updateWhere: updateWhere?.call(ProjectPlan.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [ProjectPlan] and returns the resulting row.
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
  /// The returned [ProjectPlan] will have its `id` field set.
  Future<ProjectPlan?> upsertRow(
    _is.DatabaseSession session,
    ProjectPlan row, {
    required _is.ColumnSelections<ProjectPlanTable> conflictColumns,
    _is.ColumnSelections<ProjectPlanTable>? updateColumns,
    _is.WhereExpressionBuilder<ProjectPlanTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<ProjectPlan>(
      row,
      conflictColumns: conflictColumns(ProjectPlan.t),
      updateColumns: updateColumns?.call(ProjectPlan.t),
      updateWhere: updateWhere?.call(ProjectPlan.t),
      transaction: transaction,
    );
  }

  /// Updates all [ProjectPlan]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ProjectPlan>> update(
    _is.DatabaseSession session,
    List<ProjectPlan> rows, {
    _is.ColumnSelections<ProjectPlanTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<ProjectPlan>(
      rows,
      columns: columns?.call(ProjectPlan.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [ProjectPlan]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<ProjectPlan> updateRow(
    _is.DatabaseSession session,
    ProjectPlan row, {
    _is.ColumnSelections<ProjectPlanTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<ProjectPlan>(
      row,
      columns: columns?.call(ProjectPlan.t),
      transaction: transaction,
    );
  }

  /// Updates a single [ProjectPlan] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<ProjectPlan?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<ProjectPlanUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<ProjectPlan>(
      id,
      columnValues: columnValues(ProjectPlan.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [ProjectPlan]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ProjectPlan>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<ProjectPlanUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<ProjectPlanTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ProjectPlanTable>? orderBy,
    _is.OrderByListBuilder<ProjectPlanTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<ProjectPlan>(
      columnValues: columnValues(ProjectPlan.t.updateTable),
      where: where(ProjectPlan.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(ProjectPlan.t),
      orderByList: orderByList?.call(ProjectPlan.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [ProjectPlan]s in the list and returns the deleted rows.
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
  Future<List<ProjectPlan>> delete(
    _is.DatabaseSession session,
    List<ProjectPlan> rows, {
    _is.OrderByBuilder<ProjectPlanTable>? orderBy,
    _is.OrderByListBuilder<ProjectPlanTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<ProjectPlan>(
      rows,
      orderBy: orderBy?.call(ProjectPlan.t),
      orderByList: orderByList?.call(ProjectPlan.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [ProjectPlan].
  Future<ProjectPlan> deleteRow(
    _is.DatabaseSession session,
    ProjectPlan row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<ProjectPlan>(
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
  Future<List<ProjectPlan>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<ProjectPlanTable> where,
    _is.OrderByBuilder<ProjectPlanTable>? orderBy,
    _is.OrderByListBuilder<ProjectPlanTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<ProjectPlan>(
      where: where(ProjectPlan.t),
      orderBy: orderBy?.call(ProjectPlan.t),
      orderByList: orderByList?.call(ProjectPlan.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ProjectPlanTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<ProjectPlan>(
      where: where?.call(ProjectPlan.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [ProjectPlan] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<ProjectPlanTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<ProjectPlan>(
      where: where(ProjectPlan.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
