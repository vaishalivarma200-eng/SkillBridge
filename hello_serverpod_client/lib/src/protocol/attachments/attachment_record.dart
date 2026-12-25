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
import '../attachments/attachment_category.dart' as _i700z0n3;
import '../attachments/attachment_entity_type.dart' as _ippjuyii;

abstract class AttachmentRecord
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  AttachmentRecord._({
    this.id,
    required this.authUserId,
    required this.category,
    required this.entityType,
    required this.entityId,
    required this.originalFileName,
    required this.sanitizedFileName,
    String? storageId,
    required this.storagePath,
    required this.mimeType,
    required this.sizeBytes,
    required this.contentHash,
    this.description,
    required this.createdAt,
  }) : storageId = storageId ?? 'private';

  factory AttachmentRecord({
    int? id,
    required String authUserId,
    required _i700z0n3.AttachmentCategory category,
    required _ippjuyii.AttachmentEntityType entityType,
    required int entityId,
    required String originalFileName,
    required String sanitizedFileName,
    String? storageId,
    required String storagePath,
    required String mimeType,
    required int sizeBytes,
    required String contentHash,
    String? description,
    required DateTime createdAt,
  }) = _AttachmentRecordImpl;

  factory AttachmentRecord.fromJson(Map<String, dynamic> jsonSerialization) {
    return AttachmentRecord(
      id: jsonSerialization['id'] as int?,
      authUserId: jsonSerialization['authUserId'] as String,
      category: _i700z0n3.AttachmentCategory.fromJson(
        (jsonSerialization['category'] as String),
      ),
      entityType: _ippjuyii.AttachmentEntityType.fromJson(
        (jsonSerialization['entityType'] as String),
      ),
      entityId: jsonSerialization['entityId'] as int,
      originalFileName: jsonSerialization['originalFileName'] as String,
      sanitizedFileName: jsonSerialization['sanitizedFileName'] as String,
      storageId: jsonSerialization['storageId'] as String?,
      storagePath: jsonSerialization['storagePath'] as String,
      mimeType: jsonSerialization['mimeType'] as String,
      sizeBytes: jsonSerialization['sizeBytes'] as int,
      contentHash: jsonSerialization['contentHash'] as String,
      description: jsonSerialization['description'] as String?,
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

  _i700z0n3.AttachmentCategory category;

  _ippjuyii.AttachmentEntityType entityType;

  int entityId;

  String originalFileName;

  String sanitizedFileName;

  String storageId;

  String storagePath;

  String mimeType;

  int sizeBytes;

  String contentHash;

  String? description;

  DateTime createdAt;

  /// Returns a shallow copy of this [AttachmentRecord]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  AttachmentRecord copyWith({
    int? id,
    String? authUserId,
    _i700z0n3.AttachmentCategory? category,
    _ippjuyii.AttachmentEntityType? entityType,
    int? entityId,
    String? originalFileName,
    String? sanitizedFileName,
    String? storageId,
    String? storagePath,
    String? mimeType,
    int? sizeBytes,
    String? contentHash,
    String? description,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'AttachmentRecord',
      if (id != null) 'id': id,
      'authUserId': authUserId,
      'category': category.toJson(),
      'entityType': entityType.toJson(),
      'entityId': entityId,
      'originalFileName': originalFileName,
      'sanitizedFileName': sanitizedFileName,
      'storageId': storageId,
      'storagePath': storagePath,
      'mimeType': mimeType,
      'sizeBytes': sizeBytes,
      'contentHash': contentHash,
      if (description != null) 'description': description,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'AttachmentRecord',
      if (id != null) 'id': id,
      'authUserId': authUserId,
      'category': category.toJson(),
      'entityType': entityType.toJson(),
      'entityId': entityId,
      'originalFileName': originalFileName,
      'sanitizedFileName': sanitizedFileName,
      'storageId': storageId,
      'storagePath': storagePath,
      'mimeType': mimeType,
      'sizeBytes': sizeBytes,
      'contentHash': contentHash,
      if (description != null) 'description': description,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _AttachmentRecordImpl extends AttachmentRecord {
  _AttachmentRecordImpl({
    int? id,
    required String authUserId,
    required _i700z0n3.AttachmentCategory category,
    required _ippjuyii.AttachmentEntityType entityType,
    required int entityId,
    required String originalFileName,
    required String sanitizedFileName,
    String? storageId,
    required String storagePath,
    required String mimeType,
    required int sizeBytes,
    required String contentHash,
    String? description,
    required DateTime createdAt,
  }) : super._(
         id: id,
         authUserId: authUserId,
         category: category,
         entityType: entityType,
         entityId: entityId,
         originalFileName: originalFileName,
         sanitizedFileName: sanitizedFileName,
         storageId: storageId,
         storagePath: storagePath,
         mimeType: mimeType,
         sizeBytes: sizeBytes,
         contentHash: contentHash,
         description: description,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [AttachmentRecord]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  AttachmentRecord copyWith({
    Object? id = _Undefined,
    String? authUserId,
    _i700z0n3.AttachmentCategory? category,
    _ippjuyii.AttachmentEntityType? entityType,
    int? entityId,
    String? originalFileName,
    String? sanitizedFileName,
    String? storageId,
    String? storagePath,
    String? mimeType,
    int? sizeBytes,
    String? contentHash,
    Object? description = _Undefined,
    DateTime? createdAt,
  }) {
    return AttachmentRecord(
      id: id is int? ? id : this.id,
      authUserId: authUserId ?? this.authUserId,
      category: category ?? this.category,
      entityType: entityType ?? this.entityType,
      entityId: entityId ?? this.entityId,
      originalFileName: originalFileName ?? this.originalFileName,
      sanitizedFileName: sanitizedFileName ?? this.sanitizedFileName,
      storageId: storageId ?? this.storageId,
      storagePath: storagePath ?? this.storagePath,
      mimeType: mimeType ?? this.mimeType,
      sizeBytes: sizeBytes ?? this.sizeBytes,
      contentHash: contentHash ?? this.contentHash,
      description: description is String? ? description : this.description,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
