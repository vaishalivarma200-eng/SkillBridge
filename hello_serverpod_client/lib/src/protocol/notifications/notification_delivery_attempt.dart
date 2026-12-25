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
import '../notifications/notification_channel.dart' as _ikaunnpy;
import '../notifications/notification_delivery_status.dart' as _ie1gdsm4;

abstract class NotificationDeliveryAttempt
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  NotificationDeliveryAttempt._({
    this.id,
    required this.authUserId,
    required this.notificationId,
    required this.channel,
    required this.attemptNumber,
    required this.status,
    this.errorSummary,
    required this.attemptedAt,
  });

  factory NotificationDeliveryAttempt({
    int? id,
    required String authUserId,
    required int notificationId,
    required _ikaunnpy.NotificationChannel channel,
    required int attemptNumber,
    required _ie1gdsm4.NotificationDeliveryStatus status,
    String? errorSummary,
    required DateTime attemptedAt,
  }) = _NotificationDeliveryAttemptImpl;

  factory NotificationDeliveryAttempt.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return NotificationDeliveryAttempt(
      id: jsonSerialization['id'] as int?,
      authUserId: jsonSerialization['authUserId'] as String,
      notificationId: jsonSerialization['notificationId'] as int,
      channel: _ikaunnpy.NotificationChannel.fromJson(
        (jsonSerialization['channel'] as String),
      ),
      attemptNumber: jsonSerialization['attemptNumber'] as int,
      status: _ie1gdsm4.NotificationDeliveryStatus.fromJson(
        (jsonSerialization['status'] as String),
      ),
      errorSummary: jsonSerialization['errorSummary'] as String?,
      attemptedAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['attemptedAt'],
      ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  String authUserId;

  int notificationId;

  _ikaunnpy.NotificationChannel channel;

  int attemptNumber;

  _ie1gdsm4.NotificationDeliveryStatus status;

  String? errorSummary;

  DateTime attemptedAt;

  /// Returns a shallow copy of this [NotificationDeliveryAttempt]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  NotificationDeliveryAttempt copyWith({
    int? id,
    String? authUserId,
    int? notificationId,
    _ikaunnpy.NotificationChannel? channel,
    int? attemptNumber,
    _ie1gdsm4.NotificationDeliveryStatus? status,
    String? errorSummary,
    DateTime? attemptedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'NotificationDeliveryAttempt',
      if (id != null) 'id': id,
      'authUserId': authUserId,
      'notificationId': notificationId,
      'channel': channel.toJson(),
      'attemptNumber': attemptNumber,
      'status': status.toJson(),
      if (errorSummary != null) 'errorSummary': errorSummary,
      'attemptedAt': attemptedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'NotificationDeliveryAttempt',
      if (id != null) 'id': id,
      'authUserId': authUserId,
      'notificationId': notificationId,
      'channel': channel.toJson(),
      'attemptNumber': attemptNumber,
      'status': status.toJson(),
      if (errorSummary != null) 'errorSummary': errorSummary,
      'attemptedAt': attemptedAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _NotificationDeliveryAttemptImpl extends NotificationDeliveryAttempt {
  _NotificationDeliveryAttemptImpl({
    int? id,
    required String authUserId,
    required int notificationId,
    required _ikaunnpy.NotificationChannel channel,
    required int attemptNumber,
    required _ie1gdsm4.NotificationDeliveryStatus status,
    String? errorSummary,
    required DateTime attemptedAt,
  }) : super._(
         id: id,
         authUserId: authUserId,
         notificationId: notificationId,
         channel: channel,
         attemptNumber: attemptNumber,
         status: status,
         errorSummary: errorSummary,
         attemptedAt: attemptedAt,
       );

  /// Returns a shallow copy of this [NotificationDeliveryAttempt]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  NotificationDeliveryAttempt copyWith({
    Object? id = _Undefined,
    String? authUserId,
    int? notificationId,
    _ikaunnpy.NotificationChannel? channel,
    int? attemptNumber,
    _ie1gdsm4.NotificationDeliveryStatus? status,
    Object? errorSummary = _Undefined,
    DateTime? attemptedAt,
  }) {
    return NotificationDeliveryAttempt(
      id: id is int? ? id : this.id,
      authUserId: authUserId ?? this.authUserId,
      notificationId: notificationId ?? this.notificationId,
      channel: channel ?? this.channel,
      attemptNumber: attemptNumber ?? this.attemptNumber,
      status: status ?? this.status,
      errorSummary: errorSummary is String? ? errorSummary : this.errorSummary,
      attemptedAt: attemptedAt ?? this.attemptedAt,
    );
  }
}
