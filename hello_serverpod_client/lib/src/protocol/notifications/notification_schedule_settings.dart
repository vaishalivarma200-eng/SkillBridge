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
import '../notifications/digest_cadence.dart' as _iwipnu9x;

abstract class NotificationScheduleSettings
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  NotificationScheduleSettings._({
    this.id,
    required this.authUserId,
    int? timezoneOffsetMinutes,
    this.timezoneName,
    bool? quietHoursEnabled,
    int? quietHoursStartHour,
    int? quietHoursEndHour,
    _iwipnu9x.DigestCadence? digestCadence,
    int? dailyDigestHourLocal,
    int? weeklyDigestWeekday,
    required this.updatedAt,
  }) : timezoneOffsetMinutes = timezoneOffsetMinutes ?? 0,
       quietHoursEnabled = quietHoursEnabled ?? false,
       quietHoursStartHour = quietHoursStartHour ?? 22,
       quietHoursEndHour = quietHoursEndHour ?? 7,
       digestCadence = digestCadence ?? _iwipnu9x.DigestCadence.daily,
       dailyDigestHourLocal = dailyDigestHourLocal ?? 8,
       weeklyDigestWeekday = weeklyDigestWeekday ?? 1;

  factory NotificationScheduleSettings({
    int? id,
    required String authUserId,
    int? timezoneOffsetMinutes,
    String? timezoneName,
    bool? quietHoursEnabled,
    int? quietHoursStartHour,
    int? quietHoursEndHour,
    _iwipnu9x.DigestCadence? digestCadence,
    int? dailyDigestHourLocal,
    int? weeklyDigestWeekday,
    required DateTime updatedAt,
  }) = _NotificationScheduleSettingsImpl;

  factory NotificationScheduleSettings.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return NotificationScheduleSettings(
      id: jsonSerialization['id'] as int?,
      authUserId: jsonSerialization['authUserId'] as String,
      timezoneOffsetMinutes: jsonSerialization['timezoneOffsetMinutes'] as int?,
      timezoneName: jsonSerialization['timezoneName'] as String?,
      quietHoursEnabled: jsonSerialization['quietHoursEnabled'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(
              jsonSerialization['quietHoursEnabled'],
            ),
      quietHoursStartHour: jsonSerialization['quietHoursStartHour'] as int?,
      quietHoursEndHour: jsonSerialization['quietHoursEndHour'] as int?,
      digestCadence: jsonSerialization['digestCadence'] == null
          ? null
          : _iwipnu9x.DigestCadence.fromJson(
              (jsonSerialization['digestCadence'] as String),
            ),
      dailyDigestHourLocal: jsonSerialization['dailyDigestHourLocal'] as int?,
      weeklyDigestWeekday: jsonSerialization['weeklyDigestWeekday'] as int?,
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

  int timezoneOffsetMinutes;

  String? timezoneName;

  bool quietHoursEnabled;

  int quietHoursStartHour;

  int quietHoursEndHour;

  _iwipnu9x.DigestCadence digestCadence;

  int dailyDigestHourLocal;

  int weeklyDigestWeekday;

  DateTime updatedAt;

  /// Returns a shallow copy of this [NotificationScheduleSettings]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  NotificationScheduleSettings copyWith({
    int? id,
    String? authUserId,
    int? timezoneOffsetMinutes,
    String? timezoneName,
    bool? quietHoursEnabled,
    int? quietHoursStartHour,
    int? quietHoursEndHour,
    _iwipnu9x.DigestCadence? digestCadence,
    int? dailyDigestHourLocal,
    int? weeklyDigestWeekday,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'NotificationScheduleSettings',
      if (id != null) 'id': id,
      'authUserId': authUserId,
      'timezoneOffsetMinutes': timezoneOffsetMinutes,
      if (timezoneName != null) 'timezoneName': timezoneName,
      'quietHoursEnabled': quietHoursEnabled,
      'quietHoursStartHour': quietHoursStartHour,
      'quietHoursEndHour': quietHoursEndHour,
      'digestCadence': digestCadence.toJson(),
      'dailyDigestHourLocal': dailyDigestHourLocal,
      'weeklyDigestWeekday': weeklyDigestWeekday,
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'NotificationScheduleSettings',
      if (id != null) 'id': id,
      'authUserId': authUserId,
      'timezoneOffsetMinutes': timezoneOffsetMinutes,
      if (timezoneName != null) 'timezoneName': timezoneName,
      'quietHoursEnabled': quietHoursEnabled,
      'quietHoursStartHour': quietHoursStartHour,
      'quietHoursEndHour': quietHoursEndHour,
      'digestCadence': digestCadence.toJson(),
      'dailyDigestHourLocal': dailyDigestHourLocal,
      'weeklyDigestWeekday': weeklyDigestWeekday,
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _NotificationScheduleSettingsImpl extends NotificationScheduleSettings {
  _NotificationScheduleSettingsImpl({
    int? id,
    required String authUserId,
    int? timezoneOffsetMinutes,
    String? timezoneName,
    bool? quietHoursEnabled,
    int? quietHoursStartHour,
    int? quietHoursEndHour,
    _iwipnu9x.DigestCadence? digestCadence,
    int? dailyDigestHourLocal,
    int? weeklyDigestWeekday,
    required DateTime updatedAt,
  }) : super._(
         id: id,
         authUserId: authUserId,
         timezoneOffsetMinutes: timezoneOffsetMinutes,
         timezoneName: timezoneName,
         quietHoursEnabled: quietHoursEnabled,
         quietHoursStartHour: quietHoursStartHour,
         quietHoursEndHour: quietHoursEndHour,
         digestCadence: digestCadence,
         dailyDigestHourLocal: dailyDigestHourLocal,
         weeklyDigestWeekday: weeklyDigestWeekday,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [NotificationScheduleSettings]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  NotificationScheduleSettings copyWith({
    Object? id = _Undefined,
    String? authUserId,
    int? timezoneOffsetMinutes,
    Object? timezoneName = _Undefined,
    bool? quietHoursEnabled,
    int? quietHoursStartHour,
    int? quietHoursEndHour,
    _iwipnu9x.DigestCadence? digestCadence,
    int? dailyDigestHourLocal,
    int? weeklyDigestWeekday,
    DateTime? updatedAt,
  }) {
    return NotificationScheduleSettings(
      id: id is int? ? id : this.id,
      authUserId: authUserId ?? this.authUserId,
      timezoneOffsetMinutes:
          timezoneOffsetMinutes ?? this.timezoneOffsetMinutes,
      timezoneName: timezoneName is String? ? timezoneName : this.timezoneName,
      quietHoursEnabled: quietHoursEnabled ?? this.quietHoursEnabled,
      quietHoursStartHour: quietHoursStartHour ?? this.quietHoursStartHour,
      quietHoursEndHour: quietHoursEndHour ?? this.quietHoursEndHour,
      digestCadence: digestCadence ?? this.digestCadence,
      dailyDigestHourLocal: dailyDigestHourLocal ?? this.dailyDigestHourLocal,
      weeklyDigestWeekday: weeklyDigestWeekday ?? this.weeklyDigestWeekday,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
