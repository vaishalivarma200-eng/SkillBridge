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
import '../technology_intelligence/evidence_status.dart' as _ih073zdh;
import '../technology_intelligence/technology_domain.dart' as _ii6jorda;

abstract class TechnologyUpdate
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  TechnologyUpdate._({
    this.id,
    required this.authUserId,
    required this.title,
    required this.summary,
    required this.content,
    required this.sourceName,
    required this.sourceUrl,
    required this.normalizedSourceUrl,
    this.publishedAt,
    required this.discoveredAt,
    required this.technologyDomain,
    required this.tags,
    this.relevanceDescription,
    _ih073zdh.EvidenceStatus? evidenceStatus,
    required this.createdAt,
    required this.updatedAt,
  }) : evidenceStatus =
           evidenceStatus ?? _ih073zdh.EvidenceStatus.sourceProvided;

  factory TechnologyUpdate({
    int? id,
    required String authUserId,
    required String title,
    required String summary,
    required String content,
    required String sourceName,
    required String sourceUrl,
    required String normalizedSourceUrl,
    DateTime? publishedAt,
    required DateTime discoveredAt,
    required _ii6jorda.TechnologyDomain technologyDomain,
    required List<String> tags,
    String? relevanceDescription,
    _ih073zdh.EvidenceStatus? evidenceStatus,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _TechnologyUpdateImpl;

  factory TechnologyUpdate.fromJson(Map<String, dynamic> jsonSerialization) {
    return TechnologyUpdate(
      id: jsonSerialization['id'] as int?,
      authUserId: jsonSerialization['authUserId'] as String,
      title: jsonSerialization['title'] as String,
      summary: jsonSerialization['summary'] as String,
      content: jsonSerialization['content'] as String,
      sourceName: jsonSerialization['sourceName'] as String,
      sourceUrl: jsonSerialization['sourceUrl'] as String,
      normalizedSourceUrl: jsonSerialization['normalizedSourceUrl'] as String,
      publishedAt: jsonSerialization['publishedAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(
              jsonSerialization['publishedAt'],
            ),
      discoveredAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['discoveredAt'],
      ),
      technologyDomain: _ii6jorda.TechnologyDomain.fromJson(
        (jsonSerialization['technologyDomain'] as String),
      ),
      tags: _irfvbxxn.Protocol().deserialize<List<String>>(
        jsonSerialization['tags'],
      ),
      relevanceDescription:
          jsonSerialization['relevanceDescription'] as String?,
      evidenceStatus: jsonSerialization['evidenceStatus'] == null
          ? null
          : _ih073zdh.EvidenceStatus.fromJson(
              (jsonSerialization['evidenceStatus'] as String),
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

  String summary;

  String content;

  String sourceName;

  String sourceUrl;

  String normalizedSourceUrl;

  DateTime? publishedAt;

  DateTime discoveredAt;

  _ii6jorda.TechnologyDomain technologyDomain;

  List<String> tags;

  String? relevanceDescription;

  _ih073zdh.EvidenceStatus evidenceStatus;

  DateTime createdAt;

  DateTime updatedAt;

  /// Returns a shallow copy of this [TechnologyUpdate]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  TechnologyUpdate copyWith({
    int? id,
    String? authUserId,
    String? title,
    String? summary,
    String? content,
    String? sourceName,
    String? sourceUrl,
    String? normalizedSourceUrl,
    DateTime? publishedAt = const _isc.$UndefinedDateTime(),
    DateTime? discoveredAt,
    _ii6jorda.TechnologyDomain? technologyDomain,
    List<String>? tags,
    String? relevanceDescription,
    _ih073zdh.EvidenceStatus? evidenceStatus,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'TechnologyUpdate',
      if (id != null) 'id': id,
      'authUserId': authUserId,
      'title': title,
      'summary': summary,
      'content': content,
      'sourceName': sourceName,
      'sourceUrl': sourceUrl,
      'normalizedSourceUrl': normalizedSourceUrl,
      if (publishedAt != null) 'publishedAt': publishedAt?.toJson(),
      'discoveredAt': discoveredAt.toJson(),
      'technologyDomain': technologyDomain.toJson(),
      'tags': tags.toJson(),
      if (relevanceDescription != null)
        'relevanceDescription': relevanceDescription,
      'evidenceStatus': evidenceStatus.toJson(),
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'TechnologyUpdate',
      if (id != null) 'id': id,
      'authUserId': authUserId,
      'title': title,
      'summary': summary,
      'content': content,
      'sourceName': sourceName,
      'sourceUrl': sourceUrl,
      'normalizedSourceUrl': normalizedSourceUrl,
      if (publishedAt != null) 'publishedAt': publishedAt?.toJson(),
      'discoveredAt': discoveredAt.toJson(),
      'technologyDomain': technologyDomain.toJson(),
      'tags': tags.toJson(),
      if (relevanceDescription != null)
        'relevanceDescription': relevanceDescription,
      'evidenceStatus': evidenceStatus.toJson(),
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

class _TechnologyUpdateImpl extends TechnologyUpdate {
  _TechnologyUpdateImpl({
    int? id,
    required String authUserId,
    required String title,
    required String summary,
    required String content,
    required String sourceName,
    required String sourceUrl,
    required String normalizedSourceUrl,
    DateTime? publishedAt,
    required DateTime discoveredAt,
    required _ii6jorda.TechnologyDomain technologyDomain,
    required List<String> tags,
    String? relevanceDescription,
    _ih073zdh.EvidenceStatus? evidenceStatus,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) : super._(
         id: id,
         authUserId: authUserId,
         title: title,
         summary: summary,
         content: content,
         sourceName: sourceName,
         sourceUrl: sourceUrl,
         normalizedSourceUrl: normalizedSourceUrl,
         publishedAt: publishedAt,
         discoveredAt: discoveredAt,
         technologyDomain: technologyDomain,
         tags: tags,
         relevanceDescription: relevanceDescription,
         evidenceStatus: evidenceStatus,
         createdAt: createdAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [TechnologyUpdate]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  TechnologyUpdate copyWith({
    Object? id = _Undefined,
    String? authUserId,
    String? title,
    String? summary,
    String? content,
    String? sourceName,
    String? sourceUrl,
    String? normalizedSourceUrl,
    DateTime? publishedAt = const _isc.$UndefinedDateTime(),
    DateTime? discoveredAt,
    _ii6jorda.TechnologyDomain? technologyDomain,
    List<String>? tags,
    Object? relevanceDescription = _Undefined,
    _ih073zdh.EvidenceStatus? evidenceStatus,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return TechnologyUpdate(
      id: id is int? ? id : this.id,
      authUserId: authUserId ?? this.authUserId,
      title: title ?? this.title,
      summary: summary ?? this.summary,
      content: content ?? this.content,
      sourceName: sourceName ?? this.sourceName,
      sourceUrl: sourceUrl ?? this.sourceUrl,
      normalizedSourceUrl: normalizedSourceUrl ?? this.normalizedSourceUrl,
      publishedAt: publishedAt is _isc.UndefinedSentinel
          ? this.publishedAt
          : publishedAt,
      discoveredAt: discoveredAt ?? this.discoveredAt,
      technologyDomain: technologyDomain ?? this.technologyDomain,
      tags: tags ?? this.tags.map((e0) => e0).toList(),
      relevanceDescription: relevanceDescription is String?
          ? relevanceDescription
          : this.relevanceDescription,
      evidenceStatus: evidenceStatus ?? this.evidenceStatus,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
