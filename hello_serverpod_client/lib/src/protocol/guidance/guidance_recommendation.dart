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
import '../guidance/recommendation_priority.dart' as _i18pwu11;
import '../guidance/recommendation_status.dart' as _i9jahmus;
import '../guidance/recommendation_type.dart' as _iob7eclm;

abstract class GuidanceRecommendation
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  GuidanceRecommendation._({
    this.id,
    required this.authUserId,
    required this.title,
    required this.explanation,
    required this.recommendationType,
    this.relatedTechnologyUpdateId,
    this.relatedLearningGoalId,
    required this.suggestedAction,
    required this.priority,
    _i9jahmus.RecommendationStatus? status,
    required this.dedupKey,
    required this.createdAt,
    required this.updatedAt,
  }) : status = status ?? _i9jahmus.RecommendationStatus.suggested;

  factory GuidanceRecommendation({
    int? id,
    required String authUserId,
    required String title,
    required String explanation,
    required _iob7eclm.RecommendationType recommendationType,
    int? relatedTechnologyUpdateId,
    int? relatedLearningGoalId,
    required String suggestedAction,
    required _i18pwu11.RecommendationPriority priority,
    _i9jahmus.RecommendationStatus? status,
    required String dedupKey,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _GuidanceRecommendationImpl;

  factory GuidanceRecommendation.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return GuidanceRecommendation(
      id: jsonSerialization['id'] as int?,
      authUserId: jsonSerialization['authUserId'] as String,
      title: jsonSerialization['title'] as String,
      explanation: jsonSerialization['explanation'] as String,
      recommendationType: _iob7eclm.RecommendationType.fromJson(
        (jsonSerialization['recommendationType'] as String),
      ),
      relatedTechnologyUpdateId:
          jsonSerialization['relatedTechnologyUpdateId'] as int?,
      relatedLearningGoalId: jsonSerialization['relatedLearningGoalId'] as int?,
      suggestedAction: jsonSerialization['suggestedAction'] as String,
      priority: _i18pwu11.RecommendationPriority.fromJson(
        (jsonSerialization['priority'] as String),
      ),
      status: jsonSerialization['status'] == null
          ? null
          : _i9jahmus.RecommendationStatus.fromJson(
              (jsonSerialization['status'] as String),
            ),
      dedupKey: jsonSerialization['dedupKey'] as String,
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

  String title;

  String explanation;

  _iob7eclm.RecommendationType recommendationType;

  int? relatedTechnologyUpdateId;

  int? relatedLearningGoalId;

  String suggestedAction;

  _i18pwu11.RecommendationPriority priority;

  _i9jahmus.RecommendationStatus status;

  String dedupKey;

  DateTime createdAt;

  DateTime updatedAt;

  /// Returns a shallow copy of this [GuidanceRecommendation]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  GuidanceRecommendation copyWith({
    int? id,
    String? authUserId,
    String? title,
    String? explanation,
    _iob7eclm.RecommendationType? recommendationType,
    int? relatedTechnologyUpdateId,
    int? relatedLearningGoalId,
    String? suggestedAction,
    _i18pwu11.RecommendationPriority? priority,
    _i9jahmus.RecommendationStatus? status,
    String? dedupKey,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'GuidanceRecommendation',
      if (id != null) 'id': id,
      'authUserId': authUserId,
      'title': title,
      'explanation': explanation,
      'recommendationType': recommendationType.toJson(),
      if (relatedTechnologyUpdateId != null)
        'relatedTechnologyUpdateId': relatedTechnologyUpdateId,
      if (relatedLearningGoalId != null)
        'relatedLearningGoalId': relatedLearningGoalId,
      'suggestedAction': suggestedAction,
      'priority': priority.toJson(),
      'status': status.toJson(),
      'dedupKey': dedupKey,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'GuidanceRecommendation',
      if (id != null) 'id': id,
      'authUserId': authUserId,
      'title': title,
      'explanation': explanation,
      'recommendationType': recommendationType.toJson(),
      if (relatedTechnologyUpdateId != null)
        'relatedTechnologyUpdateId': relatedTechnologyUpdateId,
      if (relatedLearningGoalId != null)
        'relatedLearningGoalId': relatedLearningGoalId,
      'suggestedAction': suggestedAction,
      'priority': priority.toJson(),
      'status': status.toJson(),
      'dedupKey': dedupKey,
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

class _GuidanceRecommendationImpl extends GuidanceRecommendation {
  _GuidanceRecommendationImpl({
    int? id,
    required String authUserId,
    required String title,
    required String explanation,
    required _iob7eclm.RecommendationType recommendationType,
    int? relatedTechnologyUpdateId,
    int? relatedLearningGoalId,
    required String suggestedAction,
    required _i18pwu11.RecommendationPriority priority,
    _i9jahmus.RecommendationStatus? status,
    required String dedupKey,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) : super._(
         id: id,
         authUserId: authUserId,
         title: title,
         explanation: explanation,
         recommendationType: recommendationType,
         relatedTechnologyUpdateId: relatedTechnologyUpdateId,
         relatedLearningGoalId: relatedLearningGoalId,
         suggestedAction: suggestedAction,
         priority: priority,
         status: status,
         dedupKey: dedupKey,
         createdAt: createdAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [GuidanceRecommendation]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  GuidanceRecommendation copyWith({
    Object? id = _Undefined,
    String? authUserId,
    String? title,
    String? explanation,
    _iob7eclm.RecommendationType? recommendationType,
    Object? relatedTechnologyUpdateId = _Undefined,
    Object? relatedLearningGoalId = _Undefined,
    String? suggestedAction,
    _i18pwu11.RecommendationPriority? priority,
    _i9jahmus.RecommendationStatus? status,
    String? dedupKey,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return GuidanceRecommendation(
      id: id is int? ? id : this.id,
      authUserId: authUserId ?? this.authUserId,
      title: title ?? this.title,
      explanation: explanation ?? this.explanation,
      recommendationType: recommendationType ?? this.recommendationType,
      relatedTechnologyUpdateId: relatedTechnologyUpdateId is int?
          ? relatedTechnologyUpdateId
          : this.relatedTechnologyUpdateId,
      relatedLearningGoalId: relatedLearningGoalId is int?
          ? relatedLearningGoalId
          : this.relatedLearningGoalId,
      suggestedAction: suggestedAction ?? this.suggestedAction,
      priority: priority ?? this.priority,
      status: status ?? this.status,
      dedupKey: dedupKey ?? this.dedupKey,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
