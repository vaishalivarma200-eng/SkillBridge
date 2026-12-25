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
import '../technology_intelligence/evidence_status.dart' as _ih073zdh;
import '../technology_intelligence/technology_domain.dart' as _ii6jorda;

abstract class TechnologyUpdate
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  TechnologyUpdate._({
    this.id,
    required this.authUserId,
    required this.title,
    required this.summary,
    required this.content,
    required this.sourceName,
    required this.sourceUrl,
    required this.normalizedSourceUrl,
    this.publishedAt,
    required this.discoveredAt,
    required this.technologyDomain,
    required this.tags,
    this.relevanceDescription,
    _ih073zdh.EvidenceStatus? evidenceStatus,
    required this.createdAt,
    required this.updatedAt,
  }) : evidenceStatus =
           evidenceStatus ?? _ih073zdh.EvidenceStatus.sourceProvided;

  factory TechnologyUpdate({
    int? id,
    required String authUserId,
    required String title,
    required String summary,
    required String content,
    required String sourceName,
    required String sourceUrl,
    required String normalizedSourceUrl,
    DateTime? publishedAt,
    required DateTime discoveredAt,
    required _ii6jorda.TechnologyDomain technologyDomain,
    required List<String> tags,
    String? relevanceDescription,
    _ih073zdh.EvidenceStatus? evidenceStatus,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _TechnologyUpdateImpl;

  factory TechnologyUpdate.fromJson(Map<String, dynamic> jsonSerialization) {
    return TechnologyUpdate(
      id: jsonSerialization['id'] as int?,
      authUserId: jsonSerialization['authUserId'] as String,
      title: jsonSerialization['title'] as String,
      summary: jsonSerialization['summary'] as String,
      content: jsonSerialization['content'] as String,
      sourceName: jsonSerialization['sourceName'] as String,
      sourceUrl: jsonSerialization['sourceUrl'] as String,
      normalizedSourceUrl: jsonSerialization['normalizedSourceUrl'] as String,
      publishedAt: jsonSerialization['publishedAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(
              jsonSerialization['publishedAt'],
            ),
      discoveredAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['discoveredAt'],
      ),
      technologyDomain: _ii6jorda.TechnologyDomain.fromJson(
        (jsonSerialization['technologyDomain'] as String),
      ),
      tags: _ihk6okpt.Protocol().deserialize<List<String>>(
        jsonSerialization['tags'],
      ),
      relevanceDescription:
          jsonSerialization['relevanceDescription'] as String?,
      evidenceStatus: jsonSerialization['evidenceStatus'] == null
          ? null
          : _ih073zdh.EvidenceStatus.fromJson(
              (jsonSerialization['evidenceStatus'] as String),
            ),
      createdAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
      updatedAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['updatedAt'],
      ),
    );
  }

  static final t = TechnologyUpdateTable();

  static const db = TechnologyUpdateRepository._();

  @override
  int? id;

  String authUserId;

  String title;

  String summary;

  String content;

  String sourceName;

  String sourceUrl;

  String normalizedSourceUrl;

  DateTime? publishedAt;

  DateTime discoveredAt;

  _ii6jorda.TechnologyDomain technologyDomain;

  List<String> tags;

  String? relevanceDescription;

  _ih073zdh.EvidenceStatus evidenceStatus;

  DateTime createdAt;

  DateTime updatedAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [TechnologyUpdate]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  TechnologyUpdate copyWith({
    int? id,
    String? authUserId,
    String? title,
    String? summary,
    String? content,
    String? sourceName,
    String? sourceUrl,
    String? normalizedSourceUrl,
    DateTime? publishedAt = const _is.$UndefinedDateTime(),
    DateTime? discoveredAt,
    _ii6jorda.TechnologyDomain? technologyDomain,
    List<String>? tags,
    String? relevanceDescription,
    _ih073zdh.EvidenceStatus? evidenceStatus,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'TechnologyUpdate',
      if (id != null) 'id': id,
      'authUserId': authUserId,
      'title': title,
      'summary': summary,
      'content': content,
      'sourceName': sourceName,
      'sourceUrl': sourceUrl,
      'normalizedSourceUrl': normalizedSourceUrl,
      if (publishedAt != null) 'publishedAt': publishedAt?.toJson(),
      'discoveredAt': discoveredAt.toJson(),
      'technologyDomain': technologyDomain.toJson(),
      'tags': tags.toJson(),
      if (relevanceDescription != null)
        'relevanceDescription': relevanceDescription,
      'evidenceStatus': evidenceStatus.toJson(),
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'TechnologyUpdate',
      if (id != null) 'id': id,
      'authUserId': authUserId,
      'title': title,
      'summary': summary,
      'content': content,
      'sourceName': sourceName,
      'sourceUrl': sourceUrl,
      'normalizedSourceUrl': normalizedSourceUrl,
      if (publishedAt != null) 'publishedAt': publishedAt?.toJson(),
      'discoveredAt': discoveredAt.toJson(),
      'technologyDomain': technologyDomain.toJson(),
      'tags': tags.toJson(),
      if (relevanceDescription != null)
        'relevanceDescription': relevanceDescription,
      'evidenceStatus': evidenceStatus.toJson(),
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  static TechnologyUpdateInclude include() {
    return TechnologyUpdateInclude._();
  }

  static TechnologyUpdateIncludeList includeList({
    _is.WhereExpressionBuilder<TechnologyUpdateTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<TechnologyUpdateTable>? orderBy,
    _is.OrderByListBuilder<TechnologyUpdateTable>? orderByList,
    TechnologyUpdateInclude? include,
  }) {
    return TechnologyUpdateIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(TechnologyUpdate.t),
      orderByList: orderByList?.call(TechnologyUpdate.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _TechnologyUpdateImpl extends TechnologyUpdate {
  _TechnologyUpdateImpl({
    int? id,
    required String authUserId,
    required String title,
    required String summary,
    required String content,
    required String sourceName,
    required String sourceUrl,
    required String normalizedSourceUrl,
    DateTime? publishedAt,
    required DateTime discoveredAt,
    required _ii6jorda.TechnologyDomain technologyDomain,
    required List<String> tags,
    String? relevanceDescription,
    _ih073zdh.EvidenceStatus? evidenceStatus,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) : super._(
         id: id,
         authUserId: authUserId,
         title: title,
         summary: summary,
         content: content,
         sourceName: sourceName,
         sourceUrl: sourceUrl,
         normalizedSourceUrl: normalizedSourceUrl,
         publishedAt: publishedAt,
         discoveredAt: discoveredAt,
         technologyDomain: technologyDomain,
         tags: tags,
         relevanceDescription: relevanceDescription,
         evidenceStatus: evidenceStatus,
         createdAt: createdAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [TechnologyUpdate]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  TechnologyUpdate copyWith({
    Object? id = _Undefined,
    String? authUserId,
    String? title,
    String? summary,
    String? content,
    String? sourceName,
    String? sourceUrl,
    String? normalizedSourceUrl,
    DateTime? publishedAt = const _is.$UndefinedDateTime(),
    DateTime? discoveredAt,
    _ii6jorda.TechnologyDomain? technologyDomain,
    List<String>? tags,
    Object? relevanceDescription = _Undefined,
    _ih073zdh.EvidenceStatus? evidenceStatus,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return TechnologyUpdate(
      id: id is int? ? id : this.id,
      authUserId: authUserId ?? this.authUserId,
      title: title ?? this.title,
      summary: summary ?? this.summary,
      content: content ?? this.content,
      sourceName: sourceName ?? this.sourceName,
      sourceUrl: sourceUrl ?? this.sourceUrl,
      normalizedSourceUrl: normalizedSourceUrl ?? this.normalizedSourceUrl,
      publishedAt: publishedAt is _is.UndefinedSentinel
          ? this.publishedAt
          : publishedAt,
      discoveredAt: discoveredAt ?? this.discoveredAt,
      technologyDomain: technologyDomain ?? this.technologyDomain,
      tags: tags ?? this.tags.map((e0) => e0).toList(),
      relevanceDescription: relevanceDescription is String?
          ? relevanceDescription
          : this.relevanceDescription,
      evidenceStatus: evidenceStatus ?? this.evidenceStatus,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}

class TechnologyUpdateUpdateTable
    extends _is.UpdateTable<TechnologyUpdateTable> {
  TechnologyUpdateUpdateTable(super.table);

  _is.ColumnValue<String, String> authUserId(String value) => _is.ColumnValue(
    table.authUserId,
    value,
  );

  _is.ColumnValue<String, String> title(String value) => _is.ColumnValue(
    table.title,
    value,
  );

  _is.ColumnValue<String, String> summary(String value) => _is.ColumnValue(
    table.summary,
    value,
  );

  _is.ColumnValue<String, String> content(String value) => _is.ColumnValue(
    table.content,
    value,
  );

  _is.ColumnValue<String, String> sourceName(String value) => _is.ColumnValue(
    table.sourceName,
    value,
  );

  _is.ColumnValue<String, String> sourceUrl(String value) => _is.ColumnValue(
    table.sourceUrl,
    value,
  );

  _is.ColumnValue<String, String> normalizedSourceUrl(String value) =>
      _is.ColumnValue(
        table.normalizedSourceUrl,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> publishedAt(DateTime? value) =>
      _is.ColumnValue(
        table.publishedAt,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> discoveredAt(DateTime value) =>
      _is.ColumnValue(
        table.discoveredAt,
        value,
      );

  _is.ColumnValue<_ii6jorda.TechnologyDomain, _ii6jorda.TechnologyDomain>
  technologyDomain(_ii6jorda.TechnologyDomain value) => _is.ColumnValue(
    table.technologyDomain,
    value,
  );

  _is.ColumnValue<List<String>, List<String>> tags(List<String> value) =>
      _is.ColumnValue(
        table.tags,
        value,
      );

  _is.ColumnValue<String, String> relevanceDescription(String? value) =>
      _is.ColumnValue(
        table.relevanceDescription,
        value,
      );

  _is.ColumnValue<_ih073zdh.EvidenceStatus, _ih073zdh.EvidenceStatus>
  evidenceStatus(_ih073zdh.EvidenceStatus value) => _is.ColumnValue(
    table.evidenceStatus,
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

class TechnologyUpdateTable extends _is.Table<int?> {
  TechnologyUpdateTable({super.tableRelation})
    : super(tableName: 'technology_update') {
    updateTable = TechnologyUpdateUpdateTable(this);
    authUserId = _is.ColumnString(
      'authUserId',
      this,
    );
    title = _is.ColumnString(
      'title',
      this,
    );
    summary = _is.ColumnString(
      'summary',
      this,
    );
    content = _is.ColumnString(
      'content',
      this,
    );
    sourceName = _is.ColumnString(
      'sourceName',
      this,
    );
    sourceUrl = _is.ColumnString(
      'sourceUrl',
      this,
    );
    normalizedSourceUrl = _is.ColumnString(
      'normalizedSourceUrl',
      this,
    );
    publishedAt = _is.ColumnDateTime(
      'publishedAt',
      this,
    );
    discoveredAt = _is.ColumnDateTime(
      'discoveredAt',
      this,
    );
    technologyDomain = _is.ColumnEnum(
      'technologyDomain',
      this,
      _is.EnumSerialization.byName,
    );
    tags = _is.ColumnSerializable<List<String>>(
      'tags',
      this,
    );
    relevanceDescription = _is.ColumnString(
      'relevanceDescription',
      this,
    );
    evidenceStatus = _is.ColumnEnum(
      'evidenceStatus',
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

  late final TechnologyUpdateUpdateTable updateTable;

  late final _is.ColumnString authUserId;

  late final _is.ColumnString title;

  late final _is.ColumnString summary;

  late final _is.ColumnString content;

  late final _is.ColumnString sourceName;

  late final _is.ColumnString sourceUrl;

  late final _is.ColumnString normalizedSourceUrl;

  late final _is.ColumnDateTime publishedAt;

  late final _is.ColumnDateTime discoveredAt;

  late final _is.ColumnEnum<_ii6jorda.TechnologyDomain> technologyDomain;

  late final _is.ColumnSerializable<List<String>> tags;

  late final _is.ColumnString relevanceDescription;

  late final _is.ColumnEnum<_ih073zdh.EvidenceStatus> evidenceStatus;

  late final _is.ColumnDateTime createdAt;

  late final _is.ColumnDateTime updatedAt;

  @override
  List<_is.Column> get columns => [
    id,
    authUserId,
    title,
    summary,
    content,
    sourceName,
    sourceUrl,
    normalizedSourceUrl,
    publishedAt,
    discoveredAt,
    technologyDomain,
    tags,
    relevanceDescription,
    evidenceStatus,
    createdAt,
    updatedAt,
  ];
}

class TechnologyUpdateInclude extends _is.IncludeObject {
  TechnologyUpdateInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => TechnologyUpdate.t;
}

class TechnologyUpdateIncludeList extends _is.IncludeList {
  TechnologyUpdateIncludeList._({
    _is.WhereExpressionBuilder<TechnologyUpdateTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(TechnologyUpdate.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => TechnologyUpdate.t;
}

class TechnologyUpdateRepository {
  const TechnologyUpdateRepository._();

  /// Returns a list of [TechnologyUpdate]s matching the given query parameters.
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
  Future<List<TechnologyUpdate>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<TechnologyUpdateTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<TechnologyUpdateTable>? orderBy,
    _is.OrderByListBuilder<TechnologyUpdateTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<TechnologyUpdate>(
      where: where?.call(TechnologyUpdate.t),
      orderBy: orderBy?.call(TechnologyUpdate.t),
      orderByList: orderByList?.call(TechnologyUpdate.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [TechnologyUpdate]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `TechnologyUpdate.t`.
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
  _ida.Stream<List<TechnologyUpdate>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<TechnologyUpdateTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<TechnologyUpdateTable>? orderBy,
    _is.OrderByListBuilder<TechnologyUpdateTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<TechnologyUpdate>(
      where: where?.call(TechnologyUpdate.t),
      orderBy: orderBy?.call(TechnologyUpdate.t),
      orderByList: orderByList?.call(TechnologyUpdate.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [TechnologyUpdate] matching the given query parameters.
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
  Future<TechnologyUpdate?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<TechnologyUpdateTable>? where,
    int? offset,
    _is.OrderByBuilder<TechnologyUpdateTable>? orderBy,
    _is.OrderByListBuilder<TechnologyUpdateTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<TechnologyUpdate>(
      where: where?.call(TechnologyUpdate.t),
      orderBy: orderBy?.call(TechnologyUpdate.t),
      orderByList: orderByList?.call(TechnologyUpdate.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [TechnologyUpdate] by its [id] or null if no such row exists.
  Future<TechnologyUpdate?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<TechnologyUpdate>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [TechnologyUpdate]s in the list and returns the inserted rows.
  ///
  /// The returned [TechnologyUpdate]s will have their `id` fields set.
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
  Future<List<TechnologyUpdate>> insert(
    _is.DatabaseSession session,
    List<TechnologyUpdate> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<TechnologyUpdate>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [TechnologyUpdate] and returns the inserted row.
  ///
  /// The returned [TechnologyUpdate] will have its `id` field set.
  Future<TechnologyUpdate> insertRow(
    _is.DatabaseSession session,
    TechnologyUpdate row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<TechnologyUpdate>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [TechnologyUpdate]s in the list and returns the resulting rows.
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
  /// The returned [TechnologyUpdate]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<TechnologyUpdate>> upsert(
    _is.DatabaseSession session,
    List<TechnologyUpdate> rows, {
    required _is.ColumnSelections<TechnologyUpdateTable> conflictColumns,
    _is.ColumnSelections<TechnologyUpdateTable>? updateColumns,
    _is.WhereExpressionBuilder<TechnologyUpdateTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<TechnologyUpdate>(
      rows,
      conflictColumns: conflictColumns(TechnologyUpdate.t),
      updateColumns: updateColumns?.call(TechnologyUpdate.t),
      updateWhere: updateWhere?.call(TechnologyUpdate.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [TechnologyUpdate] and returns the resulting row.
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
  /// The returned [TechnologyUpdate] will have its `id` field set.
  Future<TechnologyUpdate?> upsertRow(
    _is.DatabaseSession session,
    TechnologyUpdate row, {
    required _is.ColumnSelections<TechnologyUpdateTable> conflictColumns,
    _is.ColumnSelections<TechnologyUpdateTable>? updateColumns,
    _is.WhereExpressionBuilder<TechnologyUpdateTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<TechnologyUpdate>(
      row,
      conflictColumns: conflictColumns(TechnologyUpdate.t),
      updateColumns: updateColumns?.call(TechnologyUpdate.t),
      updateWhere: updateWhere?.call(TechnologyUpdate.t),
      transaction: transaction,
    );
  }

  /// Updates all [TechnologyUpdate]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<TechnologyUpdate>> update(
    _is.DatabaseSession session,
    List<TechnologyUpdate> rows, {
    _is.ColumnSelections<TechnologyUpdateTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<TechnologyUpdate>(
      rows,
      columns: columns?.call(TechnologyUpdate.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [TechnologyUpdate]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<TechnologyUpdate> updateRow(
    _is.DatabaseSession session,
    TechnologyUpdate row, {
    _is.ColumnSelections<TechnologyUpdateTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<TechnologyUpdate>(
      row,
      columns: columns?.call(TechnologyUpdate.t),
      transaction: transaction,
    );
  }

  /// Updates a single [TechnologyUpdate] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<TechnologyUpdate?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<TechnologyUpdateUpdateTable>
    columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<TechnologyUpdate>(
      id,
      columnValues: columnValues(TechnologyUpdate.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [TechnologyUpdate]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<TechnologyUpdate>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<TechnologyUpdateUpdateTable>
    columnValues,
    required _is.WhereExpressionBuilder<TechnologyUpdateTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<TechnologyUpdateTable>? orderBy,
    _is.OrderByListBuilder<TechnologyUpdateTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<TechnologyUpdate>(
      columnValues: columnValues(TechnologyUpdate.t.updateTable),
      where: where(TechnologyUpdate.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(TechnologyUpdate.t),
      orderByList: orderByList?.call(TechnologyUpdate.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [TechnologyUpdate]s in the list and returns the deleted rows.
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
  Future<List<TechnologyUpdate>> delete(
    _is.DatabaseSession session,
    List<TechnologyUpdate> rows, {
    _is.OrderByBuilder<TechnologyUpdateTable>? orderBy,
    _is.OrderByListBuilder<TechnologyUpdateTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<TechnologyUpdate>(
      rows,
      orderBy: orderBy?.call(TechnologyUpdate.t),
      orderByList: orderByList?.call(TechnologyUpdate.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [TechnologyUpdate].
  Future<TechnologyUpdate> deleteRow(
    _is.DatabaseSession session,
    TechnologyUpdate row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<TechnologyUpdate>(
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
  Future<List<TechnologyUpdate>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<TechnologyUpdateTable> where,
    _is.OrderByBuilder<TechnologyUpdateTable>? orderBy,
    _is.OrderByListBuilder<TechnologyUpdateTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<TechnologyUpdate>(
      where: where(TechnologyUpdate.t),
      orderBy: orderBy?.call(TechnologyUpdate.t),
      orderByList: orderByList?.call(TechnologyUpdate.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<TechnologyUpdateTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<TechnologyUpdate>(
      where: where?.call(TechnologyUpdate.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [TechnologyUpdate] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<TechnologyUpdateTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<TechnologyUpdate>(
      where: where(TechnologyUpdate.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
