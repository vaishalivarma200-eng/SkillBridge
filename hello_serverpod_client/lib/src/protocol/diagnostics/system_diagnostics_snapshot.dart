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
import '../notifications/background_job_run.dart' as _idyxeuik;
import '../shared/feed_source_health.dart' as _io0cktlt;

abstract class SystemDiagnosticsSnapshot
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  SystemDiagnosticsSnapshot._({
    required this.capturedAt,
    required this.runMode,
    required this.databaseReachable,
    required this.databaseLatencyMs,
    required this.aiConfigured,
    required this.aiModel,
    required this.dashboardCacheEntries,
    required this.dashboardCacheHits,
    required this.dashboardCacheMisses,
    required this.dashboardCacheInvalidations,
    required this.staleRunningJobsCount,
    required this.recentJobRuns,
    required this.feedSourceHealth,
  });

  factory SystemDiagnosticsSnapshot({
    required DateTime capturedAt,
    required String runMode,
    required bool databaseReachable,
    required int databaseLatencyMs,
    required bool aiConfigured,
    required String aiModel,
    required int dashboardCacheEntries,
    required int dashboardCacheHits,
    required int dashboardCacheMisses,
    required int dashboardCacheInvalidations,
    required int staleRunningJobsCount,
    required List<_idyxeuik.BackgroundJobRun> recentJobRuns,
    required List<_io0cktlt.FeedSourceHealth> feedSourceHealth,
  }) = _SystemDiagnosticsSnapshotImpl;

  factory SystemDiagnosticsSnapshot.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return SystemDiagnosticsSnapshot(
      capturedAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['capturedAt'],
      ),
      runMode: jsonSerialization['runMode'] as String,
      databaseReachable: _isc.BoolJsonExtension.fromJson(
        jsonSerialization['databaseReachable'],
      ),
      databaseLatencyMs: jsonSerialization['databaseLatencyMs'] as int,
      aiConfigured: _isc.BoolJsonExtension.fromJson(
        jsonSerialization['aiConfigured'],
      ),
      aiModel: jsonSerialization['aiModel'] as String,
      dashboardCacheEntries: jsonSerialization['dashboardCacheEntries'] as int,
      dashboardCacheHits: jsonSerialization['dashboardCacheHits'] as int,
      dashboardCacheMisses: jsonSerialization['dashboardCacheMisses'] as int,
      dashboardCacheInvalidations:
          jsonSerialization['dashboardCacheInvalidations'] as int,
      staleRunningJobsCount: jsonSerialization['staleRunningJobsCount'] as int,
      recentJobRuns: _irfvbxxn.Protocol()
          .deserialize<List<_idyxeuik.BackgroundJobRun>>(
            jsonSerialization['recentJobRuns'],
          ),
      feedSourceHealth: _irfvbxxn.Protocol()
          .deserialize<List<_io0cktlt.FeedSourceHealth>>(
            jsonSerialization['feedSourceHealth'],
          ),
    );
  }

  DateTime capturedAt;

  String runMode;

  bool databaseReachable;

  int databaseLatencyMs;

  bool aiConfigured;

  String aiModel;

  int dashboardCacheEntries;

  int dashboardCacheHits;

  int dashboardCacheMisses;

  int dashboardCacheInvalidations;

  int staleRunningJobsCount;

  List<_idyxeuik.BackgroundJobRun> recentJobRuns;

  List<_io0cktlt.FeedSourceHealth> feedSourceHealth;

  /// Returns a shallow copy of this [SystemDiagnosticsSnapshot]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  SystemDiagnosticsSnapshot copyWith({
    DateTime? capturedAt,
    String? runMode,
    bool? databaseReachable,
    int? databaseLatencyMs,
    bool? aiConfigured,
    String? aiModel,
    int? dashboardCacheEntries,
    int? dashboardCacheHits,
    int? dashboardCacheMisses,
    int? dashboardCacheInvalidations,
    int? staleRunningJobsCount,
    List<_idyxeuik.BackgroundJobRun>? recentJobRuns,
    List<_io0cktlt.FeedSourceHealth>? feedSourceHealth,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'SystemDiagnosticsSnapshot',
      'capturedAt': capturedAt.toJson(),
      'runMode': runMode,
      'databaseReachable': databaseReachable,
      'databaseLatencyMs': databaseLatencyMs,
      'aiConfigured': aiConfigured,
      'aiModel': aiModel,
      'dashboardCacheEntries': dashboardCacheEntries,
      'dashboardCacheHits': dashboardCacheHits,
      'dashboardCacheMisses': dashboardCacheMisses,
      'dashboardCacheInvalidations': dashboardCacheInvalidations,
      'staleRunningJobsCount': staleRunningJobsCount,
      'recentJobRuns': recentJobRuns.toJson(valueToJson: (v) => v.toJson()),
      'feedSourceHealth': feedSourceHealth.toJson(
        valueToJson: (v) => v.toJson(),
      ),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'SystemDiagnosticsSnapshot',
      'capturedAt': capturedAt.toJson(),
      'runMode': runMode,
      'databaseReachable': databaseReachable,
      'databaseLatencyMs': databaseLatencyMs,
      'aiConfigured': aiConfigured,
      'aiModel': aiModel,
      'dashboardCacheEntries': dashboardCacheEntries,
      'dashboardCacheHits': dashboardCacheHits,
      'dashboardCacheMisses': dashboardCacheMisses,
      'dashboardCacheInvalidations': dashboardCacheInvalidations,
      'staleRunningJobsCount': staleRunningJobsCount,
      'recentJobRuns': recentJobRuns.toJson(
        valueToJson: (v) => v.toJsonForProtocol(),
      ),
      'feedSourceHealth': feedSourceHealth.toJson(
        valueToJson: (v) => v.toJsonForProtocol(),
      ),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _SystemDiagnosticsSnapshotImpl extends SystemDiagnosticsSnapshot {
  _SystemDiagnosticsSnapshotImpl({
    required DateTime capturedAt,
    required String runMode,
    required bool databaseReachable,
    required int databaseLatencyMs,
    required bool aiConfigured,
    required String aiModel,
    required int dashboardCacheEntries,
    required int dashboardCacheHits,
    required int dashboardCacheMisses,
    required int dashboardCacheInvalidations,
    required int staleRunningJobsCount,
    required List<_idyxeuik.BackgroundJobRun> recentJobRuns,
    required List<_io0cktlt.FeedSourceHealth> feedSourceHealth,
  }) : super._(
         capturedAt: capturedAt,
         runMode: runMode,
         databaseReachable: databaseReachable,
         databaseLatencyMs: databaseLatencyMs,
         aiConfigured: aiConfigured,
         aiModel: aiModel,
         dashboardCacheEntries: dashboardCacheEntries,
         dashboardCacheHits: dashboardCacheHits,
         dashboardCacheMisses: dashboardCacheMisses,
         dashboardCacheInvalidations: dashboardCacheInvalidations,
         staleRunningJobsCount: staleRunningJobsCount,
         recentJobRuns: recentJobRuns,
         feedSourceHealth: feedSourceHealth,
       );

  /// Returns a shallow copy of this [SystemDiagnosticsSnapshot]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  SystemDiagnosticsSnapshot copyWith({
    DateTime? capturedAt,
    String? runMode,
    bool? databaseReachable,
    int? databaseLatencyMs,
    bool? aiConfigured,
    String? aiModel,
    int? dashboardCacheEntries,
    int? dashboardCacheHits,
    int? dashboardCacheMisses,
    int? dashboardCacheInvalidations,
    int? staleRunningJobsCount,
    List<_idyxeuik.BackgroundJobRun>? recentJobRuns,
    List<_io0cktlt.FeedSourceHealth>? feedSourceHealth,
  }) {
    return SystemDiagnosticsSnapshot(
      capturedAt: capturedAt ?? this.capturedAt,
      runMode: runMode ?? this.runMode,
      databaseReachable: databaseReachable ?? this.databaseReachable,
      databaseLatencyMs: databaseLatencyMs ?? this.databaseLatencyMs,
      aiConfigured: aiConfigured ?? this.aiConfigured,
      aiModel: aiModel ?? this.aiModel,
      dashboardCacheEntries:
          dashboardCacheEntries ?? this.dashboardCacheEntries,
      dashboardCacheHits: dashboardCacheHits ?? this.dashboardCacheHits,
      dashboardCacheMisses: dashboardCacheMisses ?? this.dashboardCacheMisses,
      dashboardCacheInvalidations:
          dashboardCacheInvalidations ?? this.dashboardCacheInvalidations,
      staleRunningJobsCount:
          staleRunningJobsCount ?? this.staleRunningJobsCount,
      recentJobRuns:
          recentJobRuns ??
          this.recentJobRuns.map((e0) => e0.copyWith()).toList(),
      feedSourceHealth:
          feedSourceHealth ??
          this.feedSourceHealth.map((e0) => e0.copyWith()).toList(),
    );
  }
}
