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

abstract class OpportunitySyncSourceResult
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  OpportunitySyncSourceResult._({
    required this.sourceId,
    required this.sourceName,
    required this.succeeded,
    required this.fetchedCount,
    required this.insertedCount,
    required this.skippedDuplicates,
    this.errorSummary,
    required this.syncedAt,
  });

  factory OpportunitySyncSourceResult({
    required String sourceId,
    required String sourceName,
    required bool succeeded,
    required int fetchedCount,
    required int insertedCount,
    required int skippedDuplicates,
    String? errorSummary,
    required DateTime syncedAt,
  }) = _OpportunitySyncSourceResultImpl;

  factory OpportunitySyncSourceResult.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return OpportunitySyncSourceResult(
      sourceId: jsonSerialization['sourceId'] as String,
      sourceName: jsonSerialization['sourceName'] as String,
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

  bool succeeded;

  int fetchedCount;

  int insertedCount;

  int skippedDuplicates;

  String? errorSummary;

  DateTime syncedAt;

  /// Returns a shallow copy of this [OpportunitySyncSourceResult]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  OpportunitySyncSourceResult copyWith({
    String? sourceId,
    String? sourceName,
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
      '__className__': 'OpportunitySyncSourceResult',
      'sourceId': sourceId,
      'sourceName': sourceName,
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
      '__className__': 'OpportunitySyncSourceResult',
      'sourceId': sourceId,
      'sourceName': sourceName,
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

class _OpportunitySyncSourceResultImpl extends OpportunitySyncSourceResult {
  _OpportunitySyncSourceResultImpl({
    required String sourceId,
    required String sourceName,
    required bool succeeded,
    required int fetchedCount,
    required int insertedCount,
    required int skippedDuplicates,
    String? errorSummary,
    required DateTime syncedAt,
  }) : super._(
         sourceId: sourceId,
         sourceName: sourceName,
         succeeded: succeeded,
         fetchedCount: fetchedCount,
         insertedCount: insertedCount,
         skippedDuplicates: skippedDuplicates,
         errorSummary: errorSummary,
         syncedAt: syncedAt,
       );

  /// Returns a shallow copy of this [OpportunitySyncSourceResult]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  OpportunitySyncSourceResult copyWith({
    String? sourceId,
    String? sourceName,
    bool? succeeded,
    int? fetchedCount,
    int? insertedCount,
    int? skippedDuplicates,
    Object? errorSummary = _Undefined,
    DateTime? syncedAt,
  }) {
    return OpportunitySyncSourceResult(
      sourceId: sourceId ?? this.sourceId,
      sourceName: sourceName ?? this.sourceName,
      succeeded: succeeded ?? this.succeeded,
      fetchedCount: fetchedCount ?? this.fetchedCount,
      insertedCount: insertedCount ?? this.insertedCount,
      skippedDuplicates: skippedDuplicates ?? this.skippedDuplicates,
      errorSummary: errorSummary is String? ? errorSummary : this.errorSummary,
      syncedAt: syncedAt ?? this.syncedAt,
    );
  }
}
