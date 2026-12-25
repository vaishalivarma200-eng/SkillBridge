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
import '../roadmap/resource_type.dart' as _iuhwijs6;
import '../technology_intelligence/evidence_status.dart' as _ih073zdh;
import '../technology_intelligence/technology_domain.dart' as _ii6jorda;

abstract class LearningResource
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  LearningResource._({
    this.id,
    required this.authUserId,
    required this.title,
    required this.description,
    required this.resourceUrl,
    required this.normalizedResourceUrl,
    required this.resourceType,
    required this.technologyDomain,
    required this.sourceName,
    _ih073zdh.EvidenceStatus? verificationStatus,
    required this.createdAt,
    required this.updatedAt,
  }) : verificationStatus =
           verificationStatus ?? _ih073zdh.EvidenceStatus.sourceProvided;

  factory LearningResource({
    int? id,
    required String authUserId,
    required String title,
    required String description,
    required String resourceUrl,
    required String normalizedResourceUrl,
    required _iuhwijs6.ResourceType resourceType,
    required _ii6jorda.TechnologyDomain technologyDomain,
    required String sourceName,
    _ih073zdh.EvidenceStatus? verificationStatus,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _LearningResourceImpl;

  factory LearningResource.fromJson(Map<String, dynamic> jsonSerialization) {
    return LearningResource(
      id: jsonSerialization['id'] as int?,
      authUserId: jsonSerialization['authUserId'] as String,
      title: jsonSerialization['title'] as String,
      description: jsonSerialization['description'] as String,
      resourceUrl: jsonSerialization['resourceUrl'] as String,
      normalizedResourceUrl:
          jsonSerialization['normalizedResourceUrl'] as String,
      resourceType: _iuhwijs6.ResourceType.fromJson(
        (jsonSerialization['resourceType'] as String),
      ),
      technologyDomain: _ii6jorda.TechnologyDomain.fromJson(
        (jsonSerialization['technologyDomain'] as String),
      ),
      sourceName: jsonSerialization['sourceName'] as String,
      verificationStatus: jsonSerialization['verificationStatus'] == null
          ? null
          : _ih073zdh.EvidenceStatus.fromJson(
              (jsonSerialization['verificationStatus'] as String),
            ),
      createdAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
      updatedAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['updatedAt'],
      ),
    );
  }

  static final t = LearningResourceTable();

  static const db = LearningResourceRepository._();

  @override
  int? id;

  String authUserId;

  String title;

  String description;

  String resourceUrl;

  String normalizedResourceUrl;

  _iuhwijs6.ResourceType resourceType;

  _ii6jorda.TechnologyDomain technologyDomain;

  String sourceName;

  _ih073zdh.EvidenceStatus verificationStatus;

  DateTime createdAt;

  DateTime updatedAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [LearningResource]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  LearningResource copyWith({
    int? id,
    String? authUserId,
    String? title,
    String? description,
    String? resourceUrl,
    String? normalizedResourceUrl,
    _iuhwijs6.ResourceType? resourceType,
    _ii6jorda.TechnologyDomain? technologyDomain,
    String? sourceName,
    _ih073zdh.EvidenceStatus? verificationStatus,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'LearningResource',
      if (id != null) 'id': id,
      'authUserId': authUserId,
      'title': title,
      'description': description,
      'resourceUrl': resourceUrl,
      'normalizedResourceUrl': normalizedResourceUrl,
      'resourceType': resourceType.toJson(),
      'technologyDomain': technologyDomain.toJson(),
      'sourceName': sourceName,
      'verificationStatus': verificationStatus.toJson(),
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'LearningResource',
      if (id != null) 'id': id,
      'authUserId': authUserId,
      'title': title,
      'description': description,
      'resourceUrl': resourceUrl,
      'normalizedResourceUrl': normalizedResourceUrl,
      'resourceType': resourceType.toJson(),
      'technologyDomain': technologyDomain.toJson(),
      'sourceName': sourceName,
      'verificationStatus': verificationStatus.toJson(),
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  static LearningResourceInclude include() {
    return LearningResourceInclude._();
  }

  static LearningResourceIncludeList includeList({
    _is.WhereExpressionBuilder<LearningResourceTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<LearningResourceTable>? orderBy,
    _is.OrderByListBuilder<LearningResourceTable>? orderByList,
    LearningResourceInclude? include,
  }) {
    return LearningResourceIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(LearningResource.t),
      orderByList: orderByList?.call(LearningResource.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _LearningResourceImpl extends LearningResource {
  _LearningResourceImpl({
    int? id,
    required String authUserId,
    required String title,
    required String description,
    required String resourceUrl,
    required String normalizedResourceUrl,
    required _iuhwijs6.ResourceType resourceType,
    required _ii6jorda.TechnologyDomain technologyDomain,
    required String sourceName,
    _ih073zdh.EvidenceStatus? verificationStatus,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) : super._(
         id: id,
         authUserId: authUserId,
         title: title,
         description: description,
         resourceUrl: resourceUrl,
         normalizedResourceUrl: normalizedResourceUrl,
         resourceType: resourceType,
         technologyDomain: technologyDomain,
         sourceName: sourceName,
         verificationStatus: verificationStatus,
         createdAt: createdAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [LearningResource]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  LearningResource copyWith({
    Object? id = _Undefined,
    String? authUserId,
    String? title,
    String? description,
    String? resourceUrl,
    String? normalizedResourceUrl,
    _iuhwijs6.ResourceType? resourceType,
    _ii6jorda.TechnologyDomain? technologyDomain,
    String? sourceName,
    _ih073zdh.EvidenceStatus? verificationStatus,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return LearningResource(
      id: id is int? ? id : this.id,
      authUserId: authUserId ?? this.authUserId,
      title: title ?? this.title,
      description: description ?? this.description,
      resourceUrl: resourceUrl ?? this.resourceUrl,
      normalizedResourceUrl:
          normalizedResourceUrl ?? this.normalizedResourceUrl,
      resourceType: resourceType ?? this.resourceType,
      technologyDomain: technologyDomain ?? this.technologyDomain,
      sourceName: sourceName ?? this.sourceName,
      verificationStatus: verificationStatus ?? this.verificationStatus,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}

class LearningResourceUpdateTable
    extends _is.UpdateTable<LearningResourceTable> {
  LearningResourceUpdateTable(super.table);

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

  _is.ColumnValue<String, String> resourceUrl(String value) => _is.ColumnValue(
    table.resourceUrl,
    value,
  );

  _is.ColumnValue<String, String> normalizedResourceUrl(String value) =>
      _is.ColumnValue(
        table.normalizedResourceUrl,
        value,
      );

  _is.ColumnValue<_iuhwijs6.ResourceType, _iuhwijs6.ResourceType> resourceType(
    _iuhwijs6.ResourceType value,
  ) => _is.ColumnValue(
    table.resourceType,
    value,
  );

  _is.ColumnValue<_ii6jorda.TechnologyDomain, _ii6jorda.TechnologyDomain>
  technologyDomain(_ii6jorda.TechnologyDomain value) => _is.ColumnValue(
    table.technologyDomain,
    value,
  );

  _is.ColumnValue<String, String> sourceName(String value) => _is.ColumnValue(
    table.sourceName,
    value,
  );

  _is.ColumnValue<_ih073zdh.EvidenceStatus, _ih073zdh.EvidenceStatus>
  verificationStatus(_ih073zdh.EvidenceStatus value) => _is.ColumnValue(
    table.verificationStatus,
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

class LearningResourceTable extends _is.Table<int?> {
  LearningResourceTable({super.tableRelation})
    : super(tableName: 'learning_resource') {
    updateTable = LearningResourceUpdateTable(this);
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
    resourceUrl = _is.ColumnString(
      'resourceUrl',
      this,
    );
    normalizedResourceUrl = _is.ColumnString(
      'normalizedResourceUrl',
      this,
    );
    resourceType = _is.ColumnEnum(
      'resourceType',
      this,
      _is.EnumSerialization.byName,
    );
    technologyDomain = _is.ColumnEnum(
      'technologyDomain',
      this,
      _is.EnumSerialization.byName,
    );
    sourceName = _is.ColumnString(
      'sourceName',
      this,
    );
    verificationStatus = _is.ColumnEnum(
      'verificationStatus',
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

  late final LearningResourceUpdateTable updateTable;

  late final _is.ColumnString authUserId;

  late final _is.ColumnString title;

  late final _is.ColumnString description;

  late final _is.ColumnString resourceUrl;

  late final _is.ColumnString normalizedResourceUrl;

  late final _is.ColumnEnum<_iuhwijs6.ResourceType> resourceType;

  late final _is.ColumnEnum<_ii6jorda.TechnologyDomain> technologyDomain;

  late final _is.ColumnString sourceName;

  late final _is.ColumnEnum<_ih073zdh.EvidenceStatus> verificationStatus;

  late final _is.ColumnDateTime createdAt;

  late final _is.ColumnDateTime updatedAt;

  @override
  List<_is.Column> get columns => [
    id,
    authUserId,
    title,
    description,
    resourceUrl,
    normalizedResourceUrl,
    resourceType,
    technologyDomain,
    sourceName,
    verificationStatus,
    createdAt,
    updatedAt,
  ];
}

class LearningResourceInclude extends _is.IncludeObject {
  LearningResourceInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => LearningResource.t;
}

class LearningResourceIncludeList extends _is.IncludeList {
  LearningResourceIncludeList._({
    _is.WhereExpressionBuilder<LearningResourceTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(LearningResource.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => LearningResource.t;
}

class LearningResourceRepository {
  const LearningResourceRepository._();

  /// Returns a list of [LearningResource]s matching the given query parameters.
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
  Future<List<LearningResource>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<LearningResourceTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<LearningResourceTable>? orderBy,
    _is.OrderByListBuilder<LearningResourceTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<LearningResource>(
      where: where?.call(LearningResource.t),
      orderBy: orderBy?.call(LearningResource.t),
      orderByList: orderByList?.call(LearningResource.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [LearningResource]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `LearningResource.t`.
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
  _ida.Stream<List<LearningResource>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<LearningResourceTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<LearningResourceTable>? orderBy,
    _is.OrderByListBuilder<LearningResourceTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<LearningResource>(
      where: where?.call(LearningResource.t),
      orderBy: orderBy?.call(LearningResource.t),
      orderByList: orderByList?.call(LearningResource.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [LearningResource] matching the given query parameters.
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
  Future<LearningResource?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<LearningResourceTable>? where,
    int? offset,
    _is.OrderByBuilder<LearningResourceTable>? orderBy,
    _is.OrderByListBuilder<LearningResourceTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<LearningResource>(
      where: where?.call(LearningResource.t),
      orderBy: orderBy?.call(LearningResource.t),
      orderByList: orderByList?.call(LearningResource.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [LearningResource] by its [id] or null if no such row exists.
  Future<LearningResource?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<LearningResource>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [LearningResource]s in the list and returns the inserted rows.
  ///
  /// The returned [LearningResource]s will have their `id` fields set.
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
  Future<List<LearningResource>> insert(
    _is.DatabaseSession session,
    List<LearningResource> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<LearningResource>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [LearningResource] and returns the inserted row.
  ///
  /// The returned [LearningResource] will have its `id` field set.
  Future<LearningResource> insertRow(
    _is.DatabaseSession session,
    LearningResource row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<LearningResource>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [LearningResource]s in the list and returns the resulting rows.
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
  /// The returned [LearningResource]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<LearningResource>> upsert(
    _is.DatabaseSession session,
    List<LearningResource> rows, {
    required _is.ColumnSelections<LearningResourceTable> conflictColumns,
    _is.ColumnSelections<LearningResourceTable>? updateColumns,
    _is.WhereExpressionBuilder<LearningResourceTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<LearningResource>(
      rows,
      conflictColumns: conflictColumns(LearningResource.t),
      updateColumns: updateColumns?.call(LearningResource.t),
      updateWhere: updateWhere?.call(LearningResource.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [LearningResource] and returns the resulting row.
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
  /// The returned [LearningResource] will have its `id` field set.
  Future<LearningResource?> upsertRow(
    _is.DatabaseSession session,
    LearningResource row, {
    required _is.ColumnSelections<LearningResourceTable> conflictColumns,
    _is.ColumnSelections<LearningResourceTable>? updateColumns,
    _is.WhereExpressionBuilder<LearningResourceTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<LearningResource>(
      row,
      conflictColumns: conflictColumns(LearningResource.t),
      updateColumns: updateColumns?.call(LearningResource.t),
      updateWhere: updateWhere?.call(LearningResource.t),
      transaction: transaction,
    );
  }

  /// Updates all [LearningResource]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<LearningResource>> update(
    _is.DatabaseSession session,
    List<LearningResource> rows, {
    _is.ColumnSelections<LearningResourceTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<LearningResource>(
      rows,
      columns: columns?.call(LearningResource.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [LearningResource]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<LearningResource> updateRow(
    _is.DatabaseSession session,
    LearningResource row, {
    _is.ColumnSelections<LearningResourceTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<LearningResource>(
      row,
      columns: columns?.call(LearningResource.t),
      transaction: transaction,
    );
  }

  /// Updates a single [LearningResource] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<LearningResource?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<LearningResourceUpdateTable>
    columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<LearningResource>(
      id,
      columnValues: columnValues(LearningResource.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [LearningResource]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<LearningResource>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<LearningResourceUpdateTable>
    columnValues,
    required _is.WhereExpressionBuilder<LearningResourceTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<LearningResourceTable>? orderBy,
    _is.OrderByListBuilder<LearningResourceTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<LearningResource>(
      columnValues: columnValues(LearningResource.t.updateTable),
      where: where(LearningResource.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(LearningResource.t),
      orderByList: orderByList?.call(LearningResource.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [LearningResource]s in the list and returns the deleted rows.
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
  Future<List<LearningResource>> delete(
    _is.DatabaseSession session,
    List<LearningResource> rows, {
    _is.OrderByBuilder<LearningResourceTable>? orderBy,
    _is.OrderByListBuilder<LearningResourceTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<LearningResource>(
      rows,
      orderBy: orderBy?.call(LearningResource.t),
      orderByList: orderByList?.call(LearningResource.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [LearningResource].
  Future<LearningResource> deleteRow(
    _is.DatabaseSession session,
    LearningResource row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<LearningResource>(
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
  Future<List<LearningResource>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<LearningResourceTable> where,
    _is.OrderByBuilder<LearningResourceTable>? orderBy,
    _is.OrderByListBuilder<LearningResourceTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<LearningResource>(
      where: where(LearningResource.t),
      orderBy: orderBy?.call(LearningResource.t),
      orderByList: orderByList?.call(LearningResource.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<LearningResourceTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<LearningResource>(
      where: where?.call(LearningResource.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [LearningResource] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<LearningResourceTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<LearningResource>(
      where: where(LearningResource.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
