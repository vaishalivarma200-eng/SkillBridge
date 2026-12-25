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
import '../dashboard/dashboard_context.dart' as _i2fgptw3;
import '../dashboard/dashboard_insight.dart' as _inbdpm1l;

abstract class DashboardSnapshot
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  DashboardSnapshot._({
    required this.context,
    this.latestInsight,
    required this.aiConfigured,
    required this.aiModel,
    required this.previousInsightsCount,
  });

  factory DashboardSnapshot({
    required _i2fgptw3.DashboardContext context,
    _inbdpm1l.DashboardInsight? latestInsight,
    required bool aiConfigured,
    required String aiModel,
    required int previousInsightsCount,
  }) = _DashboardSnapshotImpl;

  factory DashboardSnapshot.fromJson(Map<String, dynamic> jsonSerialization) {
    return DashboardSnapshot(
      context: _irfvbxxn.Protocol().deserialize<_i2fgptw3.DashboardContext>(
        jsonSerialization['context'],
      ),
      latestInsight: jsonSerialization['latestInsight'] == null
          ? null
          : _irfvbxxn.Protocol().deserialize<_inbdpm1l.DashboardInsight>(
              jsonSerialization['latestInsight'],
            ),
      aiConfigured: _isc.BoolJsonExtension.fromJson(
        jsonSerialization['aiConfigured'],
      ),
      aiModel: jsonSerialization['aiModel'] as String,
      previousInsightsCount: jsonSerialization['previousInsightsCount'] as int,
    );
  }

  _i2fgptw3.DashboardContext context;

  _inbdpm1l.DashboardInsight? latestInsight;

  bool aiConfigured;

  String aiModel;

  int previousInsightsCount;

  /// Returns a shallow copy of this [DashboardSnapshot]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  DashboardSnapshot copyWith({
    _i2fgptw3.DashboardContext? context,
    _inbdpm1l.DashboardInsight? latestInsight =
        const _UndefinedDashboardSnapshot$latestInsight(),
    bool? aiConfigured,
    String? aiModel,
    int? previousInsightsCount,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'DashboardSnapshot',
      'context': context.toJson(),
      if (latestInsight != null) 'latestInsight': latestInsight?.toJson(),
      'aiConfigured': aiConfigured,
      'aiModel': aiModel,
      'previousInsightsCount': previousInsightsCount,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'DashboardSnapshot',
      'context': context.toJsonForProtocol(),
      if (latestInsight != null)
        'latestInsight': latestInsight?.toJsonForProtocol(),
      'aiConfigured': aiConfigured,
      'aiModel': aiModel,
      'previousInsightsCount': previousInsightsCount,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _UndefinedDashboardSnapshot$latestInsight extends _isc.UndefinedSentinel
    implements _inbdpm1l.DashboardInsight {
  const _UndefinedDashboardSnapshot$latestInsight();
}

class _DashboardSnapshotImpl extends DashboardSnapshot {
  _DashboardSnapshotImpl({
    required _i2fgptw3.DashboardContext context,
    _inbdpm1l.DashboardInsight? latestInsight,
    required bool aiConfigured,
    required String aiModel,
    required int previousInsightsCount,
  }) : super._(
         context: context,
         latestInsight: latestInsight,
         aiConfigured: aiConfigured,
         aiModel: aiModel,
         previousInsightsCount: previousInsightsCount,
       );

  /// Returns a shallow copy of this [DashboardSnapshot]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  DashboardSnapshot copyWith({
    _i2fgptw3.DashboardContext? context,
    _inbdpm1l.DashboardInsight? latestInsight =
        const _UndefinedDashboardSnapshot$latestInsight(),
    bool? aiConfigured,
    String? aiModel,
    int? previousInsightsCount,
  }) {
    return DashboardSnapshot(
      context: context ?? this.context.copyWith(),
      latestInsight: latestInsight is _isc.UndefinedSentinel
          ? this.latestInsight?.copyWith()
          : latestInsight,
      aiConfigured: aiConfigured ?? this.aiConfigured,
      aiModel: aiModel ?? this.aiModel,
      previousInsightsCount:
          previousInsightsCount ?? this.previousInsightsCount,
    );
  }
}
