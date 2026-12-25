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
import '../project_intelligence/project_stage.dart' as _ijrv8vtd;

abstract class ProjectWorkspace
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  ProjectWorkspace._({
    this.id,
    required this.authUserId,
    required this.title,
    required this.problemStatement,
    required this.targetUsers,
    required this.currentAlternatives,
    required this.proposedApproach,
    _ijrv8vtd.ProjectStage? projectStage,
    this.relatedIdeaId,
    this.relatedLearningGoalId,
    required this.createdAt,
    required this.updatedAt,
  }) : projectStage = projectStage ?? _ijrv8vtd.ProjectStage.exploration;

  factory ProjectWorkspace({
    int? id,
    required String authUserId,
    required String title,
    required String problemStatement,
    required String targetUsers,
    required String currentAlternatives,
    required String proposedApproach,
    _ijrv8vtd.ProjectStage? projectStage,
    int? relatedIdeaId,
    int? relatedLearningGoalId,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _ProjectWorkspaceImpl;

  factory ProjectWorkspace.fromJson(Map<String, dynamic> jsonSerialization) {
    return ProjectWorkspace(
      id: jsonSerialization['id'] as int?,
      authUserId: jsonSerialization['authUserId'] as String,
      title: jsonSerialization['title'] as String,
      problemStatement: jsonSerialization['problemStatement'] as String,
      targetUsers: jsonSerialization['targetUsers'] as String,
      currentAlternatives: jsonSerialization['currentAlternatives'] as String,
      proposedApproach: jsonSerialization['proposedApproach'] as String,
      projectStage: jsonSerialization['projectStage'] == null
          ? null
          : _ijrv8vtd.ProjectStage.fromJson(
              (jsonSerialization['projectStage'] as String),
            ),
      relatedIdeaId: jsonSerialization['relatedIdeaId'] as int?,
      relatedLearningGoalId: jsonSerialization['relatedLearningGoalId'] as int?,
      createdAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
      updatedAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['updatedAt'],
      ),
    );
  }

  static final t = ProjectWorkspaceTable();

  static const db = ProjectWorkspaceRepository._();

  @override
  int? id;

  String authUserId;

  String title;

  String problemStatement;

  String targetUsers;

  String currentAlternatives;

  String proposedApproach;

  _ijrv8vtd.ProjectStage projectStage;

  int? relatedIdeaId;

  int? relatedLearningGoalId;

  DateTime createdAt;

  DateTime updatedAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [ProjectWorkspace]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  ProjectWorkspace copyWith({
    int? id,
    String? authUserId,
    String? title,
    String? problemStatement,
    String? targetUsers,
    String? currentAlternatives,
    String? proposedApproach,
    _ijrv8vtd.ProjectStage? projectStage,
    int? relatedIdeaId,
    int? relatedLearningGoalId,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ProjectWorkspace',
      if (id != null) 'id': id,
      'authUserId': authUserId,
      'title': title,
      'problemStatement': problemStatement,
      'targetUsers': targetUsers,
      'currentAlternatives': currentAlternatives,
      'proposedApproach': proposedApproach,
      'projectStage': projectStage.toJson(),
      if (relatedIdeaId != null) 'relatedIdeaId': relatedIdeaId,
      if (relatedLearningGoalId != null)
        'relatedLearningGoalId': relatedLearningGoalId,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'ProjectWorkspace',
      if (id != null) 'id': id,
      'authUserId': authUserId,
      'title': title,
      'problemStatement': problemStatement,
      'targetUsers': targetUsers,
      'currentAlternatives': currentAlternatives,
      'proposedApproach': proposedApproach,
      'projectStage': projectStage.toJson(),
      if (relatedIdeaId != null) 'relatedIdeaId': relatedIdeaId,
      if (relatedLearningGoalId != null)
        'relatedLearningGoalId': relatedLearningGoalId,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  static ProjectWorkspaceInclude include() {
    return ProjectWorkspaceInclude._();
  }

  static ProjectWorkspaceIncludeList includeList({
    _is.WhereExpressionBuilder<ProjectWorkspaceTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ProjectWorkspaceTable>? orderBy,
    _is.OrderByListBuilder<ProjectWorkspaceTable>? orderByList,
    ProjectWorkspaceInclude? include,
  }) {
    return ProjectWorkspaceIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(ProjectWorkspace.t),
      orderByList: orderByList?.call(ProjectWorkspace.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _ProjectWorkspaceImpl extends ProjectWorkspace {
  _ProjectWorkspaceImpl({
    int? id,
    required String authUserId,
    required String title,
    required String problemStatement,
    required String targetUsers,
    required String currentAlternatives,
    required String proposedApproach,
    _ijrv8vtd.ProjectStage? projectStage,
    int? relatedIdeaId,
    int? relatedLearningGoalId,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) : super._(
         id: id,
         authUserId: authUserId,
         title: title,
         problemStatement: problemStatement,
         targetUsers: targetUsers,
         currentAlternatives: currentAlternatives,
         proposedApproach: proposedApproach,
         projectStage: projectStage,
         relatedIdeaId: relatedIdeaId,
         relatedLearningGoalId: relatedLearningGoalId,
         createdAt: createdAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [ProjectWorkspace]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  ProjectWorkspace copyWith({
    Object? id = _Undefined,
    String? authUserId,
    String? title,
    String? problemStatement,
    String? targetUsers,
    String? currentAlternatives,
    String? proposedApproach,
    _ijrv8vtd.ProjectStage? projectStage,
    Object? relatedIdeaId = _Undefined,
    Object? relatedLearningGoalId = _Undefined,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return ProjectWorkspace(
      id: id is int? ? id : this.id,
      authUserId: authUserId ?? this.authUserId,
      title: title ?? this.title,
      problemStatement: problemStatement ?? this.problemStatement,
      targetUsers: targetUsers ?? this.targetUsers,
      currentAlternatives: currentAlternatives ?? this.currentAlternatives,
      proposedApproach: proposedApproach ?? this.proposedApproach,
      projectStage: projectStage ?? this.projectStage,
      relatedIdeaId: relatedIdeaId is int? ? relatedIdeaId : this.relatedIdeaId,
      relatedLearningGoalId: relatedLearningGoalId is int?
          ? relatedLearningGoalId
          : this.relatedLearningGoalId,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}

class ProjectWorkspaceUpdateTable
    extends _is.UpdateTable<ProjectWorkspaceTable> {
  ProjectWorkspaceUpdateTable(super.table);

  _is.ColumnValue<String, String> authUserId(String value) => _is.ColumnValue(
    table.authUserId,
    value,
  );

  _is.ColumnValue<String, String> title(String value) => _is.ColumnValue(
    table.title,
    value,
  );

  _is.ColumnValue<String, String> problemStatement(String value) =>
      _is.ColumnValue(
        table.problemStatement,
        value,
      );

  _is.ColumnValue<String, String> targetUsers(String value) => _is.ColumnValue(
    table.targetUsers,
    value,
  );

  _is.ColumnValue<String, String> currentAlternatives(String value) =>
      _is.ColumnValue(
        table.currentAlternatives,
        value,
      );

  _is.ColumnValue<String, String> proposedApproach(String value) =>
      _is.ColumnValue(
        table.proposedApproach,
        value,
      );

  _is.ColumnValue<_ijrv8vtd.ProjectStage, _ijrv8vtd.ProjectStage> projectStage(
    _ijrv8vtd.ProjectStage value,
  ) => _is.ColumnValue(
    table.projectStage,
    value,
  );

  _is.ColumnValue<int, int> relatedIdeaId(int? value) => _is.ColumnValue(
    table.relatedIdeaId,
    value,
  );

  _is.ColumnValue<int, int> relatedLearningGoalId(int? value) =>
      _is.ColumnValue(
        table.relatedLearningGoalId,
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

class ProjectWorkspaceTable extends _is.Table<int?> {
  ProjectWorkspaceTable({super.tableRelation})
    : super(tableName: 'project_workspace') {
    updateTable = ProjectWorkspaceUpdateTable(this);
    authUserId = _is.ColumnString(
      'authUserId',
      this,
    );
    title = _is.ColumnString(
      'title',
      this,
    );
    problemStatement = _is.ColumnString(
      'problemStatement',
      this,
    );
    targetUsers = _is.ColumnString(
      'targetUsers',
      this,
    );
    currentAlternatives = _is.ColumnString(
      'currentAlternatives',
      this,
    );
    proposedApproach = _is.ColumnString(
      'proposedApproach',
      this,
    );
    projectStage = _is.ColumnEnum(
      'projectStage',
      this,
      _is.EnumSerialization.byName,
      hasDefault: true,
    );
    relatedIdeaId = _is.ColumnInt(
      'relatedIdeaId',
      this,
    );
    relatedLearningGoalId = _is.ColumnInt(
      'relatedLearningGoalId',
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

  late final ProjectWorkspaceUpdateTable updateTable;

  late final _is.ColumnString authUserId;

  late final _is.ColumnString title;

  late final _is.ColumnString problemStatement;

  late final _is.ColumnString targetUsers;

  late final _is.ColumnString currentAlternatives;

  late final _is.ColumnString proposedApproach;

  late final _is.ColumnEnum<_ijrv8vtd.ProjectStage> projectStage;

  late final _is.ColumnInt relatedIdeaId;

  late final _is.ColumnInt relatedLearningGoalId;

  late final _is.ColumnDateTime createdAt;

  late final _is.ColumnDateTime updatedAt;

  @override
  List<_is.Column> get columns => [
    id,
    authUserId,
    title,
    problemStatement,
    targetUsers,
    currentAlternatives,
    proposedApproach,
    projectStage,
    relatedIdeaId,
    relatedLearningGoalId,
    createdAt,
    updatedAt,
  ];
}

class ProjectWorkspaceInclude extends _is.IncludeObject {
  ProjectWorkspaceInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => ProjectWorkspace.t;
}

class ProjectWorkspaceIncludeList extends _is.IncludeList {
  ProjectWorkspaceIncludeList._({
    _is.WhereExpressionBuilder<ProjectWorkspaceTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(ProjectWorkspace.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => ProjectWorkspace.t;
}

class ProjectWorkspaceRepository {
  const ProjectWorkspaceRepository._();

  /// Returns a list of [ProjectWorkspace]s matching the given query parameters.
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
  Future<List<ProjectWorkspace>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ProjectWorkspaceTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ProjectWorkspaceTable>? orderBy,
    _is.OrderByListBuilder<ProjectWorkspaceTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<ProjectWorkspace>(
      where: where?.call(ProjectWorkspace.t),
      orderBy: orderBy?.call(ProjectWorkspace.t),
      orderByList: orderByList?.call(ProjectWorkspace.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [ProjectWorkspace]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `ProjectWorkspace.t`.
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
  _ida.Stream<List<ProjectWorkspace>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ProjectWorkspaceTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ProjectWorkspaceTable>? orderBy,
    _is.OrderByListBuilder<ProjectWorkspaceTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<ProjectWorkspace>(
      where: where?.call(ProjectWorkspace.t),
      orderBy: orderBy?.call(ProjectWorkspace.t),
      orderByList: orderByList?.call(ProjectWorkspace.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [ProjectWorkspace] matching the given query parameters.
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
  Future<ProjectWorkspace?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ProjectWorkspaceTable>? where,
    int? offset,
    _is.OrderByBuilder<ProjectWorkspaceTable>? orderBy,
    _is.OrderByListBuilder<ProjectWorkspaceTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<ProjectWorkspace>(
      where: where?.call(ProjectWorkspace.t),
      orderBy: orderBy?.call(ProjectWorkspace.t),
      orderByList: orderByList?.call(ProjectWorkspace.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [ProjectWorkspace] by its [id] or null if no such row exists.
  Future<ProjectWorkspace?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<ProjectWorkspace>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [ProjectWorkspace]s in the list and returns the inserted rows.
  ///
  /// The returned [ProjectWorkspace]s will have their `id` fields set.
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
  Future<List<ProjectWorkspace>> insert(
    _is.DatabaseSession session,
    List<ProjectWorkspace> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<ProjectWorkspace>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [ProjectWorkspace] and returns the inserted row.
  ///
  /// The returned [ProjectWorkspace] will have its `id` field set.
  Future<ProjectWorkspace> insertRow(
    _is.DatabaseSession session,
    ProjectWorkspace row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<ProjectWorkspace>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [ProjectWorkspace]s in the list and returns the resulting rows.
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
  /// The returned [ProjectWorkspace]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ProjectWorkspace>> upsert(
    _is.DatabaseSession session,
    List<ProjectWorkspace> rows, {
    required _is.ColumnSelections<ProjectWorkspaceTable> conflictColumns,
    _is.ColumnSelections<ProjectWorkspaceTable>? updateColumns,
    _is.WhereExpressionBuilder<ProjectWorkspaceTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<ProjectWorkspace>(
      rows,
      conflictColumns: conflictColumns(ProjectWorkspace.t),
      updateColumns: updateColumns?.call(ProjectWorkspace.t),
      updateWhere: updateWhere?.call(ProjectWorkspace.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [ProjectWorkspace] and returns the resulting row.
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
  /// The returned [ProjectWorkspace] will have its `id` field set.
  Future<ProjectWorkspace?> upsertRow(
    _is.DatabaseSession session,
    ProjectWorkspace row, {
    required _is.ColumnSelections<ProjectWorkspaceTable> conflictColumns,
    _is.ColumnSelections<ProjectWorkspaceTable>? updateColumns,
    _is.WhereExpressionBuilder<ProjectWorkspaceTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<ProjectWorkspace>(
      row,
      conflictColumns: conflictColumns(ProjectWorkspace.t),
      updateColumns: updateColumns?.call(ProjectWorkspace.t),
      updateWhere: updateWhere?.call(ProjectWorkspace.t),
      transaction: transaction,
    );
  }

  /// Updates all [ProjectWorkspace]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ProjectWorkspace>> update(
    _is.DatabaseSession session,
    List<ProjectWorkspace> rows, {
    _is.ColumnSelections<ProjectWorkspaceTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<ProjectWorkspace>(
      rows,
      columns: columns?.call(ProjectWorkspace.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [ProjectWorkspace]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<ProjectWorkspace> updateRow(
    _is.DatabaseSession session,
    ProjectWorkspace row, {
    _is.ColumnSelections<ProjectWorkspaceTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<ProjectWorkspace>(
      row,
      columns: columns?.call(ProjectWorkspace.t),
      transaction: transaction,
    );
  }

  /// Updates a single [ProjectWorkspace] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<ProjectWorkspace?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<ProjectWorkspaceUpdateTable>
    columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<ProjectWorkspace>(
      id,
      columnValues: columnValues(ProjectWorkspace.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [ProjectWorkspace]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ProjectWorkspace>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<ProjectWorkspaceUpdateTable>
    columnValues,
    required _is.WhereExpressionBuilder<ProjectWorkspaceTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ProjectWorkspaceTable>? orderBy,
    _is.OrderByListBuilder<ProjectWorkspaceTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<ProjectWorkspace>(
      columnValues: columnValues(ProjectWorkspace.t.updateTable),
      where: where(ProjectWorkspace.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(ProjectWorkspace.t),
      orderByList: orderByList?.call(ProjectWorkspace.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [ProjectWorkspace]s in the list and returns the deleted rows.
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
  Future<List<ProjectWorkspace>> delete(
    _is.DatabaseSession session,
    List<ProjectWorkspace> rows, {
    _is.OrderByBuilder<ProjectWorkspaceTable>? orderBy,
    _is.OrderByListBuilder<ProjectWorkspaceTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<ProjectWorkspace>(
      rows,
      orderBy: orderBy?.call(ProjectWorkspace.t),
      orderByList: orderByList?.call(ProjectWorkspace.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [ProjectWorkspace].
  Future<ProjectWorkspace> deleteRow(
    _is.DatabaseSession session,
    ProjectWorkspace row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<ProjectWorkspace>(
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
  Future<List<ProjectWorkspace>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<ProjectWorkspaceTable> where,
    _is.OrderByBuilder<ProjectWorkspaceTable>? orderBy,
    _is.OrderByListBuilder<ProjectWorkspaceTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<ProjectWorkspace>(
      where: where(ProjectWorkspace.t),
      orderBy: orderBy?.call(ProjectWorkspace.t),
      orderByList: orderByList?.call(ProjectWorkspace.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ProjectWorkspaceTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<ProjectWorkspace>(
      where: where?.call(ProjectWorkspace.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [ProjectWorkspace] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<ProjectWorkspaceTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<ProjectWorkspace>(
      where: where(ProjectWorkspace.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
