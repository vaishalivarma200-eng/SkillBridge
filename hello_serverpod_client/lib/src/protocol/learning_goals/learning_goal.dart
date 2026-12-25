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
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import '../learning_goals/goal_status.dart' as _ivgog20u;

abstract class LearningGoal
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  LearningGoal._({
    this.id,
    this.authUserId,
    required this.title,
    required this.description,
    required this.category,
    this.targetDate,
    _ivgog20u.GoalStatus? status,
    required this.createdAt,
    required this.updatedAt,
  }) : status = status ?? _ivgog20u.GoalStatus.active;

  factory LearningGoal({
    int? id,
    String? authUserId,
    required String title,
    required String description,
    required String category,
    DateTime? targetDate,
    _ivgog20u.GoalStatus? status,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _LearningGoalImpl;

  factory LearningGoal.fromJson(Map<String, dynamic> jsonSerialization) {
    return LearningGoal(
      id: jsonSerialization['id'] as int?,
      authUserId: jsonSerialization['authUserId'] as String?,
      title: jsonSerialization['title'] as String,
      description: jsonSerialization['description'] as String,
      category: jsonSerialization['category'] as String,
      targetDate: jsonSerialization['targetDate'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(
              jsonSerialization['targetDate'],
            ),
      status: jsonSerialization['status'] == null
          ? null
          : _ivgog20u.GoalStatus.fromJson(
              (jsonSerialization['status'] as String),
            ),
      createdAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
      updatedAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['updatedAt'],
      ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  String? authUserId;

  String title;

  String description;

  String category;

  DateTime? targetDate;

  _ivgog20u.GoalStatus status;

  DateTime createdAt;

  DateTime updatedAt;

  /// Returns a shallow copy of this [LearningGoal]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  LearningGoal copyWith({
    int? id,
    String? authUserId,
    String? title,
    String? description,
    String? category,
    DateTime? targetDate = const _isc.$UndefinedDateTime(),
    _ivgog20u.GoalStatus? status,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'LearningGoal',
      if (id != null) 'id': id,
      if (authUserId != null) 'authUserId': authUserId,
      'title': title,
      'description': description,
      'category': category,
      if (targetDate != null) 'targetDate': targetDate?.toJson(),
      'status': status.toJson(),
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'LearningGoal',
      if (id != null) 'id': id,
      if (authUserId != null) 'authUserId': authUserId,
      'title': title,
      'description': description,
      'category': category,
      if (targetDate != null) 'targetDate': targetDate?.toJson(),
      'status': status.toJson(),
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _LearningGoalImpl extends LearningGoal {
  _LearningGoalImpl({
    int? id,
    String? authUserId,
    required String title,
    required String description,
    required String category,
    DateTime? targetDate,
    _ivgog20u.GoalStatus? status,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) : super._(
         id: id,
         authUserId: authUserId,
         title: title,
         description: description,
         category: category,
         targetDate: targetDate,
         status: status,
         createdAt: createdAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [LearningGoal]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  LearningGoal copyWith({
    Object? id = _Undefined,
    Object? authUserId = _Undefined,
    String? title,
    String? description,
    String? category,
    DateTime? targetDate = const _isc.$UndefinedDateTime(),
    _ivgog20u.GoalStatus? status,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return LearningGoal(
      id: id is int? ? id : this.id,
      authUserId: authUserId is String? ? authUserId : this.authUserId,
      title: title ?? this.title,
      description: description ?? this.description,
      category: category ?? this.category,
      targetDate: targetDate is _isc.UndefinedSentinel
          ? this.targetDate
          : targetDate,
      status: status ?? this.status,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
