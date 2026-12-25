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
import '../notifications/notification_category.dart' as _iv0wfsyf;
import '../notifications/notification_delivery_status.dart' as _ie1gdsm4;
import '../notifications/notification_priority.dart' as _ibkxkkol;

abstract class NotificationItem
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  NotificationItem._({
    this.id,
    required this.authUserId,
    required this.category,
    required this.priority,
    required this.title,
    required this.body,
    required this.reason,
    required this.deepLinkTarget,
    this.relatedEntityType,
    this.relatedEntityId,
    bool? isRead,
    this.readAt,
    required this.dedupKey,
    _ie1gdsm4.NotificationDeliveryStatus? deliveryStatus,
    int? retryCount,
    this.nextRetryAt,
    this.lastError,
    required this.createdAt,
    required this.updatedAt,
  }) : isRead = isRead ?? false,
       deliveryStatus =
           deliveryStatus ?? _ie1gdsm4.NotificationDeliveryStatus.pending,
       retryCount = retryCount ?? 0;

  factory NotificationItem({
    int? id,
    required String authUserId,
    required _iv0wfsyf.NotificationCategory category,
    required _ibkxkkol.NotificationPriority priority,
    required String title,
    required String body,
    required String reason,
    required String deepLinkTarget,
    String? relatedEntityType,
    int? relatedEntityId,
    bool? isRead,
    DateTime? readAt,
    required String dedupKey,
    _ie1gdsm4.NotificationDeliveryStatus? deliveryStatus,
    int? retryCount,
    DateTime? nextRetryAt,
    String? lastError,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _NotificationItemImpl;

  factory NotificationItem.fromJson(Map<String, dynamic> jsonSerialization) {
    return NotificationItem(
      id: jsonSerialization['id'] as int?,
      authUserId: jsonSerialization['authUserId'] as String,
      category: _iv0wfsyf.NotificationCategory.fromJson(
        (jsonSerialization['category'] as String),
      ),
      priority: _ibkxkkol.NotificationPriority.fromJson(
        (jsonSerialization['priority'] as String),
      ),
      title: jsonSerialization['title'] as String,
      body: jsonSerialization['body'] as String,
      reason: jsonSerialization['reason'] as String,
      deepLinkTarget: jsonSerialization['deepLinkTarget'] as String,
      relatedEntityType: jsonSerialization['relatedEntityType'] as String?,
      relatedEntityId: jsonSerialization['relatedEntityId'] as int?,
      isRead: jsonSerialization['isRead'] == null
          ? null
          : _is.BoolJsonExtension.fromJson(jsonSerialization['isRead']),
      readAt: jsonSerialization['readAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['readAt']),
      dedupKey: jsonSerialization['dedupKey'] as String,
      deliveryStatus: jsonSerialization['deliveryStatus'] == null
          ? null
          : _ie1gdsm4.NotificationDeliveryStatus.fromJson(
              (jsonSerialization['deliveryStatus'] as String),
            ),
      retryCount: jsonSerialization['retryCount'] as int?,
      nextRetryAt: jsonSerialization['nextRetryAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(
              jsonSerialization['nextRetryAt'],
            ),
      lastError: jsonSerialization['lastError'] as String?,
      createdAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
      updatedAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['updatedAt'],
      ),
    );
  }

  static final t = NotificationItemTable();

  static const db = NotificationItemRepository._();

  @override
  int? id;

  String authUserId;

  _iv0wfsyf.NotificationCategory category;

  _ibkxkkol.NotificationPriority priority;

  String title;

  String body;

  String reason;

  String deepLinkTarget;

  String? relatedEntityType;

  int? relatedEntityId;

  bool isRead;

  DateTime? readAt;

  String dedupKey;

  _ie1gdsm4.NotificationDeliveryStatus deliveryStatus;

  int retryCount;

  DateTime? nextRetryAt;

  String? lastError;

  DateTime createdAt;

  DateTime updatedAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [NotificationItem]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  NotificationItem copyWith({
    int? id,
    String? authUserId,
    _iv0wfsyf.NotificationCategory? category,
    _ibkxkkol.NotificationPriority? priority,
    String? title,
    String? body,
    String? reason,
    String? deepLinkTarget,
    String? relatedEntityType,
    int? relatedEntityId,
    bool? isRead,
    DateTime? readAt = const _is.$UndefinedDateTime(),
    String? dedupKey,
    _ie1gdsm4.NotificationDeliveryStatus? deliveryStatus,
    int? retryCount,
    DateTime? nextRetryAt = const _is.$UndefinedDateTime(),
    String? lastError,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'NotificationItem',
      if (id != null) 'id': id,
      'authUserId': authUserId,
      'category': category.toJson(),
      'priority': priority.toJson(),
      'title': title,
      'body': body,
      'reason': reason,
      'deepLinkTarget': deepLinkTarget,
      if (relatedEntityType != null) 'relatedEntityType': relatedEntityType,
      if (relatedEntityId != null) 'relatedEntityId': relatedEntityId,
      'isRead': isRead,
      if (readAt != null) 'readAt': readAt?.toJson(),
      'dedupKey': dedupKey,
      'deliveryStatus': deliveryStatus.toJson(),
      'retryCount': retryCount,
      if (nextRetryAt != null) 'nextRetryAt': nextRetryAt?.toJson(),
      if (lastError != null) 'lastError': lastError,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'NotificationItem',
      if (id != null) 'id': id,
      'authUserId': authUserId,
      'category': category.toJson(),
      'priority': priority.toJson(),
      'title': title,
      'body': body,
      'reason': reason,
      'deepLinkTarget': deepLinkTarget,
      if (relatedEntityType != null) 'relatedEntityType': relatedEntityType,
      if (relatedEntityId != null) 'relatedEntityId': relatedEntityId,
      'isRead': isRead,
      if (readAt != null) 'readAt': readAt?.toJson(),
      'dedupKey': dedupKey,
      'deliveryStatus': deliveryStatus.toJson(),
      'retryCount': retryCount,
      if (nextRetryAt != null) 'nextRetryAt': nextRetryAt?.toJson(),
      if (lastError != null) 'lastError': lastError,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  static NotificationItemInclude include() {
    return NotificationItemInclude._();
  }

  static NotificationItemIncludeList includeList({
    _is.WhereExpressionBuilder<NotificationItemTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<NotificationItemTable>? orderBy,
    _is.OrderByListBuilder<NotificationItemTable>? orderByList,
    NotificationItemInclude? include,
  }) {
    return NotificationItemIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(NotificationItem.t),
      orderByList: orderByList?.call(NotificationItem.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _NotificationItemImpl extends NotificationItem {
  _NotificationItemImpl({
    int? id,
    required String authUserId,
    required _iv0wfsyf.NotificationCategory category,
    required _ibkxkkol.NotificationPriority priority,
    required String title,
    required String body,
    required String reason,
    required String deepLinkTarget,
    String? relatedEntityType,
    int? relatedEntityId,
    bool? isRead,
    DateTime? readAt,
    required String dedupKey,
    _ie1gdsm4.NotificationDeliveryStatus? deliveryStatus,
    int? retryCount,
    DateTime? nextRetryAt,
    String? lastError,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) : super._(
         id: id,
         authUserId: authUserId,
         category: category,
         priority: priority,
         title: title,
         body: body,
         reason: reason,
         deepLinkTarget: deepLinkTarget,
         relatedEntityType: relatedEntityType,
         relatedEntityId: relatedEntityId,
         isRead: isRead,
         readAt: readAt,
         dedupKey: dedupKey,
         deliveryStatus: deliveryStatus,
         retryCount: retryCount,
         nextRetryAt: nextRetryAt,
         lastError: lastError,
         createdAt: createdAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [NotificationItem]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  NotificationItem copyWith({
    Object? id = _Undefined,
    String? authUserId,
    _iv0wfsyf.NotificationCategory? category,
    _ibkxkkol.NotificationPriority? priority,
    String? title,
    String? body,
    String? reason,
    String? deepLinkTarget,
    Object? relatedEntityType = _Undefined,
    Object? relatedEntityId = _Undefined,
    bool? isRead,
    DateTime? readAt = const _is.$UndefinedDateTime(),
    String? dedupKey,
    _ie1gdsm4.NotificationDeliveryStatus? deliveryStatus,
    int? retryCount,
    DateTime? nextRetryAt = const _is.$UndefinedDateTime(),
    Object? lastError = _Undefined,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return NotificationItem(
      id: id is int? ? id : this.id,
      authUserId: authUserId ?? this.authUserId,
      category: category ?? this.category,
      priority: priority ?? this.priority,
      title: title ?? this.title,
      body: body ?? this.body,
      reason: reason ?? this.reason,
      deepLinkTarget: deepLinkTarget ?? this.deepLinkTarget,
      relatedEntityType: relatedEntityType is String?
          ? relatedEntityType
          : this.relatedEntityType,
      relatedEntityId: relatedEntityId is int?
          ? relatedEntityId
          : this.relatedEntityId,
      isRead: isRead ?? this.isRead,
      readAt: readAt is _is.UndefinedSentinel ? this.readAt : readAt,
      dedupKey: dedupKey ?? this.dedupKey,
      deliveryStatus: deliveryStatus ?? this.deliveryStatus,
      retryCount: retryCount ?? this.retryCount,
      nextRetryAt: nextRetryAt is _is.UndefinedSentinel
          ? this.nextRetryAt
          : nextRetryAt,
      lastError: lastError is String? ? lastError : this.lastError,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}

class NotificationItemUpdateTable
    extends _is.UpdateTable<NotificationItemTable> {
  NotificationItemUpdateTable(super.table);

  _is.ColumnValue<String, String> authUserId(String value) => _is.ColumnValue(
    table.authUserId,
    value,
  );

  _is.ColumnValue<
    _iv0wfsyf.NotificationCategory,
    _iv0wfsyf.NotificationCategory
  >
  category(_iv0wfsyf.NotificationCategory value) => _is.ColumnValue(
    table.category,
    value,
  );

  _is.ColumnValue<
    _ibkxkkol.NotificationPriority,
    _ibkxkkol.NotificationPriority
  >
  priority(_ibkxkkol.NotificationPriority value) => _is.ColumnValue(
    table.priority,
    value,
  );

  _is.ColumnValue<String, String> title(String value) => _is.ColumnValue(
    table.title,
    value,
  );

  _is.ColumnValue<String, String> body(String value) => _is.ColumnValue(
    table.body,
    value,
  );

  _is.ColumnValue<String, String> reason(String value) => _is.ColumnValue(
    table.reason,
    value,
  );

  _is.ColumnValue<String, String> deepLinkTarget(String value) =>
      _is.ColumnValue(
        table.deepLinkTarget,
        value,
      );

  _is.ColumnValue<String, String> relatedEntityType(String? value) =>
      _is.ColumnValue(
        table.relatedEntityType,
        value,
      );

  _is.ColumnValue<int, int> relatedEntityId(int? value) => _is.ColumnValue(
    table.relatedEntityId,
    value,
  );

  _is.ColumnValue<bool, bool> isRead(bool value) => _is.ColumnValue(
    table.isRead,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> readAt(DateTime? value) =>
      _is.ColumnValue(
        table.readAt,
        value,
      );

  _is.ColumnValue<String, String> dedupKey(String value) => _is.ColumnValue(
    table.dedupKey,
    value,
  );

  _is.ColumnValue<
    _ie1gdsm4.NotificationDeliveryStatus,
    _ie1gdsm4.NotificationDeliveryStatus
  >
  deliveryStatus(_ie1gdsm4.NotificationDeliveryStatus value) => _is.ColumnValue(
    table.deliveryStatus,
    value,
  );

  _is.ColumnValue<int, int> retryCount(int value) => _is.ColumnValue(
    table.retryCount,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> nextRetryAt(DateTime? value) =>
      _is.ColumnValue(
        table.nextRetryAt,
        value,
      );

  _is.ColumnValue<String, String> lastError(String? value) => _is.ColumnValue(
    table.lastError,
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

class NotificationItemTable extends _is.Table<int?> {
  NotificationItemTable({super.tableRelation})
    : super(tableName: 'notification_item') {
    updateTable = NotificationItemUpdateTable(this);
    authUserId = _is.ColumnString(
      'authUserId',
      this,
    );
    category = _is.ColumnEnum(
      'category',
      this,
      _is.EnumSerialization.byName,
    );
    priority = _is.ColumnEnum(
      'priority',
      this,
      _is.EnumSerialization.byName,
    );
    title = _is.ColumnString(
      'title',
      this,
    );
    body = _is.ColumnString(
      'body',
      this,
    );
    reason = _is.ColumnString(
      'reason',
      this,
    );
    deepLinkTarget = _is.ColumnString(
      'deepLinkTarget',
      this,
    );
    relatedEntityType = _is.ColumnString(
      'relatedEntityType',
      this,
    );
    relatedEntityId = _is.ColumnInt(
      'relatedEntityId',
      this,
    );
    isRead = _is.ColumnBool(
      'isRead',
      this,
      hasDefault: true,
    );
    readAt = _is.ColumnDateTime(
      'readAt',
      this,
    );
    dedupKey = _is.ColumnString(
      'dedupKey',
      this,
    );
    deliveryStatus = _is.ColumnEnum(
      'deliveryStatus',
      this,
      _is.EnumSerialization.byName,
      hasDefault: true,
    );
    retryCount = _is.ColumnInt(
      'retryCount',
      this,
      hasDefault: true,
    );
    nextRetryAt = _is.ColumnDateTime(
      'nextRetryAt',
      this,
    );
    lastError = _is.ColumnString(
      'lastError',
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

  late final NotificationItemUpdateTable updateTable;

  late final _is.ColumnString authUserId;

  late final _is.ColumnEnum<_iv0wfsyf.NotificationCategory> category;

  late final _is.ColumnEnum<_ibkxkkol.NotificationPriority> priority;

  late final _is.ColumnString title;

  late final _is.ColumnString body;

  late final _is.ColumnString reason;

  late final _is.ColumnString deepLinkTarget;

  late final _is.ColumnString relatedEntityType;

  late final _is.ColumnInt relatedEntityId;

  late final _is.ColumnBool isRead;

  late final _is.ColumnDateTime readAt;

  late final _is.ColumnString dedupKey;

  late final _is.ColumnEnum<_ie1gdsm4.NotificationDeliveryStatus>
  deliveryStatus;

  late final _is.ColumnInt retryCount;

  late final _is.ColumnDateTime nextRetryAt;

  late final _is.ColumnString lastError;

  late final _is.ColumnDateTime createdAt;

  late final _is.ColumnDateTime updatedAt;

  @override
  List<_is.Column> get columns => [
    id,
    authUserId,
    category,
    priority,
    title,
    body,
    reason,
    deepLinkTarget,
    relatedEntityType,
    relatedEntityId,
    isRead,
    readAt,
    dedupKey,
    deliveryStatus,
    retryCount,
    nextRetryAt,
    lastError,
    createdAt,
    updatedAt,
  ];
}

class NotificationItemInclude extends _is.IncludeObject {
  NotificationItemInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => NotificationItem.t;
}

class NotificationItemIncludeList extends _is.IncludeList {
  NotificationItemIncludeList._({
    _is.WhereExpressionBuilder<NotificationItemTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(NotificationItem.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => NotificationItem.t;
}

class NotificationItemRepository {
  const NotificationItemRepository._();

  /// Returns a list of [NotificationItem]s matching the given query parameters.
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
  Future<List<NotificationItem>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<NotificationItemTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<NotificationItemTable>? orderBy,
    _is.OrderByListBuilder<NotificationItemTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<NotificationItem>(
      where: where?.call(NotificationItem.t),
      orderBy: orderBy?.call(NotificationItem.t),
      orderByList: orderByList?.call(NotificationItem.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [NotificationItem]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `NotificationItem.t`.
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
  _ida.Stream<List<NotificationItem>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<NotificationItemTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<NotificationItemTable>? orderBy,
    _is.OrderByListBuilder<NotificationItemTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<NotificationItem>(
      where: where?.call(NotificationItem.t),
      orderBy: orderBy?.call(NotificationItem.t),
      orderByList: orderByList?.call(NotificationItem.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [NotificationItem] matching the given query parameters.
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
  Future<NotificationItem?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<NotificationItemTable>? where,
    int? offset,
    _is.OrderByBuilder<NotificationItemTable>? orderBy,
    _is.OrderByListBuilder<NotificationItemTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<NotificationItem>(
      where: where?.call(NotificationItem.t),
      orderBy: orderBy?.call(NotificationItem.t),
      orderByList: orderByList?.call(NotificationItem.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [NotificationItem] by its [id] or null if no such row exists.
  Future<NotificationItem?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<NotificationItem>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [NotificationItem]s in the list and returns the inserted rows.
  ///
  /// The returned [NotificationItem]s will have their `id` fields set.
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
  Future<List<NotificationItem>> insert(
    _is.DatabaseSession session,
    List<NotificationItem> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<NotificationItem>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [NotificationItem] and returns the inserted row.
  ///
  /// The returned [NotificationItem] will have its `id` field set.
  Future<NotificationItem> insertRow(
    _is.DatabaseSession session,
    NotificationItem row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<NotificationItem>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [NotificationItem]s in the list and returns the resulting rows.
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
  /// The returned [NotificationItem]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<NotificationItem>> upsert(
    _is.DatabaseSession session,
    List<NotificationItem> rows, {
    required _is.ColumnSelections<NotificationItemTable> conflictColumns,
    _is.ColumnSelections<NotificationItemTable>? updateColumns,
    _is.WhereExpressionBuilder<NotificationItemTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<NotificationItem>(
      rows,
      conflictColumns: conflictColumns(NotificationItem.t),
      updateColumns: updateColumns?.call(NotificationItem.t),
      updateWhere: updateWhere?.call(NotificationItem.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [NotificationItem] and returns the resulting row.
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
  /// The returned [NotificationItem] will have its `id` field set.
  Future<NotificationItem?> upsertRow(
    _is.DatabaseSession session,
    NotificationItem row, {
    required _is.ColumnSelections<NotificationItemTable> conflictColumns,
    _is.ColumnSelections<NotificationItemTable>? updateColumns,
    _is.WhereExpressionBuilder<NotificationItemTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<NotificationItem>(
      row,
      conflictColumns: conflictColumns(NotificationItem.t),
      updateColumns: updateColumns?.call(NotificationItem.t),
      updateWhere: updateWhere?.call(NotificationItem.t),
      transaction: transaction,
    );
  }

  /// Updates all [NotificationItem]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<NotificationItem>> update(
    _is.DatabaseSession session,
    List<NotificationItem> rows, {
    _is.ColumnSelections<NotificationItemTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<NotificationItem>(
      rows,
      columns: columns?.call(NotificationItem.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [NotificationItem]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<NotificationItem> updateRow(
    _is.DatabaseSession session,
    NotificationItem row, {
    _is.ColumnSelections<NotificationItemTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<NotificationItem>(
      row,
      columns: columns?.call(NotificationItem.t),
      transaction: transaction,
    );
  }

  /// Updates a single [NotificationItem] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<NotificationItem?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<NotificationItemUpdateTable>
    columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<NotificationItem>(
      id,
      columnValues: columnValues(NotificationItem.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [NotificationItem]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<NotificationItem>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<NotificationItemUpdateTable>
    columnValues,
    required _is.WhereExpressionBuilder<NotificationItemTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<NotificationItemTable>? orderBy,
    _is.OrderByListBuilder<NotificationItemTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<NotificationItem>(
      columnValues: columnValues(NotificationItem.t.updateTable),
      where: where(NotificationItem.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(NotificationItem.t),
      orderByList: orderByList?.call(NotificationItem.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [NotificationItem]s in the list and returns the deleted rows.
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
  Future<List<NotificationItem>> delete(
    _is.DatabaseSession session,
    List<NotificationItem> rows, {
    _is.OrderByBuilder<NotificationItemTable>? orderBy,
    _is.OrderByListBuilder<NotificationItemTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<NotificationItem>(
      rows,
      orderBy: orderBy?.call(NotificationItem.t),
      orderByList: orderByList?.call(NotificationItem.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [NotificationItem].
  Future<NotificationItem> deleteRow(
    _is.DatabaseSession session,
    NotificationItem row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<NotificationItem>(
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
  Future<List<NotificationItem>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<NotificationItemTable> where,
    _is.OrderByBuilder<NotificationItemTable>? orderBy,
    _is.OrderByListBuilder<NotificationItemTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<NotificationItem>(
      where: where(NotificationItem.t),
      orderBy: orderBy?.call(NotificationItem.t),
      orderByList: orderByList?.call(NotificationItem.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<NotificationItemTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<NotificationItem>(
      where: where?.call(NotificationItem.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [NotificationItem] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<NotificationItemTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<NotificationItem>(
      where: where(NotificationItem.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
