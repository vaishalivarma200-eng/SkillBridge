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
import '../profile/skill_evidence_type.dart' as _imjhsfbh;
import '../profile/skill_verification_status.dart' as _i7p2rhcl;

abstract class UserSkill
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  UserSkill._({
    this.id,
    required this.profileId,
    required this.authUserId,
    required this.skillName,
    required this.technologyCategory,
    required this.proficiencyDescription,
    _i7p2rhcl.SkillVerificationStatus? verificationStatus,
    _imjhsfbh.SkillEvidenceType? evidenceType,
    this.evidenceReference,
    this.evidenceDescription,
    required this.createdAt,
    required this.updatedAt,
  }) : verificationStatus =
           verificationStatus ?? _i7p2rhcl.SkillVerificationStatus.selfReported,
       evidenceType = evidenceType ?? _imjhsfbh.SkillEvidenceType.none;

  factory UserSkill({
    int? id,
    required int profileId,
    required String authUserId,
    required String skillName,
    required String technologyCategory,
    required String proficiencyDescription,
    _i7p2rhcl.SkillVerificationStatus? verificationStatus,
    _imjhsfbh.SkillEvidenceType? evidenceType,
    String? evidenceReference,
    String? evidenceDescription,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _UserSkillImpl;

  factory UserSkill.fromJson(Map<String, dynamic> jsonSerialization) {
    return UserSkill(
      id: jsonSerialization['id'] as int?,
      profileId: jsonSerialization['profileId'] as int,
      authUserId: jsonSerialization['authUserId'] as String,
      skillName: jsonSerialization['skillName'] as String,
      technologyCategory: jsonSerialization['technologyCategory'] as String,
      proficiencyDescription:
          jsonSerialization['proficiencyDescription'] as String,
      verificationStatus: jsonSerialization['verificationStatus'] == null
          ? null
          : _i7p2rhcl.SkillVerificationStatus.fromJson(
              (jsonSerialization['verificationStatus'] as String),
            ),
      evidenceType: jsonSerialization['evidenceType'] == null
          ? null
          : _imjhsfbh.SkillEvidenceType.fromJson(
              (jsonSerialization['evidenceType'] as String),
            ),
      evidenceReference: jsonSerialization['evidenceReference'] as String?,
      evidenceDescription: jsonSerialization['evidenceDescription'] as String?,
      createdAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
      updatedAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['updatedAt'],
      ),
    );
  }

  static final t = UserSkillTable();

  static const db = UserSkillRepository._();

  @override
  int? id;

  int profileId;

  String authUserId;

  String skillName;

  String technologyCategory;

  String proficiencyDescription;

  _i7p2rhcl.SkillVerificationStatus verificationStatus;

  _imjhsfbh.SkillEvidenceType evidenceType;

  String? evidenceReference;

  String? evidenceDescription;

  DateTime createdAt;

  DateTime updatedAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [UserSkill]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  UserSkill copyWith({
    int? id,
    int? profileId,
    String? authUserId,
    String? skillName,
    String? technologyCategory,
    String? proficiencyDescription,
    _i7p2rhcl.SkillVerificationStatus? verificationStatus,
    _imjhsfbh.SkillEvidenceType? evidenceType,
    String? evidenceReference,
    String? evidenceDescription,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'UserSkill',
      if (id != null) 'id': id,
      'profileId': profileId,
      'authUserId': authUserId,
      'skillName': skillName,
      'technologyCategory': technologyCategory,
      'proficiencyDescription': proficiencyDescription,
      'verificationStatus': verificationStatus.toJson(),
      'evidenceType': evidenceType.toJson(),
      if (evidenceReference != null) 'evidenceReference': evidenceReference,
      if (evidenceDescription != null)
        'evidenceDescription': evidenceDescription,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'UserSkill',
      if (id != null) 'id': id,
      'profileId': profileId,
      'authUserId': authUserId,
      'skillName': skillName,
      'technologyCategory': technologyCategory,
      'proficiencyDescription': proficiencyDescription,
      'verificationStatus': verificationStatus.toJson(),
      'evidenceType': evidenceType.toJson(),
      if (evidenceReference != null) 'evidenceReference': evidenceReference,
      if (evidenceDescription != null)
        'evidenceDescription': evidenceDescription,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  static UserSkillInclude include() {
    return UserSkillInclude._();
  }

  static UserSkillIncludeList includeList({
    _is.WhereExpressionBuilder<UserSkillTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<UserSkillTable>? orderBy,
    _is.OrderByListBuilder<UserSkillTable>? orderByList,
    UserSkillInclude? include,
  }) {
    return UserSkillIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(UserSkill.t),
      orderByList: orderByList?.call(UserSkill.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _UserSkillImpl extends UserSkill {
  _UserSkillImpl({
    int? id,
    required int profileId,
    required String authUserId,
    required String skillName,
    required String technologyCategory,
    required String proficiencyDescription,
    _i7p2rhcl.SkillVerificationStatus? verificationStatus,
    _imjhsfbh.SkillEvidenceType? evidenceType,
    String? evidenceReference,
    String? evidenceDescription,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) : super._(
         id: id,
         profileId: profileId,
         authUserId: authUserId,
         skillName: skillName,
         technologyCategory: technologyCategory,
         proficiencyDescription: proficiencyDescription,
         verificationStatus: verificationStatus,
         evidenceType: evidenceType,
         evidenceReference: evidenceReference,
         evidenceDescription: evidenceDescription,
         createdAt: createdAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [UserSkill]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  UserSkill copyWith({
    Object? id = _Undefined,
    int? profileId,
    String? authUserId,
    String? skillName,
    String? technologyCategory,
    String? proficiencyDescription,
    _i7p2rhcl.SkillVerificationStatus? verificationStatus,
    _imjhsfbh.SkillEvidenceType? evidenceType,
    Object? evidenceReference = _Undefined,
    Object? evidenceDescription = _Undefined,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return UserSkill(
      id: id is int? ? id : this.id,
      profileId: profileId ?? this.profileId,
      authUserId: authUserId ?? this.authUserId,
      skillName: skillName ?? this.skillName,
      technologyCategory: technologyCategory ?? this.technologyCategory,
      proficiencyDescription:
          proficiencyDescription ?? this.proficiencyDescription,
      verificationStatus: verificationStatus ?? this.verificationStatus,
      evidenceType: evidenceType ?? this.evidenceType,
      evidenceReference: evidenceReference is String?
          ? evidenceReference
          : this.evidenceReference,
      evidenceDescription: evidenceDescription is String?
          ? evidenceDescription
          : this.evidenceDescription,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}

class UserSkillUpdateTable extends _is.UpdateTable<UserSkillTable> {
  UserSkillUpdateTable(super.table);

  _is.ColumnValue<int, int> profileId(int value) => _is.ColumnValue(
    table.profileId,
    value,
  );

  _is.ColumnValue<String, String> authUserId(String value) => _is.ColumnValue(
    table.authUserId,
    value,
  );

  _is.ColumnValue<String, String> skillName(String value) => _is.ColumnValue(
    table.skillName,
    value,
  );

  _is.ColumnValue<String, String> technologyCategory(String value) =>
      _is.ColumnValue(
        table.technologyCategory,
        value,
      );

  _is.ColumnValue<String, String> proficiencyDescription(String value) =>
      _is.ColumnValue(
        table.proficiencyDescription,
        value,
      );

  _is.ColumnValue<
    _i7p2rhcl.SkillVerificationStatus,
    _i7p2rhcl.SkillVerificationStatus
  >
  verificationStatus(_i7p2rhcl.SkillVerificationStatus value) =>
      _is.ColumnValue(
        table.verificationStatus,
        value,
      );

  _is.ColumnValue<_imjhsfbh.SkillEvidenceType, _imjhsfbh.SkillEvidenceType>
  evidenceType(_imjhsfbh.SkillEvidenceType value) => _is.ColumnValue(
    table.evidenceType,
    value,
  );

  _is.ColumnValue<String, String> evidenceReference(String? value) =>
      _is.ColumnValue(
        table.evidenceReference,
        value,
      );

  _is.ColumnValue<String, String> evidenceDescription(String? value) =>
      _is.ColumnValue(
        table.evidenceDescription,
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

class UserSkillTable extends _is.Table<int?> {
  UserSkillTable({super.tableRelation}) : super(tableName: 'user_skill') {
    updateTable = UserSkillUpdateTable(this);
    profileId = _is.ColumnInt(
      'profileId',
      this,
    );
    authUserId = _is.ColumnString(
      'authUserId',
      this,
    );
    skillName = _is.ColumnString(
      'skillName',
      this,
    );
    technologyCategory = _is.ColumnString(
      'technologyCategory',
      this,
    );
    proficiencyDescription = _is.ColumnString(
      'proficiencyDescription',
      this,
    );
    verificationStatus = _is.ColumnEnum(
      'verificationStatus',
      this,
      _is.EnumSerialization.byName,
      hasDefault: true,
    );
    evidenceType = _is.ColumnEnum(
      'evidenceType',
      this,
      _is.EnumSerialization.byName,
      hasDefault: true,
    );
    evidenceReference = _is.ColumnString(
      'evidenceReference',
      this,
    );
    evidenceDescription = _is.ColumnString(
      'evidenceDescription',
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

  late final UserSkillUpdateTable updateTable;

  late final _is.ColumnInt profileId;

  late final _is.ColumnString authUserId;

  late final _is.ColumnString skillName;

  late final _is.ColumnString technologyCategory;

  late final _is.ColumnString proficiencyDescription;

  late final _is.ColumnEnum<_i7p2rhcl.SkillVerificationStatus>
  verificationStatus;

  late final _is.ColumnEnum<_imjhsfbh.SkillEvidenceType> evidenceType;

  late final _is.ColumnString evidenceReference;

  late final _is.ColumnString evidenceDescription;

  late final _is.ColumnDateTime createdAt;

  late final _is.ColumnDateTime updatedAt;

  @override
  List<_is.Column> get columns => [
    id,
    profileId,
    authUserId,
    skillName,
    technologyCategory,
    proficiencyDescription,
    verificationStatus,
    evidenceType,
    evidenceReference,
    evidenceDescription,
    createdAt,
    updatedAt,
  ];
}

class UserSkillInclude extends _is.IncludeObject {
  UserSkillInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => UserSkill.t;
}

class UserSkillIncludeList extends _is.IncludeList {
  UserSkillIncludeList._({
    _is.WhereExpressionBuilder<UserSkillTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(UserSkill.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => UserSkill.t;
}

class UserSkillRepository {
  const UserSkillRepository._();

  /// Returns a list of [UserSkill]s matching the given query parameters.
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
  Future<List<UserSkill>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<UserSkillTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<UserSkillTable>? orderBy,
    _is.OrderByListBuilder<UserSkillTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<UserSkill>(
      where: where?.call(UserSkill.t),
      orderBy: orderBy?.call(UserSkill.t),
      orderByList: orderByList?.call(UserSkill.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [UserSkill]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `UserSkill.t`.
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
  _ida.Stream<List<UserSkill>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<UserSkillTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<UserSkillTable>? orderBy,
    _is.OrderByListBuilder<UserSkillTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<UserSkill>(
      where: where?.call(UserSkill.t),
      orderBy: orderBy?.call(UserSkill.t),
      orderByList: orderByList?.call(UserSkill.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [UserSkill] matching the given query parameters.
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
  Future<UserSkill?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<UserSkillTable>? where,
    int? offset,
    _is.OrderByBuilder<UserSkillTable>? orderBy,
    _is.OrderByListBuilder<UserSkillTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<UserSkill>(
      where: where?.call(UserSkill.t),
      orderBy: orderBy?.call(UserSkill.t),
      orderByList: orderByList?.call(UserSkill.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [UserSkill] by its [id] or null if no such row exists.
  Future<UserSkill?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<UserSkill>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [UserSkill]s in the list and returns the inserted rows.
  ///
  /// The returned [UserSkill]s will have their `id` fields set.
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
  Future<List<UserSkill>> insert(
    _is.DatabaseSession session,
    List<UserSkill> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<UserSkill>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [UserSkill] and returns the inserted row.
  ///
  /// The returned [UserSkill] will have its `id` field set.
  Future<UserSkill> insertRow(
    _is.DatabaseSession session,
    UserSkill row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<UserSkill>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [UserSkill]s in the list and returns the resulting rows.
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
  /// The returned [UserSkill]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<UserSkill>> upsert(
    _is.DatabaseSession session,
    List<UserSkill> rows, {
    required _is.ColumnSelections<UserSkillTable> conflictColumns,
    _is.ColumnSelections<UserSkillTable>? updateColumns,
    _is.WhereExpressionBuilder<UserSkillTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<UserSkill>(
      rows,
      conflictColumns: conflictColumns(UserSkill.t),
      updateColumns: updateColumns?.call(UserSkill.t),
      updateWhere: updateWhere?.call(UserSkill.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [UserSkill] and returns the resulting row.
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
  /// The returned [UserSkill] will have its `id` field set.
  Future<UserSkill?> upsertRow(
    _is.DatabaseSession session,
    UserSkill row, {
    required _is.ColumnSelections<UserSkillTable> conflictColumns,
    _is.ColumnSelections<UserSkillTable>? updateColumns,
    _is.WhereExpressionBuilder<UserSkillTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<UserSkill>(
      row,
      conflictColumns: conflictColumns(UserSkill.t),
      updateColumns: updateColumns?.call(UserSkill.t),
      updateWhere: updateWhere?.call(UserSkill.t),
      transaction: transaction,
    );
  }

  /// Updates all [UserSkill]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<UserSkill>> update(
    _is.DatabaseSession session,
    List<UserSkill> rows, {
    _is.ColumnSelections<UserSkillTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<UserSkill>(
      rows,
      columns: columns?.call(UserSkill.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [UserSkill]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<UserSkill> updateRow(
    _is.DatabaseSession session,
    UserSkill row, {
    _is.ColumnSelections<UserSkillTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<UserSkill>(
      row,
      columns: columns?.call(UserSkill.t),
      transaction: transaction,
    );
  }

  /// Updates a single [UserSkill] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<UserSkill?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<UserSkillUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<UserSkill>(
      id,
      columnValues: columnValues(UserSkill.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [UserSkill]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<UserSkill>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<UserSkillUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<UserSkillTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<UserSkillTable>? orderBy,
    _is.OrderByListBuilder<UserSkillTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<UserSkill>(
      columnValues: columnValues(UserSkill.t.updateTable),
      where: where(UserSkill.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(UserSkill.t),
      orderByList: orderByList?.call(UserSkill.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [UserSkill]s in the list and returns the deleted rows.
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
  Future<List<UserSkill>> delete(
    _is.DatabaseSession session,
    List<UserSkill> rows, {
    _is.OrderByBuilder<UserSkillTable>? orderBy,
    _is.OrderByListBuilder<UserSkillTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<UserSkill>(
      rows,
      orderBy: orderBy?.call(UserSkill.t),
      orderByList: orderByList?.call(UserSkill.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [UserSkill].
  Future<UserSkill> deleteRow(
    _is.DatabaseSession session,
    UserSkill row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<UserSkill>(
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
  Future<List<UserSkill>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<UserSkillTable> where,
    _is.OrderByBuilder<UserSkillTable>? orderBy,
    _is.OrderByListBuilder<UserSkillTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<UserSkill>(
      where: where(UserSkill.t),
      orderBy: orderBy?.call(UserSkill.t),
      orderByList: orderByList?.call(UserSkill.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<UserSkillTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<UserSkill>(
      where: where?.call(UserSkill.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [UserSkill] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<UserSkillTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<UserSkill>(
      where: where(UserSkill.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
