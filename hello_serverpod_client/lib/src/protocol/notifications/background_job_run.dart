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
import '../notifications/background_job_status.dart' as _it9ylzur;

abstract class BackgroundJobRun
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  BackgroundJobRun._({
    this.id,
    required this.jobName,
    required this.runKey,
    required this.status,
    int? itemsProcessed,
    int? itemsCreated,
    int? itemsSkipped,
    this.errorSummary,
    this.durationMs,
    required this.startedAt,
    this.finishedAt,
  }) : itemsProcessed = itemsProcessed ?? 0,
       itemsCreated = itemsCreated ?? 0,
       itemsSkipped = itemsSkipped ?? 0;

  factory BackgroundJobRun({
    int? id,
    required String jobName,
    required String runKey,
    required _it9ylzur.BackgroundJobStatus status,
    int? itemsProcessed,
    int? itemsCreated,
    int? itemsSkipped,
    String? errorSummary,
    int? durationMs,
    required DateTime startedAt,
    DateTime? finishedAt,
  }) = _BackgroundJobRunImpl;

  factory BackgroundJobRun.fromJson(Map<String, dynamic> jsonSerialization) {
    return BackgroundJobRun(
      id: jsonSerialization['id'] as int?,
      jobName: jsonSerialization['jobName'] as String,
      runKey: jsonSerialization['runKey'] as String,
      status: _it9ylzur.BackgroundJobStatus.fromJson(
        (jsonSerialization['status'] as String),
      ),
      itemsProcessed: jsonSerialization['itemsProcessed'] as int?,
      itemsCreated: jsonSerialization['itemsCreated'] as int?,
      itemsSkipped: jsonSerialization['itemsSkipped'] as int?,
      errorSummary: jsonSerialization['errorSummary'] as String?,
      durationMs: jsonSerialization['durationMs'] as int?,
      startedAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['startedAt'],
      ),
      finishedAt: jsonSerialization['finishedAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(
              jsonSerialization['finishedAt'],
            ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  String jobName;

  String runKey;

  _it9ylzur.BackgroundJobStatus status;

  int itemsProcessed;

  int itemsCreated;

  int itemsSkipped;

  String? errorSummary;

  int? durationMs;

  DateTime startedAt;

  DateTime? finishedAt;

  /// Returns a shallow copy of this [BackgroundJobRun]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  BackgroundJobRun copyWith({
    int? id,
    String? jobName,
    String? runKey,
    _it9ylzur.BackgroundJobStatus? status,
    int? itemsProcessed,
    int? itemsCreated,
    int? itemsSkipped,
    String? errorSummary,
    int? durationMs,
    DateTime? startedAt,
    DateTime? finishedAt = const _isc.$UndefinedDateTime(),
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'BackgroundJobRun',
      if (id != null) 'id': id,
      'jobName': jobName,
      'runKey': runKey,
      'status': status.toJson(),
      'itemsProcessed': itemsProcessed,
      'itemsCreated': itemsCreated,
      'itemsSkipped': itemsSkipped,
      if (errorSummary != null) 'errorSummary': errorSummary,
      if (durationMs != null) 'durationMs': durationMs,
      'startedAt': startedAt.toJson(),
      if (finishedAt != null) 'finishedAt': finishedAt?.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'BackgroundJobRun',
      if (id != null) 'id': id,
      'jobName': jobName,
      'runKey': runKey,
      'status': status.toJson(),
      'itemsProcessed': itemsProcessed,
      'itemsCreated': itemsCreated,
      'itemsSkipped': itemsSkipped,
      if (errorSummary != null) 'errorSummary': errorSummary,
      if (durationMs != null) 'durationMs': durationMs,
      'startedAt': startedAt.toJson(),
      if (finishedAt != null) 'finishedAt': finishedAt?.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _BackgroundJobRunImpl extends BackgroundJobRun {
  _BackgroundJobRunImpl({
    int? id,
    required String jobName,
    required String runKey,
    required _it9ylzur.BackgroundJobStatus status,
    int? itemsProcessed,
    int? itemsCreated,
    int? itemsSkipped,
    String? errorSummary,
    int? durationMs,
    required DateTime startedAt,
    DateTime? finishedAt,
  }) : super._(
         id: id,
         jobName: jobName,
         runKey: runKey,
         status: status,
         itemsProcessed: itemsProcessed,
         itemsCreated: itemsCreated,
         itemsSkipped: itemsSkipped,
         errorSummary: errorSummary,
         durationMs: durationMs,
         startedAt: startedAt,
         finishedAt: finishedAt,
       );

  /// Returns a shallow copy of this [BackgroundJobRun]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  BackgroundJobRun copyWith({
    Object? id = _Undefined,
    String? jobName,
    String? runKey,
    _it9ylzur.BackgroundJobStatus? status,
    int? itemsProcessed,
    int? itemsCreated,
    int? itemsSkipped,
    Object? errorSummary = _Undefined,
    Object? durationMs = _Undefined,
    DateTime? startedAt,
    DateTime? finishedAt = const _isc.$UndefinedDateTime(),
  }) {
    return BackgroundJobRun(
      id: id is int? ? id : this.id,
      jobName: jobName ?? this.jobName,
      runKey: runKey ?? this.runKey,
      status: status ?? this.status,
      itemsProcessed: itemsProcessed ?? this.itemsProcessed,
      itemsCreated: itemsCreated ?? this.itemsCreated,
      itemsSkipped: itemsSkipped ?? this.itemsSkipped,
      errorSummary: errorSummary is String? ? errorSummary : this.errorSummary,
      durationMs: durationMs is int? ? durationMs : this.durationMs,
      startedAt: startedAt ?? this.startedAt,
      finishedAt: finishedAt is _isc.UndefinedSentinel
          ? this.finishedAt
          : finishedAt,
    );
  }
}
