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

abstract class DevicePushToken
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  DevicePushToken._({
    this.id,
    required this.authUserId,
    required this.platform,
    required this.token,
    this.appVersion,
    bool? isActive,
    required this.lastSeenAt,
    required this.createdAt,
    required this.updatedAt,
  }) : isActive = isActive ?? true;

  factory DevicePushToken({
    int? id,
    required String authUserId,
    required String platform,
    required String token,
    String? appVersion,
    bool? isActive,
    required DateTime lastSeenAt,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _DevicePushTokenImpl;

  factory DevicePushToken.fromJson(Map<String, dynamic> jsonSerialization) {
    return DevicePushToken(
      id: jsonSerialization['id'] as int?,
      authUserId: jsonSerialization['authUserId'] as String,
      platform: jsonSerialization['platform'] as String,
      token: jsonSerialization['token'] as String,
      appVersion: jsonSerialization['appVersion'] as String?,
      isActive: jsonSerialization['isActive'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(jsonSerialization['isActive']),
      lastSeenAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['lastSeenAt'],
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

  String authUserId;

  String platform;

  String token;

  String? appVersion;

  bool isActive;

  DateTime lastSeenAt;

  DateTime createdAt;

  DateTime updatedAt;

  /// Returns a shallow copy of this [DevicePushToken]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  DevicePushToken copyWith({
    int? id,
    String? authUserId,
    String? platform,
    String? token,
    String? appVersion,
    bool? isActive,
    DateTime? lastSeenAt,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'DevicePushToken',
      if (id != null) 'id': id,
      'authUserId': authUserId,
      'platform': platform,
      'token': token,
      if (appVersion != null) 'appVersion': appVersion,
      'isActive': isActive,
      'lastSeenAt': lastSeenAt.toJson(),
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'DevicePushToken',
      if (id != null) 'id': id,
      'authUserId': authUserId,
      'platform': platform,
      'token': token,
      if (appVersion != null) 'appVersion': appVersion,
      'isActive': isActive,
      'lastSeenAt': lastSeenAt.toJson(),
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

class _DevicePushTokenImpl extends DevicePushToken {
  _DevicePushTokenImpl({
    int? id,
    required String authUserId,
    required String platform,
    required String token,
    String? appVersion,
    bool? isActive,
    required DateTime lastSeenAt,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) : super._(
         id: id,
         authUserId: authUserId,
         platform: platform,
         token: token,
         appVersion: appVersion,
         isActive: isActive,
         lastSeenAt: lastSeenAt,
         createdAt: createdAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [DevicePushToken]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  DevicePushToken copyWith({
    Object? id = _Undefined,
    String? authUserId,
    String? platform,
    String? token,
    Object? appVersion = _Undefined,
    bool? isActive,
    DateTime? lastSeenAt,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return DevicePushToken(
      id: id is int? ? id : this.id,
      authUserId: authUserId ?? this.authUserId,
      platform: platform ?? this.platform,
      token: token ?? this.token,
      appVersion: appVersion is String? ? appVersion : this.appVersion,
      isActive: isActive ?? this.isActive,
      lastSeenAt: lastSeenAt ?? this.lastSeenAt,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
