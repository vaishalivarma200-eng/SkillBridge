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

abstract class DashboardInsight
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  DashboardInsight._({
    this.id,
    required this.authUserId,
    required this.provenance,
    required this.currentDirection,
    required this.recommendedNextAction,
    required this.technologyToExplore,
    required this.relevantOpportunities,
    required this.skillGaps,
    required this.roadmapPriority,
    required this.projectSuggestion,
    required this.upcomingDeadlines,
    required this.factsSummary,
    required this.unknownsSummary,
    required this.contentHash,
    required this.createdAt,
  });

  factory DashboardInsight({
    int? id,
    required String authUserId,
    required String provenance,
    required String currentDirection,
    required String recommendedNextAction,
    required String technologyToExplore,
    required String relevantOpportunities,
    required String skillGaps,
    required String roadmapPriority,
    required String projectSuggestion,
    required String upcomingDeadlines,
    required String factsSummary,
    required String unknownsSummary,
    required String contentHash,
    required DateTime createdAt,
  }) = _DashboardInsightImpl;

  factory DashboardInsight.fromJson(Map<String, dynamic> jsonSerialization) {
    return DashboardInsight(
      id: jsonSerialization['id'] as int?,
      authUserId: jsonSerialization['authUserId'] as String,
      provenance: jsonSerialization['provenance'] as String,
      currentDirection: jsonSerialization['currentDirection'] as String,
      recommendedNextAction:
          jsonSerialization['recommendedNextAction'] as String,
      technologyToExplore: jsonSerialization['technologyToExplore'] as String,
      relevantOpportunities:
          jsonSerialization['relevantOpportunities'] as String,
      skillGaps: jsonSerialization['skillGaps'] as String,
      roadmapPriority: jsonSerialization['roadmapPriority'] as String,
      projectSuggestion: jsonSerialization['projectSuggestion'] as String,
      upcomingDeadlines: jsonSerialization['upcomingDeadlines'] as String,
      factsSummary: jsonSerialization['factsSummary'] as String,
      unknownsSummary: jsonSerialization['unknownsSummary'] as String,
      contentHash: jsonSerialization['contentHash'] as String,
      createdAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
    );
  }

  static final t = DashboardInsightTable();

  static const db = DashboardInsightRepository._();

  @override
  int? id;

  String authUserId;

  String provenance;

  String currentDirection;

  String recommendedNextAction;

  String technologyToExplore;

  String relevantOpportunities;

  String skillGaps;

  String roadmapPriority;

  String projectSuggestion;

  String upcomingDeadlines;

  String factsSummary;

  String unknownsSummary;

  String contentHash;

  DateTime createdAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [DashboardInsight]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  DashboardInsight copyWith({
    int? id,
    String? authUserId,
    String? provenance,
    String? currentDirection,
    String? recommendedNextAction,
    String? technologyToExplore,
    String? relevantOpportunities,
    String? skillGaps,
    String? roadmapPriority,
    String? projectSuggestion,
    String? upcomingDeadlines,
    String? factsSummary,
    String? unknownsSummary,
    String? contentHash,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'DashboardInsight',
      if (id != null) 'id': id,
      'authUserId': authUserId,
      'provenance': provenance,
      'currentDirection': currentDirection,
      'recommendedNextAction': recommendedNextAction,
      'technologyToExplore': technologyToExplore,
      'relevantOpportunities': relevantOpportunities,
      'skillGaps': skillGaps,
      'roadmapPriority': roadmapPriority,
      'projectSuggestion': projectSuggestion,
      'upcomingDeadlines': upcomingDeadlines,
      'factsSummary': factsSummary,
      'unknownsSummary': unknownsSummary,
      'contentHash': contentHash,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'DashboardInsight',
      if (id != null) 'id': id,
      'authUserId': authUserId,
      'provenance': provenance,
      'currentDirection': currentDirection,
      'recommendedNextAction': recommendedNextAction,
      'technologyToExplore': technologyToExplore,
      'relevantOpportunities': relevantOpportunities,
      'skillGaps': skillGaps,
      'roadmapPriority': roadmapPriority,
      'projectSuggestion': projectSuggestion,
      'upcomingDeadlines': upcomingDeadlines,
      'factsSummary': factsSummary,
      'unknownsSummary': unknownsSummary,
      'contentHash': contentHash,
      'createdAt': createdAt.toJson(),
    };
  }

  static DashboardInsightInclude include() {
    return DashboardInsightInclude._();
  }

  static DashboardInsightIncludeList includeList({
    _is.WhereExpressionBuilder<DashboardInsightTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<DashboardInsightTable>? orderBy,
    _is.OrderByListBuilder<DashboardInsightTable>? orderByList,
    DashboardInsightInclude? include,
  }) {
    return DashboardInsightIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(DashboardInsight.t),
      orderByList: orderByList?.call(DashboardInsight.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _DashboardInsightImpl extends DashboardInsight {
  _DashboardInsightImpl({
    int? id,
    required String authUserId,
    required String provenance,
    required String currentDirection,
    required String recommendedNextAction,
    required String technologyToExplore,
    required String relevantOpportunities,
    required String skillGaps,
    required String roadmapPriority,
    required String projectSuggestion,
    required String upcomingDeadlines,
    required String factsSummary,
    required String unknownsSummary,
    required String contentHash,
    required DateTime createdAt,
  }) : super._(
         id: id,
         authUserId: authUserId,
         provenance: provenance,
         currentDirection: currentDirection,
         recommendedNextAction: recommendedNextAction,
         technologyToExplore: technologyToExplore,
         relevantOpportunities: relevantOpportunities,
         skillGaps: skillGaps,
         roadmapPriority: roadmapPriority,
         projectSuggestion: projectSuggestion,
         upcomingDeadlines: upcomingDeadlines,
         factsSummary: factsSummary,
         unknownsSummary: unknownsSummary,
         contentHash: contentHash,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [DashboardInsight]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  DashboardInsight copyWith({
    Object? id = _Undefined,
    String? authUserId,
    String? provenance,
    String? currentDirection,
    String? recommendedNextAction,
    String? technologyToExplore,
    String? relevantOpportunities,
    String? skillGaps,
    String? roadmapPriority,
    String? projectSuggestion,
    String? upcomingDeadlines,
    String? factsSummary,
    String? unknownsSummary,
    String? contentHash,
    DateTime? createdAt,
  }) {
    return DashboardInsight(
      id: id is int? ? id : this.id,
      authUserId: authUserId ?? this.authUserId,
      provenance: provenance ?? this.provenance,
      currentDirection: currentDirection ?? this.currentDirection,
      recommendedNextAction:
          recommendedNextAction ?? this.recommendedNextAction,
      technologyToExplore: technologyToExplore ?? this.technologyToExplore,
      relevantOpportunities:
          relevantOpportunities ?? this.relevantOpportunities,
      skillGaps: skillGaps ?? this.skillGaps,
      roadmapPriority: roadmapPriority ?? this.roadmapPriority,
      projectSuggestion: projectSuggestion ?? this.projectSuggestion,
      upcomingDeadlines: upcomingDeadlines ?? this.upcomingDeadlines,
      factsSummary: factsSummary ?? this.factsSummary,
      unknownsSummary: unknownsSummary ?? this.unknownsSummary,
      contentHash: contentHash ?? this.contentHash,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

class DashboardInsightUpdateTable
    extends _is.UpdateTable<DashboardInsightTable> {
  DashboardInsightUpdateTable(super.table);

  _is.ColumnValue<String, String> authUserId(String value) => _is.ColumnValue(
    table.authUserId,
    value,
  );

  _is.ColumnValue<String, String> provenance(String value) => _is.ColumnValue(
    table.provenance,
    value,
  );

  _is.ColumnValue<String, String> currentDirection(String value) =>
      _is.ColumnValue(
        table.currentDirection,
        value,
      );

  _is.ColumnValue<String, String> recommendedNextAction(String value) =>
      _is.ColumnValue(
        table.recommendedNextAction,
        value,
      );

  _is.ColumnValue<String, String> technologyToExplore(String value) =>
      _is.ColumnValue(
        table.technologyToExplore,
        value,
      );

  _is.ColumnValue<String, String> relevantOpportunities(String value) =>
      _is.ColumnValue(
        table.relevantOpportunities,
        value,
      );

  _is.ColumnValue<String, String> skillGaps(String value) => _is.ColumnValue(
    table.skillGaps,
    value,
  );

  _is.ColumnValue<String, String> roadmapPriority(String value) =>
      _is.ColumnValue(
        table.roadmapPriority,
        value,
      );

  _is.ColumnValue<String, String> projectSuggestion(String value) =>
      _is.ColumnValue(
        table.projectSuggestion,
        value,
      );

  _is.ColumnValue<String, String> upcomingDeadlines(String value) =>
      _is.ColumnValue(
        table.upcomingDeadlines,
        value,
      );

  _is.ColumnValue<String, String> factsSummary(String value) => _is.ColumnValue(
    table.factsSummary,
    value,
  );

  _is.ColumnValue<String, String> unknownsSummary(String value) =>
      _is.ColumnValue(
        table.unknownsSummary,
        value,
      );

  _is.ColumnValue<String, String> contentHash(String value) => _is.ColumnValue(
    table.contentHash,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _is.ColumnValue(
        table.createdAt,
        value,
      );
}

class DashboardInsightTable extends _is.Table<int?> {
  DashboardInsightTable({super.tableRelation})
    : super(tableName: 'dashboard_insight') {
    updateTable = DashboardInsightUpdateTable(this);
    authUserId = _is.ColumnString(
      'authUserId',
      this,
    );
    provenance = _is.ColumnString(
      'provenance',
      this,
    );
    currentDirection = _is.ColumnString(
      'currentDirection',
      this,
    );
    recommendedNextAction = _is.ColumnString(
      'recommendedNextAction',
      this,
    );
    technologyToExplore = _is.ColumnString(
      'technologyToExplore',
      this,
    );
    relevantOpportunities = _is.ColumnString(
      'relevantOpportunities',
      this,
    );
    skillGaps = _is.ColumnString(
      'skillGaps',
      this,
    );
    roadmapPriority = _is.ColumnString(
      'roadmapPriority',
      this,
    );
    projectSuggestion = _is.ColumnString(
      'projectSuggestion',
      this,
    );
    upcomingDeadlines = _is.ColumnString(
      'upcomingDeadlines',
      this,
    );
    factsSummary = _is.ColumnString(
      'factsSummary',
      this,
    );
    unknownsSummary = _is.ColumnString(
      'unknownsSummary',
      this,
    );
    contentHash = _is.ColumnString(
      'contentHash',
      this,
    );
    createdAt = _is.ColumnDateTime(
      'createdAt',
      this,
    );
  }

  late final DashboardInsightUpdateTable updateTable;

  late final _is.ColumnString authUserId;

  late final _is.ColumnString provenance;

  late final _is.ColumnString currentDirection;

  late final _is.ColumnString recommendedNextAction;

  late final _is.ColumnString technologyToExplore;

  late final _is.ColumnString relevantOpportunities;

  late final _is.ColumnString skillGaps;

  late final _is.ColumnString roadmapPriority;

  late final _is.ColumnString projectSuggestion;

  late final _is.ColumnString upcomingDeadlines;

  late final _is.ColumnString factsSummary;

  late final _is.ColumnString unknownsSummary;

  late final _is.ColumnString contentHash;

  late final _is.ColumnDateTime createdAt;

  @override
  List<_is.Column> get columns => [
    id,
    authUserId,
    provenance,
    currentDirection,
    recommendedNextAction,
    technologyToExplore,
    relevantOpportunities,
    skillGaps,
    roadmapPriority,
    projectSuggestion,
    upcomingDeadlines,
    factsSummary,
    unknownsSummary,
    contentHash,
    createdAt,
  ];
}

class DashboardInsightInclude extends _is.IncludeObject {
  DashboardInsightInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => DashboardInsight.t;
}

class DashboardInsightIncludeList extends _is.IncludeList {
  DashboardInsightIncludeList._({
    _is.WhereExpressionBuilder<DashboardInsightTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(DashboardInsight.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => DashboardInsight.t;
}

class DashboardInsightRepository {
  const DashboardInsightRepository._();

  /// Returns a list of [DashboardInsight]s matching the given query parameters.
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
  Future<List<DashboardInsight>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<DashboardInsightTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<DashboardInsightTable>? orderBy,
    _is.OrderByListBuilder<DashboardInsightTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<DashboardInsight>(
      where: where?.call(DashboardInsight.t),
      orderBy: orderBy?.call(DashboardInsight.t),
      orderByList: orderByList?.call(DashboardInsight.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [DashboardInsight]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `DashboardInsight.t`.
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
  _ida.Stream<List<DashboardInsight>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<DashboardInsightTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<DashboardInsightTable>? orderBy,
    _is.OrderByListBuilder<DashboardInsightTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<DashboardInsight>(
      where: where?.call(DashboardInsight.t),
      orderBy: orderBy?.call(DashboardInsight.t),
      orderByList: orderByList?.call(DashboardInsight.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [DashboardInsight] matching the given query parameters.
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
  Future<DashboardInsight?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<DashboardInsightTable>? where,
    int? offset,
    _is.OrderByBuilder<DashboardInsightTable>? orderBy,
    _is.OrderByListBuilder<DashboardInsightTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<DashboardInsight>(
      where: where?.call(DashboardInsight.t),
      orderBy: orderBy?.call(DashboardInsight.t),
      orderByList: orderByList?.call(DashboardInsight.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [DashboardInsight] by its [id] or null if no such row exists.
  Future<DashboardInsight?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<DashboardInsight>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [DashboardInsight]s in the list and returns the inserted rows.
  ///
  /// The returned [DashboardInsight]s will have their `id` fields set.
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
  Future<List<DashboardInsight>> insert(
    _is.DatabaseSession session,
    List<DashboardInsight> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<DashboardInsight>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [DashboardInsight] and returns the inserted row.
  ///
  /// The returned [DashboardInsight] will have its `id` field set.
  Future<DashboardInsight> insertRow(
    _is.DatabaseSession session,
    DashboardInsight row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<DashboardInsight>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [DashboardInsight]s in the list and returns the resulting rows.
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
  /// The returned [DashboardInsight]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<DashboardInsight>> upsert(
    _is.DatabaseSession session,
    List<DashboardInsight> rows, {
    required _is.ColumnSelections<DashboardInsightTable> conflictColumns,
    _is.ColumnSelections<DashboardInsightTable>? updateColumns,
    _is.WhereExpressionBuilder<DashboardInsightTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<DashboardInsight>(
      rows,
      conflictColumns: conflictColumns(DashboardInsight.t),
      updateColumns: updateColumns?.call(DashboardInsight.t),
      updateWhere: updateWhere?.call(DashboardInsight.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [DashboardInsight] and returns the resulting row.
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
  /// The returned [DashboardInsight] will have its `id` field set.
  Future<DashboardInsight?> upsertRow(
    _is.DatabaseSession session,
    DashboardInsight row, {
    required _is.ColumnSelections<DashboardInsightTable> conflictColumns,
    _is.ColumnSelections<DashboardInsightTable>? updateColumns,
    _is.WhereExpressionBuilder<DashboardInsightTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<DashboardInsight>(
      row,
      conflictColumns: conflictColumns(DashboardInsight.t),
      updateColumns: updateColumns?.call(DashboardInsight.t),
      updateWhere: updateWhere?.call(DashboardInsight.t),
      transaction: transaction,
    );
  }

  /// Updates all [DashboardInsight]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<DashboardInsight>> update(
    _is.DatabaseSession session,
    List<DashboardInsight> rows, {
    _is.ColumnSelections<DashboardInsightTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<DashboardInsight>(
      rows,
      columns: columns?.call(DashboardInsight.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [DashboardInsight]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<DashboardInsight> updateRow(
    _is.DatabaseSession session,
    DashboardInsight row, {
    _is.ColumnSelections<DashboardInsightTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<DashboardInsight>(
      row,
      columns: columns?.call(DashboardInsight.t),
      transaction: transaction,
    );
  }

  /// Updates a single [DashboardInsight] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<DashboardInsight?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<DashboardInsightUpdateTable>
    columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<DashboardInsight>(
      id,
      columnValues: columnValues(DashboardInsight.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [DashboardInsight]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<DashboardInsight>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<DashboardInsightUpdateTable>
    columnValues,
    required _is.WhereExpressionBuilder<DashboardInsightTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<DashboardInsightTable>? orderBy,
    _is.OrderByListBuilder<DashboardInsightTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<DashboardInsight>(
      columnValues: columnValues(DashboardInsight.t.updateTable),
      where: where(DashboardInsight.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(DashboardInsight.t),
      orderByList: orderByList?.call(DashboardInsight.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [DashboardInsight]s in the list and returns the deleted rows.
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
  Future<List<DashboardInsight>> delete(
    _is.DatabaseSession session,
    List<DashboardInsight> rows, {
    _is.OrderByBuilder<DashboardInsightTable>? orderBy,
    _is.OrderByListBuilder<DashboardInsightTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<DashboardInsight>(
      rows,
      orderBy: orderBy?.call(DashboardInsight.t),
      orderByList: orderByList?.call(DashboardInsight.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [DashboardInsight].
  Future<DashboardInsight> deleteRow(
    _is.DatabaseSession session,
    DashboardInsight row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<DashboardInsight>(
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
  Future<List<DashboardInsight>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<DashboardInsightTable> where,
    _is.OrderByBuilder<DashboardInsightTable>? orderBy,
    _is.OrderByListBuilder<DashboardInsightTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<DashboardInsight>(
      where: where(DashboardInsight.t),
      orderBy: orderBy?.call(DashboardInsight.t),
      orderByList: orderByList?.call(DashboardInsight.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<DashboardInsightTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<DashboardInsight>(
      where: where?.call(DashboardInsight.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [DashboardInsight] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<DashboardInsightTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<DashboardInsight>(
      where: where(DashboardInsight.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
