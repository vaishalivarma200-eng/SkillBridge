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
import '../technology_intelligence/feed_sync_source_result.dart' as _iwj3dzdg;

abstract class FeedSyncSummary
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  FeedSyncSummary._({
    this.lastSyncedAt,
    required this.inProgress,
    required this.totalFetched,
    required this.totalInserted,
    required this.totalSkippedDuplicates,
    required this.sourcesSucceeded,
    required this.sourcesFailed,
    required this.sourceResults,
  });

  factory FeedSyncSummary({
    DateTime? lastSyncedAt,
    required bool inProgress,
    required int totalFetched,
    required int totalInserted,
    required int totalSkippedDuplicates,
    required int sourcesSucceeded,
    required int sourcesFailed,
    required List<_iwj3dzdg.FeedSyncSourceResult> sourceResults,
  }) = _FeedSyncSummaryImpl;

  factory FeedSyncSummary.fromJson(Map<String, dynamic> jsonSerialization) {
    return FeedSyncSummary(
      lastSyncedAt: jsonSerialization['lastSyncedAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(
              jsonSerialization['lastSyncedAt'],
            ),
      inProgress: _isc.BoolJsonExtension.fromJson(
        jsonSerialization['inProgress'],
      ),
      totalFetched: jsonSerialization['totalFetched'] as int,
      totalInserted: jsonSerialization['totalInserted'] as int,
      totalSkippedDuplicates:
          jsonSerialization['totalSkippedDuplicates'] as int,
      sourcesSucceeded: jsonSerialization['sourcesSucceeded'] as int,
      sourcesFailed: jsonSerialization['sourcesFailed'] as int,
      sourceResults: _irfvbxxn.Protocol()
          .deserialize<List<_iwj3dzdg.FeedSyncSourceResult>>(
            jsonSerialization['sourceResults'],
          ),
    );
  }

  DateTime? lastSyncedAt;

  bool inProgress;

  int totalFetched;

  int totalInserted;

  int totalSkippedDuplicates;

  int sourcesSucceeded;

  int sourcesFailed;

  List<_iwj3dzdg.FeedSyncSourceResult> sourceResults;

  /// Returns a shallow copy of this [FeedSyncSummary]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  FeedSyncSummary copyWith({
    DateTime? lastSyncedAt = const _isc.$UndefinedDateTime(),
    bool? inProgress,
    int? totalFetched,
    int? totalInserted,
    int? totalSkippedDuplicates,
    int? sourcesSucceeded,
    int? sourcesFailed,
    List<_iwj3dzdg.FeedSyncSourceResult>? sourceResults,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'FeedSyncSummary',
      if (lastSyncedAt != null) 'lastSyncedAt': lastSyncedAt?.toJson(),
      'inProgress': inProgress,
      'totalFetched': totalFetched,
      'totalInserted': totalInserted,
      'totalSkippedDuplicates': totalSkippedDuplicates,
      'sourcesSucceeded': sourcesSucceeded,
      'sourcesFailed': sourcesFailed,
      'sourceResults': sourceResults.toJson(valueToJson: (v) => v.toJson()),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'FeedSyncSummary',
      if (lastSyncedAt != null) 'lastSyncedAt': lastSyncedAt?.toJson(),
      'inProgress': inProgress,
      'totalFetched': totalFetched,
      'totalInserted': totalInserted,
      'totalSkippedDuplicates': totalSkippedDuplicates,
      'sourcesSucceeded': sourcesSucceeded,
      'sourcesFailed': sourcesFailed,
      'sourceResults': sourceResults.toJson(
        valueToJson: (v) => v.toJsonForProtocol(),
      ),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _FeedSyncSummaryImpl extends FeedSyncSummary {
  _FeedSyncSummaryImpl({
    DateTime? lastSyncedAt,
    required bool inProgress,
    required int totalFetched,
    required int totalInserted,
    required int totalSkippedDuplicates,
    required int sourcesSucceeded,
    required int sourcesFailed,
    required List<_iwj3dzdg.FeedSyncSourceResult> sourceResults,
  }) : super._(
         lastSyncedAt: lastSyncedAt,
         inProgress: inProgress,
         totalFetched: totalFetched,
         totalInserted: totalInserted,
         totalSkippedDuplicates: totalSkippedDuplicates,
         sourcesSucceeded: sourcesSucceeded,
         sourcesFailed: sourcesFailed,
         sourceResults: sourceResults,
       );

  /// Returns a shallow copy of this [FeedSyncSummary]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  FeedSyncSummary copyWith({
    DateTime? lastSyncedAt = const _isc.$UndefinedDateTime(),
    bool? inProgress,
    int? totalFetched,
    int? totalInserted,
    int? totalSkippedDuplicates,
    int? sourcesSucceeded,
    int? sourcesFailed,
    List<_iwj3dzdg.FeedSyncSourceResult>? sourceResults,
  }) {
    return FeedSyncSummary(
      lastSyncedAt: lastSyncedAt is _isc.UndefinedSentinel
          ? this.lastSyncedAt
          : lastSyncedAt,
      inProgress: inProgress ?? this.inProgress,
      totalFetched: totalFetched ?? this.totalFetched,
      totalInserted: totalInserted ?? this.totalInserted,
      totalSkippedDuplicates:
          totalSkippedDuplicates ?? this.totalSkippedDuplicates,
      sourcesSucceeded: sourcesSucceeded ?? this.sourcesSucceeded,
      sourcesFailed: sourcesFailed ?? this.sourcesFailed,
      sourceResults:
          sourceResults ??
          this.sourceResults.map((e0) => e0.copyWith()).toList(),
    );
  }
}
