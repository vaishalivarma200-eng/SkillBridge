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
import '../roadmap/resource_type.dart' as _iuhwijs6;
import '../technology_intelligence/evidence_status.dart' as _ih073zdh;
import '../technology_intelligence/technology_domain.dart' as _ii6jorda;

abstract class LearningResource
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  LearningResource._({
    this.id,
    required this.authUserId,
    required this.title,
    required this.description,
    required this.resourceUrl,
    required this.normalizedResourceUrl,
    required this.resourceType,
    required this.technologyDomain,
    required this.sourceName,
    _ih073zdh.EvidenceStatus? verificationStatus,
    required this.createdAt,
    required this.updatedAt,
  }) : verificationStatus =
           verificationStatus ?? _ih073zdh.EvidenceStatus.sourceProvided;

  factory LearningResource({
    int? id,
    required String authUserId,
    required String title,
    required String description,
    required String resourceUrl,
    required String normalizedResourceUrl,
    required _iuhwijs6.ResourceType resourceType,
    required _ii6jorda.TechnologyDomain technologyDomain,
    required String sourceName,
    _ih073zdh.EvidenceStatus? verificationStatus,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _LearningResourceImpl;

  factory LearningResource.fromJson(Map<String, dynamic> jsonSerialization) {
    return LearningResource(
      id: jsonSerialization['id'] as int?,
      authUserId: jsonSerialization['authUserId'] as String,
      title: jsonSerialization['title'] as String,
      description: jsonSerialization['description'] as String,
      resourceUrl: jsonSerialization['resourceUrl'] as String,
      normalizedResourceUrl:
          jsonSerialization['normalizedResourceUrl'] as String,
      resourceType: _iuhwijs6.ResourceType.fromJson(
        (jsonSerialization['resourceType'] as String),
      ),
      technologyDomain: _ii6jorda.TechnologyDomain.fromJson(
        (jsonSerialization['technologyDomain'] as String),
      ),
      sourceName: jsonSerialization['sourceName'] as String,
      verificationStatus: jsonSerialization['verificationStatus'] == null
          ? null
          : _ih073zdh.EvidenceStatus.fromJson(
              (jsonSerialization['verificationStatus'] as String),
            ),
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

  String description;

  String resourceUrl;

  String normalizedResourceUrl;

  _iuhwijs6.ResourceType resourceType;

  _ii6jorda.TechnologyDomain technologyDomain;

  String sourceName;

  _ih073zdh.EvidenceStatus verificationStatus;

  DateTime createdAt;

  DateTime updatedAt;

  /// Returns a shallow copy of this [LearningResource]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  LearningResource copyWith({
    int? id,
    String? authUserId,
    String? title,
    String? description,
    String? resourceUrl,
    String? normalizedResourceUrl,
    _iuhwijs6.ResourceType? resourceType,
    _ii6jorda.TechnologyDomain? technologyDomain,
    String? sourceName,
    _ih073zdh.EvidenceStatus? verificationStatus,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'LearningResource',
      if (id != null) 'id': id,
      'authUserId': authUserId,
      'title': title,
      'description': description,
      'resourceUrl': resourceUrl,
      'normalizedResourceUrl': normalizedResourceUrl,
      'resourceType': resourceType.toJson(),
      'technologyDomain': technologyDomain.toJson(),
      'sourceName': sourceName,
      'verificationStatus': verificationStatus.toJson(),
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'LearningResource',
      if (id != null) 'id': id,
      'authUserId': authUserId,
      'title': title,
      'description': description,
      'resourceUrl': resourceUrl,
      'normalizedResourceUrl': normalizedResourceUrl,
      'resourceType': resourceType.toJson(),
      'technologyDomain': technologyDomain.toJson(),
      'sourceName': sourceName,
      'verificationStatus': verificationStatus.toJson(),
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

class _LearningResourceImpl extends LearningResource {
  _LearningResourceImpl({
    int? id,
    required String authUserId,
    required String title,
    required String description,
    required String resourceUrl,
    required String normalizedResourceUrl,
    required _iuhwijs6.ResourceType resourceType,
    required _ii6jorda.TechnologyDomain technologyDomain,
    required String sourceName,
    _ih073zdh.EvidenceStatus? verificationStatus,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) : super._(
         id: id,
         authUserId: authUserId,
         title: title,
         description: description,
         resourceUrl: resourceUrl,
         normalizedResourceUrl: normalizedResourceUrl,
         resourceType: resourceType,
         technologyDomain: technologyDomain,
         sourceName: sourceName,
         verificationStatus: verificationStatus,
         createdAt: createdAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [LearningResource]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  LearningResource copyWith({
    Object? id = _Undefined,
    String? authUserId,
    String? title,
    String? description,
    String? resourceUrl,
    String? normalizedResourceUrl,
    _iuhwijs6.ResourceType? resourceType,
    _ii6jorda.TechnologyDomain? technologyDomain,
    String? sourceName,
    _ih073zdh.EvidenceStatus? verificationStatus,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return LearningResource(
      id: id is int? ? id : this.id,
      authUserId: authUserId ?? this.authUserId,
      title: title ?? this.title,
      description: description ?? this.description,
      resourceUrl: resourceUrl ?? this.resourceUrl,
      normalizedResourceUrl:
          normalizedResourceUrl ?? this.normalizedResourceUrl,
      resourceType: resourceType ?? this.resourceType,
      technologyDomain: technologyDomain ?? this.technologyDomain,
      sourceName: sourceName ?? this.sourceName,
      verificationStatus: verificationStatus ?? this.verificationStatus,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
