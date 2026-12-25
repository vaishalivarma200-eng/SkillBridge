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
import '../notifications/notification_category.dart' as _iv0wfsyf;
import '../notifications/notification_delivery_status.dart' as _ie1gdsm4;
import '../notifications/notification_priority.dart' as _ibkxkkol;

abstract class NotificationItem
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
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
          : _isc.BoolJsonExtension.fromJson(jsonSerialization['isRead']),
      readAt: jsonSerialization['readAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['readAt']),
      dedupKey: jsonSerialization['dedupKey'] as String,
      deliveryStatus: jsonSerialization['deliveryStatus'] == null
          ? null
          : _ie1gdsm4.NotificationDeliveryStatus.fromJson(
              (jsonSerialization['deliveryStatus'] as String),
            ),
      retryCount: jsonSerialization['retryCount'] as int?,
      nextRetryAt: jsonSerialization['nextRetryAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(
              jsonSerialization['nextRetryAt'],
            ),
      lastError: jsonSerialization['lastError'] as String?,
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

  /// Returns a shallow copy of this [NotificationItem]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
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
    DateTime? readAt = const _isc.$UndefinedDateTime(),
    String? dedupKey,
    _ie1gdsm4.NotificationDeliveryStatus? deliveryStatus,
    int? retryCount,
    DateTime? nextRetryAt = const _isc.$UndefinedDateTime(),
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

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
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
  @_isc.useResult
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
    DateTime? readAt = const _isc.$UndefinedDateTime(),
    String? dedupKey,
    _ie1gdsm4.NotificationDeliveryStatus? deliveryStatus,
    int? retryCount,
    DateTime? nextRetryAt = const _isc.$UndefinedDateTime(),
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
      readAt: readAt is _isc.UndefinedSentinel ? this.readAt : readAt,
      dedupKey: dedupKey ?? this.dedupKey,
      deliveryStatus: deliveryStatus ?? this.deliveryStatus,
      retryCount: retryCount ?? this.retryCount,
      nextRetryAt: nextRetryAt is _isc.UndefinedSentinel
          ? this.nextRetryAt
          : nextRetryAt,
      lastError: lastError is String? ? lastError : this.lastError,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
