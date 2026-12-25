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
import '../guidance/recommendation_priority.dart' as _i18pwu11;
import '../guidance/recommendation_status.dart' as _i9jahmus;
import '../guidance/recommendation_type.dart' as _iob7eclm;

abstract class GuidanceRecommendation
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  GuidanceRecommendation._({
    this.id,
    required this.authUserId,
    required this.title,
    required this.explanation,
    required this.recommendationType,
    this.relatedTechnologyUpdateId,
    this.relatedLearningGoalId,
    required this.suggestedAction,
    required this.priority,
    _i9jahmus.RecommendationStatus? status,
    required this.dedupKey,
    required this.createdAt,
    required this.updatedAt,
  }) : status = status ?? _i9jahmus.RecommendationStatus.suggested;

  factory GuidanceRecommendation({
    int? id,
    required String authUserId,
    required String title,
    required String explanation,
    required _iob7eclm.RecommendationType recommendationType,
    int? relatedTechnologyUpdateId,
    int? relatedLearningGoalId,
    required String suggestedAction,
    required _i18pwu11.RecommendationPriority priority,
    _i9jahmus.RecommendationStatus? status,
    required String dedupKey,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _GuidanceRecommendationImpl;

  factory GuidanceRecommendation.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return GuidanceRecommendation(
      id: jsonSerialization['id'] as int?,
      authUserId: jsonSerialization['authUserId'] as String,
      title: jsonSerialization['title'] as String,
      explanation: jsonSerialization['explanation'] as String,
      recommendationType: _iob7eclm.RecommendationType.fromJson(
        (jsonSerialization['recommendationType'] as String),
      ),
      relatedTechnologyUpdateId:
          jsonSerialization['relatedTechnologyUpdateId'] as int?,
      relatedLearningGoalId: jsonSerialization['relatedLearningGoalId'] as int?,
      suggestedAction: jsonSerialization['suggestedAction'] as String,
      priority: _i18pwu11.RecommendationPriority.fromJson(
        (jsonSerialization['priority'] as String),
      ),
      status: jsonSerialization['status'] == null
          ? null
          : _i9jahmus.RecommendationStatus.fromJson(
              (jsonSerialization['status'] as String),
            ),
      dedupKey: jsonSerialization['dedupKey'] as String,
      createdAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
      updatedAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['updatedAt'],
      ),
    );
  }

  static final t = GuidanceRecommendationTable();

  static const db = GuidanceRecommendationRepository._();

  @override
  int? id;

  String authUserId;

  String title;

  String explanation;

  _iob7eclm.RecommendationType recommendationType;

  int? relatedTechnologyUpdateId;

  int? relatedLearningGoalId;

  String suggestedAction;

  _i18pwu11.RecommendationPriority priority;

  _i9jahmus.RecommendationStatus status;

  String dedupKey;

  DateTime createdAt;

  DateTime updatedAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [GuidanceRecommendation]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  GuidanceRecommendation copyWith({
    int? id,
    String? authUserId,
    String? title,
    String? explanation,
    _iob7eclm.RecommendationType? recommendationType,
    int? relatedTechnologyUpdateId,
    int? relatedLearningGoalId,
    String? suggestedAction,
    _i18pwu11.RecommendationPriority? priority,
    _i9jahmus.RecommendationStatus? status,
    String? dedupKey,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'GuidanceRecommendation',
      if (id != null) 'id': id,
      'authUserId': authUserId,
      'title': title,
      'explanation': explanation,
      'recommendationType': recommendationType.toJson(),
      if (relatedTechnologyUpdateId != null)
        'relatedTechnologyUpdateId': relatedTechnologyUpdateId,
      if (relatedLearningGoalId != null)
        'relatedLearningGoalId': relatedLearningGoalId,
      'suggestedAction': suggestedAction,
      'priority': priority.toJson(),
      'status': status.toJson(),
      'dedupKey': dedupKey,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'GuidanceRecommendation',
      if (id != null) 'id': id,
      'authUserId': authUserId,
      'title': title,
      'explanation': explanation,
      'recommendationType': recommendationType.toJson(),
      if (relatedTechnologyUpdateId != null)
        'relatedTechnologyUpdateId': relatedTechnologyUpdateId,
      if (relatedLearningGoalId != null)
        'relatedLearningGoalId': relatedLearningGoalId,
      'suggestedAction': suggestedAction,
      'priority': priority.toJson(),
      'status': status.toJson(),
      'dedupKey': dedupKey,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  static GuidanceRecommendationInclude include() {
    return GuidanceRecommendationInclude._();
  }

  static GuidanceRecommendationIncludeList includeList({
    _is.WhereExpressionBuilder<GuidanceRecommendationTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<GuidanceRecommendationTable>? orderBy,
    _is.OrderByListBuilder<GuidanceRecommendationTable>? orderByList,
    GuidanceRecommendationInclude? include,
  }) {
    return GuidanceRecommendationIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(GuidanceRecommendation.t),
      orderByList: orderByList?.call(GuidanceRecommendation.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _GuidanceRecommendationImpl extends GuidanceRecommendation {
  _GuidanceRecommendationImpl({
    int? id,
    required String authUserId,
    required String title,
    required String explanation,
    required _iob7eclm.RecommendationType recommendationType,
    int? relatedTechnologyUpdateId,
    int? relatedLearningGoalId,
    required String suggestedAction,
    required _i18pwu11.RecommendationPriority priority,
    _i9jahmus.RecommendationStatus? status,
    required String dedupKey,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) : super._(
         id: id,
         authUserId: authUserId,
         title: title,
         explanation: explanation,
         recommendationType: recommendationType,
         relatedTechnologyUpdateId: relatedTechnologyUpdateId,
         relatedLearningGoalId: relatedLearningGoalId,
         suggestedAction: suggestedAction,
         priority: priority,
         status: status,
         dedupKey: dedupKey,
         createdAt: createdAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [GuidanceRecommendation]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  GuidanceRecommendation copyWith({
    Object? id = _Undefined,
    String? authUserId,
    String? title,
    String? explanation,
    _iob7eclm.RecommendationType? recommendationType,
    Object? relatedTechnologyUpdateId = _Undefined,
    Object? relatedLearningGoalId = _Undefined,
    String? suggestedAction,
    _i18pwu11.RecommendationPriority? priority,
    _i9jahmus.RecommendationStatus? status,
    String? dedupKey,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return GuidanceRecommendation(
      id: id is int? ? id : this.id,
      authUserId: authUserId ?? this.authUserId,
      title: title ?? this.title,
      explanation: explanation ?? this.explanation,
      recommendationType: recommendationType ?? this.recommendationType,
      relatedTechnologyUpdateId: relatedTechnologyUpdateId is int?
          ? relatedTechnologyUpdateId
          : this.relatedTechnologyUpdateId,
      relatedLearningGoalId: relatedLearningGoalId is int?
          ? relatedLearningGoalId
          : this.relatedLearningGoalId,
      suggestedAction: suggestedAction ?? this.suggestedAction,
      priority: priority ?? this.priority,
      status: status ?? this.status,
      dedupKey: dedupKey ?? this.dedupKey,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}

class GuidanceRecommendationUpdateTable
    extends _is.UpdateTable<GuidanceRecommendationTable> {
  GuidanceRecommendationUpdateTable(super.table);

  _is.ColumnValue<String, String> authUserId(String value) => _is.ColumnValue(
    table.authUserId,
    value,
  );

  _is.ColumnValue<String, String> title(String value) => _is.ColumnValue(
    table.title,
    value,
  );

  _is.ColumnValue<String, String> explanation(String value) => _is.ColumnValue(
    table.explanation,
    value,
  );

  _is.ColumnValue<_iob7eclm.RecommendationType, _iob7eclm.RecommendationType>
  recommendationType(_iob7eclm.RecommendationType value) => _is.ColumnValue(
    table.recommendationType,
    value,
  );

  _is.ColumnValue<int, int> relatedTechnologyUpdateId(int? value) =>
      _is.ColumnValue(
        table.relatedTechnologyUpdateId,
        value,
      );

  _is.ColumnValue<int, int> relatedLearningGoalId(int? value) =>
      _is.ColumnValue(
        table.relatedLearningGoalId,
        value,
      );

  _is.ColumnValue<String, String> suggestedAction(String value) =>
      _is.ColumnValue(
        table.suggestedAction,
        value,
      );

  _is.ColumnValue<
    _i18pwu11.RecommendationPriority,
    _i18pwu11.RecommendationPriority
  >
  priority(_i18pwu11.RecommendationPriority value) => _is.ColumnValue(
    table.priority,
    value,
  );

  _is.ColumnValue<
    _i9jahmus.RecommendationStatus,
    _i9jahmus.RecommendationStatus
  >
  status(_i9jahmus.RecommendationStatus value) => _is.ColumnValue(
    table.status,
    value,
  );

  _is.ColumnValue<String, String> dedupKey(String value) => _is.ColumnValue(
    table.dedupKey,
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

class GuidanceRecommendationTable extends _is.Table<int?> {
  GuidanceRecommendationTable({super.tableRelation})
    : super(tableName: 'guidance_recommendation') {
    updateTable = GuidanceRecommendationUpdateTable(this);
    authUserId = _is.ColumnString(
      'authUserId',
      this,
    );
    title = _is.ColumnString(
      'title',
      this,
    );
    explanation = _is.ColumnString(
      'explanation',
      this,
    );
    recommendationType = _is.ColumnEnum(
      'recommendationType',
      this,
      _is.EnumSerialization.byName,
    );
    relatedTechnologyUpdateId = _is.ColumnInt(
      'relatedTechnologyUpdateId',
      this,
    );
    relatedLearningGoalId = _is.ColumnInt(
      'relatedLearningGoalId',
      this,
    );
    suggestedAction = _is.ColumnString(
      'suggestedAction',
      this,
    );
    priority = _is.ColumnEnum(
      'priority',
      this,
      _is.EnumSerialization.byName,
    );
    status = _is.ColumnEnum(
      'status',
      this,
      _is.EnumSerialization.byName,
      hasDefault: true,
    );
    dedupKey = _is.ColumnString(
      'dedupKey',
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

  late final GuidanceRecommendationUpdateTable updateTable;

  late final _is.ColumnString authUserId;

  late final _is.ColumnString title;

  late final _is.ColumnString explanation;

  late final _is.ColumnEnum<_iob7eclm.RecommendationType> recommendationType;

  late final _is.ColumnInt relatedTechnologyUpdateId;

  late final _is.ColumnInt relatedLearningGoalId;

  late final _is.ColumnString suggestedAction;

  late final _is.ColumnEnum<_i18pwu11.RecommendationPriority> priority;

  late final _is.ColumnEnum<_i9jahmus.RecommendationStatus> status;

  late final _is.ColumnString dedupKey;

  late final _is.ColumnDateTime createdAt;

  late final _is.ColumnDateTime updatedAt;

  @override
  List<_is.Column> get columns => [
    id,
    authUserId,
    title,
    explanation,
    recommendationType,
    relatedTechnologyUpdateId,
    relatedLearningGoalId,
    suggestedAction,
    priority,
    status,
    dedupKey,
    createdAt,
    updatedAt,
  ];
}

class GuidanceRecommendationInclude extends _is.IncludeObject {
  GuidanceRecommendationInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => GuidanceRecommendation.t;
}

class GuidanceRecommendationIncludeList extends _is.IncludeList {
  GuidanceRecommendationIncludeList._({
    _is.WhereExpressionBuilder<GuidanceRecommendationTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(GuidanceRecommendation.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => GuidanceRecommendation.t;
}

class GuidanceRecommendationRepository {
  const GuidanceRecommendationRepository._();

  /// Returns a list of [GuidanceRecommendation]s matching the given query parameters.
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
  Future<List<GuidanceRecommendation>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<GuidanceRecommendationTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<GuidanceRecommendationTable>? orderBy,
    _is.OrderByListBuilder<GuidanceRecommendationTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<GuidanceRecommendation>(
      where: where?.call(GuidanceRecommendation.t),
      orderBy: orderBy?.call(GuidanceRecommendation.t),
      orderByList: orderByList?.call(GuidanceRecommendation.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [GuidanceRecommendation]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `GuidanceRecommendation.t`.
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
  _ida.Stream<List<GuidanceRecommendation>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<GuidanceRecommendationTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<GuidanceRecommendationTable>? orderBy,
    _is.OrderByListBuilder<GuidanceRecommendationTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<GuidanceRecommendation>(
      where: where?.call(GuidanceRecommendation.t),
      orderBy: orderBy?.call(GuidanceRecommendation.t),
      orderByList: orderByList?.call(GuidanceRecommendation.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [GuidanceRecommendation] matching the given query parameters.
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
  Future<GuidanceRecommendation?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<GuidanceRecommendationTable>? where,
    int? offset,
    _is.OrderByBuilder<GuidanceRecommendationTable>? orderBy,
    _is.OrderByListBuilder<GuidanceRecommendationTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<GuidanceRecommendation>(
      where: where?.call(GuidanceRecommendation.t),
      orderBy: orderBy?.call(GuidanceRecommendation.t),
      orderByList: orderByList?.call(GuidanceRecommendation.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [GuidanceRecommendation] by its [id] or null if no such row exists.
  Future<GuidanceRecommendation?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<GuidanceRecommendation>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [GuidanceRecommendation]s in the list and returns the inserted rows.
  ///
  /// The returned [GuidanceRecommendation]s will have their `id` fields set.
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
  Future<List<GuidanceRecommendation>> insert(
    _is.DatabaseSession session,
    List<GuidanceRecommendation> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<GuidanceRecommendation>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [GuidanceRecommendation] and returns the inserted row.
  ///
  /// The returned [GuidanceRecommendation] will have its `id` field set.
  Future<GuidanceRecommendation> insertRow(
    _is.DatabaseSession session,
    GuidanceRecommendation row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<GuidanceRecommendation>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [GuidanceRecommendation]s in the list and returns the resulting rows.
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
  /// The returned [GuidanceRecommendation]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<GuidanceRecommendation>> upsert(
    _is.DatabaseSession session,
    List<GuidanceRecommendation> rows, {
    required _is.ColumnSelections<GuidanceRecommendationTable> conflictColumns,
    _is.ColumnSelections<GuidanceRecommendationTable>? updateColumns,
    _is.WhereExpressionBuilder<GuidanceRecommendationTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<GuidanceRecommendation>(
      rows,
      conflictColumns: conflictColumns(GuidanceRecommendation.t),
      updateColumns: updateColumns?.call(GuidanceRecommendation.t),
      updateWhere: updateWhere?.call(GuidanceRecommendation.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [GuidanceRecommendation] and returns the resulting row.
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
  /// The returned [GuidanceRecommendation] will have its `id` field set.
  Future<GuidanceRecommendation?> upsertRow(
    _is.DatabaseSession session,
    GuidanceRecommendation row, {
    required _is.ColumnSelections<GuidanceRecommendationTable> conflictColumns,
    _is.ColumnSelections<GuidanceRecommendationTable>? updateColumns,
    _is.WhereExpressionBuilder<GuidanceRecommendationTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<GuidanceRecommendation>(
      row,
      conflictColumns: conflictColumns(GuidanceRecommendation.t),
      updateColumns: updateColumns?.call(GuidanceRecommendation.t),
      updateWhere: updateWhere?.call(GuidanceRecommendation.t),
      transaction: transaction,
    );
  }

  /// Updates all [GuidanceRecommendation]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<GuidanceRecommendation>> update(
    _is.DatabaseSession session,
    List<GuidanceRecommendation> rows, {
    _is.ColumnSelections<GuidanceRecommendationTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<GuidanceRecommendation>(
      rows,
      columns: columns?.call(GuidanceRecommendation.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [GuidanceRecommendation]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<GuidanceRecommendation> updateRow(
    _is.DatabaseSession session,
    GuidanceRecommendation row, {
    _is.ColumnSelections<GuidanceRecommendationTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<GuidanceRecommendation>(
      row,
      columns: columns?.call(GuidanceRecommendation.t),
      transaction: transaction,
    );
  }

  /// Updates a single [GuidanceRecommendation] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<GuidanceRecommendation?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<GuidanceRecommendationUpdateTable>
    columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<GuidanceRecommendation>(
      id,
      columnValues: columnValues(GuidanceRecommendation.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [GuidanceRecommendation]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<GuidanceRecommendation>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<GuidanceRecommendationUpdateTable>
    columnValues,
    required _is.WhereExpressionBuilder<GuidanceRecommendationTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<GuidanceRecommendationTable>? orderBy,
    _is.OrderByListBuilder<GuidanceRecommendationTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<GuidanceRecommendation>(
      columnValues: columnValues(GuidanceRecommendation.t.updateTable),
      where: where(GuidanceRecommendation.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(GuidanceRecommendation.t),
      orderByList: orderByList?.call(GuidanceRecommendation.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [GuidanceRecommendation]s in the list and returns the deleted rows.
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
  Future<List<GuidanceRecommendation>> delete(
    _is.DatabaseSession session,
    List<GuidanceRecommendation> rows, {
    _is.OrderByBuilder<GuidanceRecommendationTable>? orderBy,
    _is.OrderByListBuilder<GuidanceRecommendationTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<GuidanceRecommendation>(
      rows,
      orderBy: orderBy?.call(GuidanceRecommendation.t),
      orderByList: orderByList?.call(GuidanceRecommendation.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [GuidanceRecommendation].
  Future<GuidanceRecommendation> deleteRow(
    _is.DatabaseSession session,
    GuidanceRecommendation row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<GuidanceRecommendation>(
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
  Future<List<GuidanceRecommendation>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<GuidanceRecommendationTable> where,
    _is.OrderByBuilder<GuidanceRecommendationTable>? orderBy,
    _is.OrderByListBuilder<GuidanceRecommendationTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<GuidanceRecommendation>(
      where: where(GuidanceRecommendation.t),
      orderBy: orderBy?.call(GuidanceRecommendation.t),
      orderByList: orderByList?.call(GuidanceRecommendation.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<GuidanceRecommendationTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<GuidanceRecommendation>(
      where: where?.call(GuidanceRecommendation.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [GuidanceRecommendation] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<GuidanceRecommendationTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<GuidanceRecommendation>(
      where: where(GuidanceRecommendation.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
