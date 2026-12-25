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

abstract class DashboardInsight
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  DashboardInsight._({
    this.id,
    required this.authUserId,
    required this.provenance,
    required this.currentDirection,
    required this.recommendedNextAction,
    required this.technologyToExplore,
    required this.relevantOpportunities,
    required this.skillGaps,
    required this.roadmapPriority,
    required this.projectSuggestion,
    required this.upcomingDeadlines,
    required this.factsSummary,
    required this.unknownsSummary,
    required this.contentHash,
    required this.createdAt,
  });

  factory DashboardInsight({
    int? id,
    required String authUserId,
    required String provenance,
    required String currentDirection,
    required String recommendedNextAction,
    required String technologyToExplore,
    required String relevantOpportunities,
    required String skillGaps,
    required String roadmapPriority,
    required String projectSuggestion,
    required String upcomingDeadlines,
    required String factsSummary,
    required String unknownsSummary,
    required String contentHash,
    required DateTime createdAt,
  }) = _DashboardInsightImpl;

  factory DashboardInsight.fromJson(Map<String, dynamic> jsonSerialization) {
    return DashboardInsight(
      id: jsonSerialization['id'] as int?,
      authUserId: jsonSerialization['authUserId'] as String,
      provenance: jsonSerialization['provenance'] as String,
      currentDirection: jsonSerialization['currentDirection'] as String,
      recommendedNextAction:
          jsonSerialization['recommendedNextAction'] as String,
      technologyToExplore: jsonSerialization['technologyToExplore'] as String,
      relevantOpportunities:
          jsonSerialization['relevantOpportunities'] as String,
      skillGaps: jsonSerialization['skillGaps'] as String,
      roadmapPriority: jsonSerialization['roadmapPriority'] as String,
      projectSuggestion: jsonSerialization['projectSuggestion'] as String,
      upcomingDeadlines: jsonSerialization['upcomingDeadlines'] as String,
      factsSummary: jsonSerialization['factsSummary'] as String,
      unknownsSummary: jsonSerialization['unknownsSummary'] as String,
      contentHash: jsonSerialization['contentHash'] as String,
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

  String provenance;

  String currentDirection;

  String recommendedNextAction;

  String technologyToExplore;

  String relevantOpportunities;

  String skillGaps;

  String roadmapPriority;

  String projectSuggestion;

  String upcomingDeadlines;

  String factsSummary;

  String unknownsSummary;

  String contentHash;

  DateTime createdAt;

  /// Returns a shallow copy of this [DashboardInsight]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  DashboardInsight copyWith({
    int? id,
    String? authUserId,
    String? provenance,
    String? currentDirection,
    String? recommendedNextAction,
    String? technologyToExplore,
    String? relevantOpportunities,
    String? skillGaps,
    String? roadmapPriority,
    String? projectSuggestion,
    String? upcomingDeadlines,
    String? factsSummary,
    String? unknownsSummary,
    String? contentHash,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'DashboardInsight',
      if (id != null) 'id': id,
      'authUserId': authUserId,
      'provenance': provenance,
      'currentDirection': currentDirection,
      'recommendedNextAction': recommendedNextAction,
      'technologyToExplore': technologyToExplore,
      'relevantOpportunities': relevantOpportunities,
      'skillGaps': skillGaps,
      'roadmapPriority': roadmapPriority,
      'projectSuggestion': projectSuggestion,
      'upcomingDeadlines': upcomingDeadlines,
      'factsSummary': factsSummary,
      'unknownsSummary': unknownsSummary,
      'contentHash': contentHash,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'DashboardInsight',
      if (id != null) 'id': id,
      'authUserId': authUserId,
      'provenance': provenance,
      'currentDirection': currentDirection,
      'recommendedNextAction': recommendedNextAction,
      'technologyToExplore': technologyToExplore,
      'relevantOpportunities': relevantOpportunities,
      'skillGaps': skillGaps,
      'roadmapPriority': roadmapPriority,
      'projectSuggestion': projectSuggestion,
      'upcomingDeadlines': upcomingDeadlines,
      'factsSummary': factsSummary,
      'unknownsSummary': unknownsSummary,
      'contentHash': contentHash,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _DashboardInsightImpl extends DashboardInsight {
  _DashboardInsightImpl({
    int? id,
    required String authUserId,
    required String provenance,
    required String currentDirection,
    required String recommendedNextAction,
    required String technologyToExplore,
    required String relevantOpportunities,
    required String skillGaps,
    required String roadmapPriority,
    required String projectSuggestion,
    required String upcomingDeadlines,
    required String factsSummary,
    required String unknownsSummary,
    required String contentHash,
    required DateTime createdAt,
  }) : super._(
         id: id,
         authUserId: authUserId,
         provenance: provenance,
         currentDirection: currentDirection,
         recommendedNextAction: recommendedNextAction,
         technologyToExplore: technologyToExplore,
         relevantOpportunities: relevantOpportunities,
         skillGaps: skillGaps,
         roadmapPriority: roadmapPriority,
         projectSuggestion: projectSuggestion,
         upcomingDeadlines: upcomingDeadlines,
         factsSummary: factsSummary,
         unknownsSummary: unknownsSummary,
         contentHash: contentHash,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [DashboardInsight]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  DashboardInsight copyWith({
    Object? id = _Undefined,
    String? authUserId,
    String? provenance,
    String? currentDirection,
    String? recommendedNextAction,
    String? technologyToExplore,
    String? relevantOpportunities,
    String? skillGaps,
    String? roadmapPriority,
    String? projectSuggestion,
    String? upcomingDeadlines,
    String? factsSummary,
    String? unknownsSummary,
    String? contentHash,
    DateTime? createdAt,
  }) {
    return DashboardInsight(
      id: id is int? ? id : this.id,
      authUserId: authUserId ?? this.authUserId,
      provenance: provenance ?? this.provenance,
      currentDirection: currentDirection ?? this.currentDirection,
      recommendedNextAction:
          recommendedNextAction ?? this.recommendedNextAction,
      technologyToExplore: technologyToExplore ?? this.technologyToExplore,
      relevantOpportunities:
          relevantOpportunities ?? this.relevantOpportunities,
      skillGaps: skillGaps ?? this.skillGaps,
      roadmapPriority: roadmapPriority ?? this.roadmapPriority,
      projectSuggestion: projectSuggestion ?? this.projectSuggestion,
      upcomingDeadlines: upcomingDeadlines ?? this.upcomingDeadlines,
      factsSummary: factsSummary ?? this.factsSummary,
      unknownsSummary: unknownsSummary ?? this.unknownsSummary,
      contentHash: contentHash ?? this.contentHash,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
