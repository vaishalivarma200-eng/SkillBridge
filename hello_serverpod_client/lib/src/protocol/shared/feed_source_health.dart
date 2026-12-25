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

abstract class FeedSourceHealth
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  FeedSourceHealth._({
    this.id,
    required this.feedKind,
    required this.sourceId,
    required this.sourceName,
    required this.domainName,
    required this.lastAttemptAt,
    this.lastSuccessAt,
    required this.lastSucceeded,
    int? consecutiveFailures,
    int? lastFetchedCount,
    int? lastInsertedCount,
    int? lastSkippedCount,
    int? lastDurationMs,
    this.lastErrorSummary,
  }) : consecutiveFailures = consecutiveFailures ?? 0,
       lastFetchedCount = lastFetchedCount ?? 0,
       lastInsertedCount = lastInsertedCount ?? 0,
       lastSkippedCount = lastSkippedCount ?? 0,
       lastDurationMs = lastDurationMs ?? 0;

  factory FeedSourceHealth({
    int? id,
    required String feedKind,
    required String sourceId,
    required String sourceName,
    required String domainName,
    required DateTime lastAttemptAt,
    DateTime? lastSuccessAt,
    required bool lastSucceeded,
    int? consecutiveFailures,
    int? lastFetchedCount,
    int? lastInsertedCount,
    int? lastSkippedCount,
    int? lastDurationMs,
    String? lastErrorSummary,
  }) = _FeedSourceHealthImpl;

  factory FeedSourceHealth.fromJson(Map<String, dynamic> jsonSerialization) {
    return FeedSourceHealth(
      id: jsonSerialization['id'] as int?,
      feedKind: jsonSerialization['feedKind'] as String,
      sourceId: jsonSerialization['sourceId'] as String,
      sourceName: jsonSerialization['sourceName'] as String,
      domainName: jsonSerialization['domainName'] as String,
      lastAttemptAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['lastAttemptAt'],
      ),
      lastSuccessAt: jsonSerialization['lastSuccessAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(
              jsonSerialization['lastSuccessAt'],
            ),
      lastSucceeded: _isc.BoolJsonExtension.fromJson(
        jsonSerialization['lastSucceeded'],
      ),
      consecutiveFailures: jsonSerialization['consecutiveFailures'] as int?,
      lastFetchedCount: jsonSerialization['lastFetchedCount'] as int?,
      lastInsertedCount: jsonSerialization['lastInsertedCount'] as int?,
      lastSkippedCount: jsonSerialization['lastSkippedCount'] as int?,
      lastDurationMs: jsonSerialization['lastDurationMs'] as int?,
      lastErrorSummary: jsonSerialization['lastErrorSummary'] as String?,
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  String feedKind;

  String sourceId;

  String sourceName;

  String domainName;

  DateTime lastAttemptAt;

  DateTime? lastSuccessAt;

  bool lastSucceeded;

  int consecutiveFailures;

  int lastFetchedCount;

  int lastInsertedCount;

  int lastSkippedCount;

  int lastDurationMs;

  String? lastErrorSummary;

  /// Returns a shallow copy of this [FeedSourceHealth]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  FeedSourceHealth copyWith({
    int? id,
    String? feedKind,
    String? sourceId,
    String? sourceName,
    String? domainName,
    DateTime? lastAttemptAt,
    DateTime? lastSuccessAt = const _isc.$UndefinedDateTime(),
    bool? lastSucceeded,
    int? consecutiveFailures,
    int? lastFetchedCount,
    int? lastInsertedCount,
    int? lastSkippedCount,
    int? lastDurationMs,
    String? lastErrorSummary,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'FeedSourceHealth',
      if (id != null) 'id': id,
      'feedKind': feedKind,
      'sourceId': sourceId,
      'sourceName': sourceName,
      'domainName': domainName,
      'lastAttemptAt': lastAttemptAt.toJson(),
      if (lastSuccessAt != null) 'lastSuccessAt': lastSuccessAt?.toJson(),
      'lastSucceeded': lastSucceeded,
      'consecutiveFailures': consecutiveFailures,
      'lastFetchedCount': lastFetchedCount,
      'lastInsertedCount': lastInsertedCount,
      'lastSkippedCount': lastSkippedCount,
      'lastDurationMs': lastDurationMs,
      if (lastErrorSummary != null) 'lastErrorSummary': lastErrorSummary,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'FeedSourceHealth',
      if (id != null) 'id': id,
      'feedKind': feedKind,
      'sourceId': sourceId,
      'sourceName': sourceName,
      'domainName': domainName,
      'lastAttemptAt': lastAttemptAt.toJson(),
      if (lastSuccessAt != null) 'lastSuccessAt': lastSuccessAt?.toJson(),
      'lastSucceeded': lastSucceeded,
      'consecutiveFailures': consecutiveFailures,
      'lastFetchedCount': lastFetchedCount,
      'lastInsertedCount': lastInsertedCount,
      'lastSkippedCount': lastSkippedCount,
      'lastDurationMs': lastDurationMs,
      if (lastErrorSummary != null) 'lastErrorSummary': lastErrorSummary,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _FeedSourceHealthImpl extends FeedSourceHealth {
  _FeedSourceHealthImpl({
    int? id,
    required String feedKind,
    required String sourceId,
    required String sourceName,
    required String domainName,
    required DateTime lastAttemptAt,
    DateTime? lastSuccessAt,
    required bool lastSucceeded,
    int? consecutiveFailures,
    int? lastFetchedCount,
    int? lastInsertedCount,
    int? lastSkippedCount,
    int? lastDurationMs,
    String? lastErrorSummary,
  }) : super._(
         id: id,
         feedKind: feedKind,
         sourceId: sourceId,
         sourceName: sourceName,
         domainName: domainName,
         lastAttemptAt: lastAttemptAt,
         lastSuccessAt: lastSuccessAt,
         lastSucceeded: lastSucceeded,
         consecutiveFailures: consecutiveFailures,
         lastFetchedCount: lastFetchedCount,
         lastInsertedCount: lastInsertedCount,
         lastSkippedCount: lastSkippedCount,
         lastDurationMs: lastDurationMs,
         lastErrorSummary: lastErrorSummary,
       );

  /// Returns a shallow copy of this [FeedSourceHealth]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  FeedSourceHealth copyWith({
    Object? id = _Undefined,
    String? feedKind,
    String? sourceId,
    String? sourceName,
    String? domainName,
    DateTime? lastAttemptAt,
    DateTime? lastSuccessAt = const _isc.$UndefinedDateTime(),
    bool? lastSucceeded,
    int? consecutiveFailures,
    int? lastFetchedCount,
    int? lastInsertedCount,
    int? lastSkippedCount,
    int? lastDurationMs,
    Object? lastErrorSummary = _Undefined,
  }) {
    return FeedSourceHealth(
      id: id is int? ? id : this.id,
      feedKind: feedKind ?? this.feedKind,
      sourceId: sourceId ?? this.sourceId,
      sourceName: sourceName ?? this.sourceName,
      domainName: domainName ?? this.domainName,
      lastAttemptAt: lastAttemptAt ?? this.lastAttemptAt,
      lastSuccessAt: lastSuccessAt is _isc.UndefinedSentinel
          ? this.lastSuccessAt
          : lastSuccessAt,
      lastSucceeded: lastSucceeded ?? this.lastSucceeded,
      consecutiveFailures: consecutiveFailures ?? this.consecutiveFailures,
      lastFetchedCount: lastFetchedCount ?? this.lastFetchedCount,
      lastInsertedCount: lastInsertedCount ?? this.lastInsertedCount,
      lastSkippedCount: lastSkippedCount ?? this.lastSkippedCount,
      lastDurationMs: lastDurationMs ?? this.lastDurationMs,
      lastErrorSummary: lastErrorSummary is String?
          ? lastErrorSummary
          : this.lastErrorSummary,
    );
  }
}
