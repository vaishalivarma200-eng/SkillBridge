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
import 'package:hello_serverpod_client/src/protocol/protocol.dart' as _irfvbxxn;
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import '../notifications/digest_cadence.dart' as _iwipnu9x;

abstract class NotificationDigest
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  NotificationDigest._({
    this.id,
    required this.authUserId,
    required this.cadence,
    required this.windowKey,
    required this.title,
    required this.summary,
    required this.includedNotificationIds,
    required this.createdAt,
  });

  factory NotificationDigest({
    int? id,
    required String authUserId,
    required _iwipnu9x.DigestCadence cadence,
    required String windowKey,
    required String title,
    required String summary,
    required List<int> includedNotificationIds,
    required DateTime createdAt,
  }) = _NotificationDigestImpl;

  factory NotificationDigest.fromJson(Map<String, dynamic> jsonSerialization) {
    return NotificationDigest(
      id: jsonSerialization['id'] as int?,
      authUserId: jsonSerialization['authUserId'] as String,
      cadence: _iwipnu9x.DigestCadence.fromJson(
        (jsonSerialization['cadence'] as String),
      ),
      windowKey: jsonSerialization['windowKey'] as String,
      title: jsonSerialization['title'] as String,
      summary: jsonSerialization['summary'] as String,
      includedNotificationIds: _irfvbxxn.Protocol().deserialize<List<int>>(
        jsonSerialization['includedNotificationIds'],
      ),
      createdAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  String authUserId;

  _iwipnu9x.DigestCadence cadence;

  String windowKey;

  String title;

  String summary;

  List<int> includedNotificationIds;

  DateTime createdAt;

  /// Returns a shallow copy of this [NotificationDigest]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  NotificationDigest copyWith({
    int? id,
    String? authUserId,
    _iwipnu9x.DigestCadence? cadence,
    String? windowKey,
    String? title,
    String? summary,
    List<int>? includedNotificationIds,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'NotificationDigest',
      if (id != null) 'id': id,
      'authUserId': authUserId,
      'cadence': cadence.toJson(),
      'windowKey': windowKey,
      'title': title,
      'summary': summary,
      'includedNotificationIds': includedNotificationIds.toJson(),
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'NotificationDigest',
      if (id != null) 'id': id,
      'authUserId': authUserId,
      'cadence': cadence.toJson(),
      'windowKey': windowKey,
      'title': title,
      'summary': summary,
      'includedNotificationIds': includedNotificationIds.toJson(),
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _NotificationDigestImpl extends NotificationDigest {
  _NotificationDigestImpl({
    int? id,
    required String authUserId,
    required _iwipnu9x.DigestCadence cadence,
    required String windowKey,
    required String title,
    required String summary,
    required List<int> includedNotificationIds,
    required DateTime createdAt,
  }) : super._(
         id: id,
         authUserId: authUserId,
         cadence: cadence,
         windowKey: windowKey,
         title: title,
         summary: summary,
         includedNotificationIds: includedNotificationIds,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [NotificationDigest]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  NotificationDigest copyWith({
    Object? id = _Undefined,
    String? authUserId,
    _iwipnu9x.DigestCadence? cadence,
    String? windowKey,
    String? title,
    String? summary,
    List<int>? includedNotificationIds,
    DateTime? createdAt,
  }) {
    return NotificationDigest(
      id: id is int? ? id : this.id,
      authUserId: authUserId ?? this.authUserId,
      cadence: cadence ?? this.cadence,
      windowKey: windowKey ?? this.windowKey,
      title: title ?? this.title,
      summary: summary ?? this.summary,
      includedNotificationIds:
          includedNotificationIds ??
          this.includedNotificationIds.map((e0) => e0).toList(),
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
