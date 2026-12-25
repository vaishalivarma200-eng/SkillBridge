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
import '../technology_intelligence/technology_domain.dart' as _ii6jorda;

abstract class FeedSyncSourceResult
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  FeedSyncSourceResult._({
    required this.sourceId,
    required this.sourceName,
    required this.domain,
    required this.succeeded,
    required this.fetchedCount,
    required this.insertedCount,
    required this.skippedDuplicates,
    this.errorSummary,
    required this.syncedAt,
  });

  factory FeedSyncSourceResult({
    required String sourceId,
    required String sourceName,
    required _ii6jorda.TechnologyDomain domain,
    required bool succeeded,
    required int fetchedCount,
    required int insertedCount,
    required int skippedDuplicates,
    String? errorSummary,
    required DateTime syncedAt,
  }) = _FeedSyncSourceResultImpl;

  factory FeedSyncSourceResult.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return FeedSyncSourceResult(
      sourceId: jsonSerialization['sourceId'] as String,
      sourceName: jsonSerialization['sourceName'] as String,
      domain: _ii6jorda.TechnologyDomain.fromJson(
        (jsonSerialization['domain'] as String),
      ),
      succeeded: _isc.BoolJsonExtension.fromJson(
        jsonSerialization['succeeded'],
      ),
      fetchedCount: jsonSerialization['fetchedCount'] as int,
      insertedCount: jsonSerialization['insertedCount'] as int,
      skippedDuplicates: jsonSerialization['skippedDuplicates'] as int,
      errorSummary: jsonSerialization['errorSummary'] as String?,
      syncedAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['syncedAt'],
      ),
    );
  }

  String sourceId;

  String sourceName;

  _ii6jorda.TechnologyDomain domain;

  bool succeeded;

  int fetchedCount;

  int insertedCount;

  int skippedDuplicates;

  String? errorSummary;

  DateTime syncedAt;

  /// Returns a shallow copy of this [FeedSyncSourceResult]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  FeedSyncSourceResult copyWith({
    String? sourceId,
    String? sourceName,
    _ii6jorda.TechnologyDomain? domain,
    bool? succeeded,
    int? fetchedCount,
    int? insertedCount,
    int? skippedDuplicates,
    String? errorSummary,
    DateTime? syncedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'FeedSyncSourceResult',
      'sourceId': sourceId,
      'sourceName': sourceName,
      'domain': domain.toJson(),
      'succeeded': succeeded,
      'fetchedCount': fetchedCount,
      'insertedCount': insertedCount,
      'skippedDuplicates': skippedDuplicates,
      if (errorSummary != null) 'errorSummary': errorSummary,
      'syncedAt': syncedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'FeedSyncSourceResult',
      'sourceId': sourceId,
      'sourceName': sourceName,
      'domain': domain.toJson(),
      'succeeded': succeeded,
      'fetchedCount': fetchedCount,
      'insertedCount': insertedCount,
      'skippedDuplicates': skippedDuplicates,
      if (errorSummary != null) 'errorSummary': errorSummary,
      'syncedAt': syncedAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _FeedSyncSourceResultImpl extends FeedSyncSourceResult {
  _FeedSyncSourceResultImpl({
    required String sourceId,
    required String sourceName,
    required _ii6jorda.TechnologyDomain domain,
    required bool succeeded,
    required int fetchedCount,
    required int insertedCount,
    required int skippedDuplicates,
    String? errorSummary,
    required DateTime syncedAt,
  }) : super._(
         sourceId: sourceId,
         sourceName: sourceName,
         domain: domain,
         succeeded: succeeded,
         fetchedCount: fetchedCount,
         insertedCount: insertedCount,
         skippedDuplicates: skippedDuplicates,
         errorSummary: errorSummary,
         syncedAt: syncedAt,
       );

  /// Returns a shallow copy of this [FeedSyncSourceResult]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  FeedSyncSourceResult copyWith({
    String? sourceId,
    String? sourceName,
    _ii6jorda.TechnologyDomain? domain,
    bool? succeeded,
    int? fetchedCount,
    int? insertedCount,
    int? skippedDuplicates,
    Object? errorSummary = _Undefined,
    DateTime? syncedAt,
  }) {
    return FeedSyncSourceResult(
      sourceId: sourceId ?? this.sourceId,
      sourceName: sourceName ?? this.sourceName,
      domain: domain ?? this.domain,
      succeeded: succeeded ?? this.succeeded,
      fetchedCount: fetchedCount ?? this.fetchedCount,
      insertedCount: insertedCount ?? this.insertedCount,
      skippedDuplicates: skippedDuplicates ?? this.skippedDuplicates,
      errorSummary: errorSummary is String? ? errorSummary : this.errorSummary,
      syncedAt: syncedAt ?? this.syncedAt,
    );
  }
}
