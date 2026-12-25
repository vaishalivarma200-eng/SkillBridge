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
import '../attachments/attachment_category.dart' as _i700z0n3;
import '../attachments/attachment_entity_type.dart' as _ippjuyii;

abstract class AttachmentRecord
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  AttachmentRecord._({
    this.id,
    required this.authUserId,
    required this.category,
    required this.entityType,
    required this.entityId,
    required this.originalFileName,
    required this.sanitizedFileName,
    String? storageId,
    required this.storagePath,
    required this.mimeType,
    required this.sizeBytes,
    required this.contentHash,
    this.description,
    required this.createdAt,
  }) : storageId = storageId ?? 'private';

  factory AttachmentRecord({
    int? id,
    required String authUserId,
    required _i700z0n3.AttachmentCategory category,
    required _ippjuyii.AttachmentEntityType entityType,
    required int entityId,
    required String originalFileName,
    required String sanitizedFileName,
    String? storageId,
    required String storagePath,
    required String mimeType,
    required int sizeBytes,
    required String contentHash,
    String? description,
    required DateTime createdAt,
  }) = _AttachmentRecordImpl;

  factory AttachmentRecord.fromJson(Map<String, dynamic> jsonSerialization) {
    return AttachmentRecord(
      id: jsonSerialization['id'] as int?,
      authUserId: jsonSerialization['authUserId'] as String,
      category: _i700z0n3.AttachmentCategory.fromJson(
        (jsonSerialization['category'] as String),
      ),
      entityType: _ippjuyii.AttachmentEntityType.fromJson(
        (jsonSerialization['entityType'] as String),
      ),
      entityId: jsonSerialization['entityId'] as int,
      originalFileName: jsonSerialization['originalFileName'] as String,
      sanitizedFileName: jsonSerialization['sanitizedFileName'] as String,
      storageId: jsonSerialization['storageId'] as String?,
      storagePath: jsonSerialization['storagePath'] as String,
      mimeType: jsonSerialization['mimeType'] as String,
      sizeBytes: jsonSerialization['sizeBytes'] as int,
      contentHash: jsonSerialization['contentHash'] as String,
      description: jsonSerialization['description'] as String?,
      createdAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
    );
  }

  static final t = AttachmentRecordTable();

  static const db = AttachmentRecordRepository._();

  @override
  int? id;

  String authUserId;

  _i700z0n3.AttachmentCategory category;

  _ippjuyii.AttachmentEntityType entityType;

  int entityId;

  String originalFileName;

  String sanitizedFileName;

  String storageId;

  String storagePath;

  String mimeType;

  int sizeBytes;

  String contentHash;

  String? description;

  DateTime createdAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [AttachmentRecord]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  AttachmentRecord copyWith({
    int? id,
    String? authUserId,
    _i700z0n3.AttachmentCategory? category,
    _ippjuyii.AttachmentEntityType? entityType,
    int? entityId,
    String? originalFileName,
    String? sanitizedFileName,
    String? storageId,
    String? storagePath,
    String? mimeType,
    int? sizeBytes,
    String? contentHash,
    String? description,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'AttachmentRecord',
      if (id != null) 'id': id,
      'authUserId': authUserId,
      'category': category.toJson(),
      'entityType': entityType.toJson(),
      'entityId': entityId,
      'originalFileName': originalFileName,
      'sanitizedFileName': sanitizedFileName,
      'storageId': storageId,
      'storagePath': storagePath,
      'mimeType': mimeType,
      'sizeBytes': sizeBytes,
      'contentHash': contentHash,
      if (description != null) 'description': description,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'AttachmentRecord',
      if (id != null) 'id': id,
      'authUserId': authUserId,
      'category': category.toJson(),
      'entityType': entityType.toJson(),
      'entityId': entityId,
      'originalFileName': originalFileName,
      'sanitizedFileName': sanitizedFileName,
      'storageId': storageId,
      'storagePath': storagePath,
      'mimeType': mimeType,
      'sizeBytes': sizeBytes,
      'contentHash': contentHash,
      if (description != null) 'description': description,
      'createdAt': createdAt.toJson(),
    };
  }

  static AttachmentRecordInclude include() {
    return AttachmentRecordInclude._();
  }

  static AttachmentRecordIncludeList includeList({
    _is.WhereExpressionBuilder<AttachmentRecordTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<AttachmentRecordTable>? orderBy,
    _is.OrderByListBuilder<AttachmentRecordTable>? orderByList,
    AttachmentRecordInclude? include,
  }) {
    return AttachmentRecordIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(AttachmentRecord.t),
      orderByList: orderByList?.call(AttachmentRecord.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _AttachmentRecordImpl extends AttachmentRecord {
  _AttachmentRecordImpl({
    int? id,
    required String authUserId,
    required _i700z0n3.AttachmentCategory category,
    required _ippjuyii.AttachmentEntityType entityType,
    required int entityId,
    required String originalFileName,
    required String sanitizedFileName,
    String? storageId,
    required String storagePath,
    required String mimeType,
    required int sizeBytes,
    required String contentHash,
    String? description,
    required DateTime createdAt,
  }) : super._(
         id: id,
         authUserId: authUserId,
         category: category,
         entityType: entityType,
         entityId: entityId,
         originalFileName: originalFileName,
         sanitizedFileName: sanitizedFileName,
         storageId: storageId,
         storagePath: storagePath,
         mimeType: mimeType,
         sizeBytes: sizeBytes,
         contentHash: contentHash,
         description: description,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [AttachmentRecord]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  AttachmentRecord copyWith({
    Object? id = _Undefined,
    String? authUserId,
    _i700z0n3.AttachmentCategory? category,
    _ippjuyii.AttachmentEntityType? entityType,
    int? entityId,
    String? originalFileName,
    String? sanitizedFileName,
    String? storageId,
    String? storagePath,
    String? mimeType,
    int? sizeBytes,
    String? contentHash,
    Object? description = _Undefined,
    DateTime? createdAt,
  }) {
    return AttachmentRecord(
      id: id is int? ? id : this.id,
      authUserId: authUserId ?? this.authUserId,
      category: category ?? this.category,
      entityType: entityType ?? this.entityType,
      entityId: entityId ?? this.entityId,
      originalFileName: originalFileName ?? this.originalFileName,
      sanitizedFileName: sanitizedFileName ?? this.sanitizedFileName,
      storageId: storageId ?? this.storageId,
      storagePath: storagePath ?? this.storagePath,
      mimeType: mimeType ?? this.mimeType,
      sizeBytes: sizeBytes ?? this.sizeBytes,
      contentHash: contentHash ?? this.contentHash,
      description: description is String? ? description : this.description,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

class AttachmentRecordUpdateTable
    extends _is.UpdateTable<AttachmentRecordTable> {
  AttachmentRecordUpdateTable(super.table);

  _is.ColumnValue<String, String> authUserId(String value) => _is.ColumnValue(
    table.authUserId,
    value,
  );

  _is.ColumnValue<_i700z0n3.AttachmentCategory, _i700z0n3.AttachmentCategory>
  category(_i700z0n3.AttachmentCategory value) => _is.ColumnValue(
    table.category,
    value,
  );

  _is.ColumnValue<
    _ippjuyii.AttachmentEntityType,
    _ippjuyii.AttachmentEntityType
  >
  entityType(_ippjuyii.AttachmentEntityType value) => _is.ColumnValue(
    table.entityType,
    value,
  );

  _is.ColumnValue<int, int> entityId(int value) => _is.ColumnValue(
    table.entityId,
    value,
  );

  _is.ColumnValue<String, String> originalFileName(String value) =>
      _is.ColumnValue(
        table.originalFileName,
        value,
      );

  _is.ColumnValue<String, String> sanitizedFileName(String value) =>
      _is.ColumnValue(
        table.sanitizedFileName,
        value,
      );

  _is.ColumnValue<String, String> storageId(String value) => _is.ColumnValue(
    table.storageId,
    value,
  );

  _is.ColumnValue<String, String> storagePath(String value) => _is.ColumnValue(
    table.storagePath,
    value,
  );

  _is.ColumnValue<String, String> mimeType(String value) => _is.ColumnValue(
    table.mimeType,
    value,
  );

  _is.ColumnValue<int, int> sizeBytes(int value) => _is.ColumnValue(
    table.sizeBytes,
    value,
  );

  _is.ColumnValue<String, String> contentHash(String value) => _is.ColumnValue(
    table.contentHash,
    value,
  );

  _is.ColumnValue<String, String> description(String? value) => _is.ColumnValue(
    table.description,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _is.ColumnValue(
        table.createdAt,
        value,
      );
}

class AttachmentRecordTable extends _is.Table<int?> {
  AttachmentRecordTable({super.tableRelation})
    : super(tableName: 'attachment_record') {
    updateTable = AttachmentRecordUpdateTable(this);
    authUserId = _is.ColumnString(
      'authUserId',
      this,
    );
    category = _is.ColumnEnum(
      'category',
      this,
      _is.EnumSerialization.byName,
    );
    entityType = _is.ColumnEnum(
      'entityType',
      this,
      _is.EnumSerialization.byName,
    );
    entityId = _is.ColumnInt(
      'entityId',
      this,
    );
    originalFileName = _is.ColumnString(
      'originalFileName',
      this,
    );
    sanitizedFileName = _is.ColumnString(
      'sanitizedFileName',
      this,
    );
    storageId = _is.ColumnString(
      'storageId',
      this,
      hasDefault: true,
    );
    storagePath = _is.ColumnString(
      'storagePath',
      this,
    );
    mimeType = _is.ColumnString(
      'mimeType',
      this,
    );
    sizeBytes = _is.ColumnInt(
      'sizeBytes',
      this,
    );
    contentHash = _is.ColumnString(
      'contentHash',
      this,
    );
    description = _is.ColumnString(
      'description',
      this,
    );
    createdAt = _is.ColumnDateTime(
      'createdAt',
      this,
    );
  }

  late final AttachmentRecordUpdateTable updateTable;

  late final _is.ColumnString authUserId;

  late final _is.ColumnEnum<_i700z0n3.AttachmentCategory> category;

  late final _is.ColumnEnum<_ippjuyii.AttachmentEntityType> entityType;

  late final _is.ColumnInt entityId;

  late final _is.ColumnString originalFileName;

  late final _is.ColumnString sanitizedFileName;

  late final _is.ColumnString storageId;

  late final _is.ColumnString storagePath;

  late final _is.ColumnString mimeType;

  late final _is.ColumnInt sizeBytes;

  late final _is.ColumnString contentHash;

  late final _is.ColumnString description;

  late final _is.ColumnDateTime createdAt;

  @override
  List<_is.Column> get columns => [
    id,
    authUserId,
    category,
    entityType,
    entityId,
    originalFileName,
    sanitizedFileName,
    storageId,
    storagePath,
    mimeType,
    sizeBytes,
    contentHash,
    description,
    createdAt,
  ];
}

class AttachmentRecordInclude extends _is.IncludeObject {
  AttachmentRecordInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => AttachmentRecord.t;
}

class AttachmentRecordIncludeList extends _is.IncludeList {
  AttachmentRecordIncludeList._({
    _is.WhereExpressionBuilder<AttachmentRecordTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(AttachmentRecord.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => AttachmentRecord.t;
}

class AttachmentRecordRepository {
  const AttachmentRecordRepository._();

  /// Returns a list of [AttachmentRecord]s matching the given query parameters.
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
  Future<List<AttachmentRecord>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<AttachmentRecordTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<AttachmentRecordTable>? orderBy,
    _is.OrderByListBuilder<AttachmentRecordTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<AttachmentRecord>(
      where: where?.call(AttachmentRecord.t),
      orderBy: orderBy?.call(AttachmentRecord.t),
      orderByList: orderByList?.call(AttachmentRecord.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [AttachmentRecord]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `AttachmentRecord.t`.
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
  _ida.Stream<List<AttachmentRecord>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<AttachmentRecordTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<AttachmentRecordTable>? orderBy,
    _is.OrderByListBuilder<AttachmentRecordTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<AttachmentRecord>(
      where: where?.call(AttachmentRecord.t),
      orderBy: orderBy?.call(AttachmentRecord.t),
      orderByList: orderByList?.call(AttachmentRecord.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [AttachmentRecord] matching the given query parameters.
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
  Future<AttachmentRecord?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<AttachmentRecordTable>? where,
    int? offset,
    _is.OrderByBuilder<AttachmentRecordTable>? orderBy,
    _is.OrderByListBuilder<AttachmentRecordTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<AttachmentRecord>(
      where: where?.call(AttachmentRecord.t),
      orderBy: orderBy?.call(AttachmentRecord.t),
      orderByList: orderByList?.call(AttachmentRecord.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [AttachmentRecord] by its [id] or null if no such row exists.
  Future<AttachmentRecord?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<AttachmentRecord>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [AttachmentRecord]s in the list and returns the inserted rows.
  ///
  /// The returned [AttachmentRecord]s will have their `id` fields set.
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
  Future<List<AttachmentRecord>> insert(
    _is.DatabaseSession session,
    List<AttachmentRecord> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<AttachmentRecord>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [AttachmentRecord] and returns the inserted row.
  ///
  /// The returned [AttachmentRecord] will have its `id` field set.
  Future<AttachmentRecord> insertRow(
    _is.DatabaseSession session,
    AttachmentRecord row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<AttachmentRecord>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [AttachmentRecord]s in the list and returns the resulting rows.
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
  /// The returned [AttachmentRecord]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<AttachmentRecord>> upsert(
    _is.DatabaseSession session,
    List<AttachmentRecord> rows, {
    required _is.ColumnSelections<AttachmentRecordTable> conflictColumns,
    _is.ColumnSelections<AttachmentRecordTable>? updateColumns,
    _is.WhereExpressionBuilder<AttachmentRecordTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<AttachmentRecord>(
      rows,
      conflictColumns: conflictColumns(AttachmentRecord.t),
      updateColumns: updateColumns?.call(AttachmentRecord.t),
      updateWhere: updateWhere?.call(AttachmentRecord.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [AttachmentRecord] and returns the resulting row.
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
  /// The returned [AttachmentRecord] will have its `id` field set.
  Future<AttachmentRecord?> upsertRow(
    _is.DatabaseSession session,
    AttachmentRecord row, {
    required _is.ColumnSelections<AttachmentRecordTable> conflictColumns,
    _is.ColumnSelections<AttachmentRecordTable>? updateColumns,
    _is.WhereExpressionBuilder<AttachmentRecordTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<AttachmentRecord>(
      row,
      conflictColumns: conflictColumns(AttachmentRecord.t),
      updateColumns: updateColumns?.call(AttachmentRecord.t),
      updateWhere: updateWhere?.call(AttachmentRecord.t),
      transaction: transaction,
    );
  }

  /// Updates all [AttachmentRecord]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<AttachmentRecord>> update(
    _is.DatabaseSession session,
    List<AttachmentRecord> rows, {
    _is.ColumnSelections<AttachmentRecordTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<AttachmentRecord>(
      rows,
      columns: columns?.call(AttachmentRecord.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [AttachmentRecord]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<AttachmentRecord> updateRow(
    _is.DatabaseSession session,
    AttachmentRecord row, {
    _is.ColumnSelections<AttachmentRecordTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<AttachmentRecord>(
      row,
      columns: columns?.call(AttachmentRecord.t),
      transaction: transaction,
    );
  }

  /// Updates a single [AttachmentRecord] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<AttachmentRecord?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<AttachmentRecordUpdateTable>
    columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<AttachmentRecord>(
      id,
      columnValues: columnValues(AttachmentRecord.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [AttachmentRecord]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<AttachmentRecord>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<AttachmentRecordUpdateTable>
    columnValues,
    required _is.WhereExpressionBuilder<AttachmentRecordTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<AttachmentRecordTable>? orderBy,
    _is.OrderByListBuilder<AttachmentRecordTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<AttachmentRecord>(
      columnValues: columnValues(AttachmentRecord.t.updateTable),
      where: where(AttachmentRecord.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(AttachmentRecord.t),
      orderByList: orderByList?.call(AttachmentRecord.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [AttachmentRecord]s in the list and returns the deleted rows.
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
  Future<List<AttachmentRecord>> delete(
    _is.DatabaseSession session,
    List<AttachmentRecord> rows, {
    _is.OrderByBuilder<AttachmentRecordTable>? orderBy,
    _is.OrderByListBuilder<AttachmentRecordTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<AttachmentRecord>(
      rows,
      orderBy: orderBy?.call(AttachmentRecord.t),
      orderByList: orderByList?.call(AttachmentRecord.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [AttachmentRecord].
  Future<AttachmentRecord> deleteRow(
    _is.DatabaseSession session,
    AttachmentRecord row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<AttachmentRecord>(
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
  Future<List<AttachmentRecord>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<AttachmentRecordTable> where,
    _is.OrderByBuilder<AttachmentRecordTable>? orderBy,
    _is.OrderByListBuilder<AttachmentRecordTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<AttachmentRecord>(
      where: where(AttachmentRecord.t),
      orderBy: orderBy?.call(AttachmentRecord.t),
      orderByList: orderByList?.call(AttachmentRecord.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<AttachmentRecordTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<AttachmentRecord>(
      where: where?.call(AttachmentRecord.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [AttachmentRecord] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<AttachmentRecordTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<AttachmentRecord>(
      where: where(AttachmentRecord.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
