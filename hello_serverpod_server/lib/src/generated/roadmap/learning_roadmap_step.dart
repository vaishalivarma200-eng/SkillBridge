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
import '../roadmap/roadmap_step_status.dart' as _i6a1pvxp;

abstract class LearningRoadmapStep
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  LearningRoadmapStep._({
    this.id,
    required this.roadmapId,
    required this.authUserId,
    required this.title,
    required this.description,
    required this.learningObjective,
    this.rationale,
    required this.stepOrder,
    _i6a1pvxp.RoadmapStepStatus? status,
    this.relatedSkillName,
    this.estimatedDuration,
    this.completionEvidence,
    this.completedAt,
    required this.createdAt,
    required this.updatedAt,
  }) : status = status ?? _i6a1pvxp.RoadmapStepStatus.pending;

  factory LearningRoadmapStep({
    int? id,
    required int roadmapId,
    required String authUserId,
    required String title,
    required String description,
    required String learningObjective,
    String? rationale,
    required int stepOrder,
    _i6a1pvxp.RoadmapStepStatus? status,
    String? relatedSkillName,
    String? estimatedDuration,
    String? completionEvidence,
    DateTime? completedAt,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _LearningRoadmapStepImpl;

  factory LearningRoadmapStep.fromJson(Map<String, dynamic> jsonSerialization) {
    return LearningRoadmapStep(
      id: jsonSerialization['id'] as int?,
      roadmapId: jsonSerialization['roadmapId'] as int,
      authUserId: jsonSerialization['authUserId'] as String,
      title: jsonSerialization['title'] as String,
      description: jsonSerialization['description'] as String,
      learningObjective: jsonSerialization['learningObjective'] as String,
      rationale: jsonSerialization['rationale'] as String?,
      stepOrder: jsonSerialization['stepOrder'] as int,
      status: jsonSerialization['status'] == null
          ? null
          : _i6a1pvxp.RoadmapStepStatus.fromJson(
              (jsonSerialization['status'] as String),
            ),
      relatedSkillName: jsonSerialization['relatedSkillName'] as String?,
      estimatedDuration: jsonSerialization['estimatedDuration'] as String?,
      completionEvidence: jsonSerialization['completionEvidence'] as String?,
      completedAt: jsonSerialization['completedAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(
              jsonSerialization['completedAt'],
            ),
      createdAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
      updatedAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['updatedAt'],
      ),
    );
  }

  static final t = LearningRoadmapStepTable();

  static const db = LearningRoadmapStepRepository._();

  @override
  int? id;

  int roadmapId;

  String authUserId;

  String title;

  String description;

  String learningObjective;

  String? rationale;

  int stepOrder;

  _i6a1pvxp.RoadmapStepStatus status;

  String? relatedSkillName;

  String? estimatedDuration;

  String? completionEvidence;

  DateTime? completedAt;

  DateTime createdAt;

  DateTime updatedAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [LearningRoadmapStep]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  LearningRoadmapStep copyWith({
    int? id,
    int? roadmapId,
    String? authUserId,
    String? title,
    String? description,
    String? learningObjective,
    String? rationale,
    int? stepOrder,
    _i6a1pvxp.RoadmapStepStatus? status,
    String? relatedSkillName,
    String? estimatedDuration,
    String? completionEvidence,
    DateTime? completedAt = const _is.$UndefinedDateTime(),
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'LearningRoadmapStep',
      if (id != null) 'id': id,
      'roadmapId': roadmapId,
      'authUserId': authUserId,
      'title': title,
      'description': description,
      'learningObjective': learningObjective,
      if (rationale != null) 'rationale': rationale,
      'stepOrder': stepOrder,
      'status': status.toJson(),
      if (relatedSkillName != null) 'relatedSkillName': relatedSkillName,
      if (estimatedDuration != null) 'estimatedDuration': estimatedDuration,
      if (completionEvidence != null) 'completionEvidence': completionEvidence,
      if (completedAt != null) 'completedAt': completedAt?.toJson(),
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'LearningRoadmapStep',
      if (id != null) 'id': id,
      'roadmapId': roadmapId,
      'authUserId': authUserId,
      'title': title,
      'description': description,
      'learningObjective': learningObjective,
      if (rationale != null) 'rationale': rationale,
      'stepOrder': stepOrder,
      'status': status.toJson(),
      if (relatedSkillName != null) 'relatedSkillName': relatedSkillName,
      if (estimatedDuration != null) 'estimatedDuration': estimatedDuration,
      if (completionEvidence != null) 'completionEvidence': completionEvidence,
      if (completedAt != null) 'completedAt': completedAt?.toJson(),
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  static LearningRoadmapStepInclude include() {
    return LearningRoadmapStepInclude._();
  }

  static LearningRoadmapStepIncludeList includeList({
    _is.WhereExpressionBuilder<LearningRoadmapStepTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<LearningRoadmapStepTable>? orderBy,
    _is.OrderByListBuilder<LearningRoadmapStepTable>? orderByList,
    LearningRoadmapStepInclude? include,
  }) {
    return LearningRoadmapStepIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(LearningRoadmapStep.t),
      orderByList: orderByList?.call(LearningRoadmapStep.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _LearningRoadmapStepImpl extends LearningRoadmapStep {
  _LearningRoadmapStepImpl({
    int? id,
    required int roadmapId,
    required String authUserId,
    required String title,
    required String description,
    required String learningObjective,
    String? rationale,
    required int stepOrder,
    _i6a1pvxp.RoadmapStepStatus? status,
    String? relatedSkillName,
    String? estimatedDuration,
    String? completionEvidence,
    DateTime? completedAt,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) : super._(
         id: id,
         roadmapId: roadmapId,
         authUserId: authUserId,
         title: title,
         description: description,
         learningObjective: learningObjective,
         rationale: rationale,
         stepOrder: stepOrder,
         status: status,
         relatedSkillName: relatedSkillName,
         estimatedDuration: estimatedDuration,
         completionEvidence: completionEvidence,
         completedAt: completedAt,
         createdAt: createdAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [LearningRoadmapStep]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  LearningRoadmapStep copyWith({
    Object? id = _Undefined,
    int? roadmapId,
    String? authUserId,
    String? title,
    String? description,
    String? learningObjective,
    Object? rationale = _Undefined,
    int? stepOrder,
    _i6a1pvxp.RoadmapStepStatus? status,
    Object? relatedSkillName = _Undefined,
    Object? estimatedDuration = _Undefined,
    Object? completionEvidence = _Undefined,
    DateTime? completedAt = const _is.$UndefinedDateTime(),
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return LearningRoadmapStep(
      id: id is int? ? id : this.id,
      roadmapId: roadmapId ?? this.roadmapId,
      authUserId: authUserId ?? this.authUserId,
      title: title ?? this.title,
      description: description ?? this.description,
      learningObjective: learningObjective ?? this.learningObjective,
      rationale: rationale is String? ? rationale : this.rationale,
      stepOrder: stepOrder ?? this.stepOrder,
      status: status ?? this.status,
      relatedSkillName: relatedSkillName is String?
          ? relatedSkillName
          : this.relatedSkillName,
      estimatedDuration: estimatedDuration is String?
          ? estimatedDuration
          : this.estimatedDuration,
      completionEvidence: completionEvidence is String?
          ? completionEvidence
          : this.completionEvidence,
      completedAt: completedAt is _is.UndefinedSentinel
          ? this.completedAt
          : completedAt,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}

class LearningRoadmapStepUpdateTable
    extends _is.UpdateTable<LearningRoadmapStepTable> {
  LearningRoadmapStepUpdateTable(super.table);

  _is.ColumnValue<int, int> roadmapId(int value) => _is.ColumnValue(
    table.roadmapId,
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

  _is.ColumnValue<String, String> description(String value) => _is.ColumnValue(
    table.description,
    value,
  );

  _is.ColumnValue<String, String> learningObjective(String value) =>
      _is.ColumnValue(
        table.learningObjective,
        value,
      );

  _is.ColumnValue<String, String> rationale(String? value) => _is.ColumnValue(
    table.rationale,
    value,
  );

  _is.ColumnValue<int, int> stepOrder(int value) => _is.ColumnValue(
    table.stepOrder,
    value,
  );

  _is.ColumnValue<_i6a1pvxp.RoadmapStepStatus, _i6a1pvxp.RoadmapStepStatus>
  status(_i6a1pvxp.RoadmapStepStatus value) => _is.ColumnValue(
    table.status,
    value,
  );

  _is.ColumnValue<String, String> relatedSkillName(String? value) =>
      _is.ColumnValue(
        table.relatedSkillName,
        value,
      );

  _is.ColumnValue<String, String> estimatedDuration(String? value) =>
      _is.ColumnValue(
        table.estimatedDuration,
        value,
      );

  _is.ColumnValue<String, String> completionEvidence(String? value) =>
      _is.ColumnValue(
        table.completionEvidence,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> completedAt(DateTime? value) =>
      _is.ColumnValue(
        table.completedAt,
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

class LearningRoadmapStepTable extends _is.Table<int?> {
  LearningRoadmapStepTable({super.tableRelation})
    : super(tableName: 'learning_roadmap_step') {
    updateTable = LearningRoadmapStepUpdateTable(this);
    roadmapId = _is.ColumnInt(
      'roadmapId',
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
    description = _is.ColumnString(
      'description',
      this,
    );
    learningObjective = _is.ColumnString(
      'learningObjective',
      this,
    );
    rationale = _is.ColumnString(
      'rationale',
      this,
    );
    stepOrder = _is.ColumnInt(
      'stepOrder',
      this,
    );
    status = _is.ColumnEnum(
      'status',
      this,
      _is.EnumSerialization.byName,
      hasDefault: true,
    );
    relatedSkillName = _is.ColumnString(
      'relatedSkillName',
      this,
    );
    estimatedDuration = _is.ColumnString(
      'estimatedDuration',
      this,
    );
    completionEvidence = _is.ColumnString(
      'completionEvidence',
      this,
    );
    completedAt = _is.ColumnDateTime(
      'completedAt',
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

  late final LearningRoadmapStepUpdateTable updateTable;

  late final _is.ColumnInt roadmapId;

  late final _is.ColumnString authUserId;

  late final _is.ColumnString title;

  late final _is.ColumnString description;

  late final _is.ColumnString learningObjective;

  late final _is.ColumnString rationale;

  late final _is.ColumnInt stepOrder;

  late final _is.ColumnEnum<_i6a1pvxp.RoadmapStepStatus> status;

  late final _is.ColumnString relatedSkillName;

  late final _is.ColumnString estimatedDuration;

  late final _is.ColumnString completionEvidence;

  late final _is.ColumnDateTime completedAt;

  late final _is.ColumnDateTime createdAt;

  late final _is.ColumnDateTime updatedAt;

  @override
  List<_is.Column> get columns => [
    id,
    roadmapId,
    authUserId,
    title,
    description,
    learningObjective,
    rationale,
    stepOrder,
    status,
    relatedSkillName,
    estimatedDuration,
    completionEvidence,
    completedAt,
    createdAt,
    updatedAt,
  ];
}

class LearningRoadmapStepInclude extends _is.IncludeObject {
  LearningRoadmapStepInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => LearningRoadmapStep.t;
}

class LearningRoadmapStepIncludeList extends _is.IncludeList {
  LearningRoadmapStepIncludeList._({
    _is.WhereExpressionBuilder<LearningRoadmapStepTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(LearningRoadmapStep.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => LearningRoadmapStep.t;
}

class LearningRoadmapStepRepository {
  const LearningRoadmapStepRepository._();

  /// Returns a list of [LearningRoadmapStep]s matching the given query parameters.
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
  Future<List<LearningRoadmapStep>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<LearningRoadmapStepTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<LearningRoadmapStepTable>? orderBy,
    _is.OrderByListBuilder<LearningRoadmapStepTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<LearningRoadmapStep>(
      where: where?.call(LearningRoadmapStep.t),
      orderBy: orderBy?.call(LearningRoadmapStep.t),
      orderByList: orderByList?.call(LearningRoadmapStep.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [LearningRoadmapStep]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `LearningRoadmapStep.t`.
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
  _ida.Stream<List<LearningRoadmapStep>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<LearningRoadmapStepTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<LearningRoadmapStepTable>? orderBy,
    _is.OrderByListBuilder<LearningRoadmapStepTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<LearningRoadmapStep>(
      where: where?.call(LearningRoadmapStep.t),
      orderBy: orderBy?.call(LearningRoadmapStep.t),
      orderByList: orderByList?.call(LearningRoadmapStep.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [LearningRoadmapStep] matching the given query parameters.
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
  Future<LearningRoadmapStep?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<LearningRoadmapStepTable>? where,
    int? offset,
    _is.OrderByBuilder<LearningRoadmapStepTable>? orderBy,
    _is.OrderByListBuilder<LearningRoadmapStepTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<LearningRoadmapStep>(
      where: where?.call(LearningRoadmapStep.t),
      orderBy: orderBy?.call(LearningRoadmapStep.t),
      orderByList: orderByList?.call(LearningRoadmapStep.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [LearningRoadmapStep] by its [id] or null if no such row exists.
  Future<LearningRoadmapStep?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<LearningRoadmapStep>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [LearningRoadmapStep]s in the list and returns the inserted rows.
  ///
  /// The returned [LearningRoadmapStep]s will have their `id` fields set.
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
  Future<List<LearningRoadmapStep>> insert(
    _is.DatabaseSession session,
    List<LearningRoadmapStep> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<LearningRoadmapStep>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [LearningRoadmapStep] and returns the inserted row.
  ///
  /// The returned [LearningRoadmapStep] will have its `id` field set.
  Future<LearningRoadmapStep> insertRow(
    _is.DatabaseSession session,
    LearningRoadmapStep row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<LearningRoadmapStep>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [LearningRoadmapStep]s in the list and returns the resulting rows.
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
  /// The returned [LearningRoadmapStep]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<LearningRoadmapStep>> upsert(
    _is.DatabaseSession session,
    List<LearningRoadmapStep> rows, {
    required _is.ColumnSelections<LearningRoadmapStepTable> conflictColumns,
    _is.ColumnSelections<LearningRoadmapStepTable>? updateColumns,
    _is.WhereExpressionBuilder<LearningRoadmapStepTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<LearningRoadmapStep>(
      rows,
      conflictColumns: conflictColumns(LearningRoadmapStep.t),
      updateColumns: updateColumns?.call(LearningRoadmapStep.t),
      updateWhere: updateWhere?.call(LearningRoadmapStep.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [LearningRoadmapStep] and returns the resulting row.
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
  /// The returned [LearningRoadmapStep] will have its `id` field set.
  Future<LearningRoadmapStep?> upsertRow(
    _is.DatabaseSession session,
    LearningRoadmapStep row, {
    required _is.ColumnSelections<LearningRoadmapStepTable> conflictColumns,
    _is.ColumnSelections<LearningRoadmapStepTable>? updateColumns,
    _is.WhereExpressionBuilder<LearningRoadmapStepTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<LearningRoadmapStep>(
      row,
      conflictColumns: conflictColumns(LearningRoadmapStep.t),
      updateColumns: updateColumns?.call(LearningRoadmapStep.t),
      updateWhere: updateWhere?.call(LearningRoadmapStep.t),
      transaction: transaction,
    );
  }

  /// Updates all [LearningRoadmapStep]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<LearningRoadmapStep>> update(
    _is.DatabaseSession session,
    List<LearningRoadmapStep> rows, {
    _is.ColumnSelections<LearningRoadmapStepTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<LearningRoadmapStep>(
      rows,
      columns: columns?.call(LearningRoadmapStep.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [LearningRoadmapStep]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<LearningRoadmapStep> updateRow(
    _is.DatabaseSession session,
    LearningRoadmapStep row, {
    _is.ColumnSelections<LearningRoadmapStepTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<LearningRoadmapStep>(
      row,
      columns: columns?.call(LearningRoadmapStep.t),
      transaction: transaction,
    );
  }

  /// Updates a single [LearningRoadmapStep] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<LearningRoadmapStep?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<LearningRoadmapStepUpdateTable>
    columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<LearningRoadmapStep>(
      id,
      columnValues: columnValues(LearningRoadmapStep.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [LearningRoadmapStep]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<LearningRoadmapStep>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<LearningRoadmapStepUpdateTable>
    columnValues,
    required _is.WhereExpressionBuilder<LearningRoadmapStepTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<LearningRoadmapStepTable>? orderBy,
    _is.OrderByListBuilder<LearningRoadmapStepTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<LearningRoadmapStep>(
      columnValues: columnValues(LearningRoadmapStep.t.updateTable),
      where: where(LearningRoadmapStep.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(LearningRoadmapStep.t),
      orderByList: orderByList?.call(LearningRoadmapStep.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [LearningRoadmapStep]s in the list and returns the deleted rows.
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
  Future<List<LearningRoadmapStep>> delete(
    _is.DatabaseSession session,
    List<LearningRoadmapStep> rows, {
    _is.OrderByBuilder<LearningRoadmapStepTable>? orderBy,
    _is.OrderByListBuilder<LearningRoadmapStepTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<LearningRoadmapStep>(
      rows,
      orderBy: orderBy?.call(LearningRoadmapStep.t),
      orderByList: orderByList?.call(LearningRoadmapStep.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [LearningRoadmapStep].
  Future<LearningRoadmapStep> deleteRow(
    _is.DatabaseSession session,
    LearningRoadmapStep row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<LearningRoadmapStep>(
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
  Future<List<LearningRoadmapStep>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<LearningRoadmapStepTable> where,
    _is.OrderByBuilder<LearningRoadmapStepTable>? orderBy,
    _is.OrderByListBuilder<LearningRoadmapStepTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<LearningRoadmapStep>(
      where: where(LearningRoadmapStep.t),
      orderBy: orderBy?.call(LearningRoadmapStep.t),
      orderByList: orderByList?.call(LearningRoadmapStep.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<LearningRoadmapStepTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<LearningRoadmapStep>(
      where: where?.call(LearningRoadmapStep.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [LearningRoadmapStep] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<LearningRoadmapStepTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<LearningRoadmapStep>(
      where: where(LearningRoadmapStep.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
