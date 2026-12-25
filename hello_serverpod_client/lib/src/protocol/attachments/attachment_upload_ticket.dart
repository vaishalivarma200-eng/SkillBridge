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

abstract class AttachmentUploadTicket
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  AttachmentUploadTicket._({
    required this.storagePath,
    required this.uploadDescription,
    required this.sanitizedFileName,
    required this.mimeType,
    required this.maxFileSizeBytes,
    required this.expiresAt,
  });

  factory AttachmentUploadTicket({
    required String storagePath,
    required String uploadDescription,
    required String sanitizedFileName,
    required String mimeType,
    required int maxFileSizeBytes,
    required DateTime expiresAt,
  }) = _AttachmentUploadTicketImpl;

  factory AttachmentUploadTicket.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return AttachmentUploadTicket(
      storagePath: jsonSerialization['storagePath'] as String,
      uploadDescription: jsonSerialization['uploadDescription'] as String,
      sanitizedFileName: jsonSerialization['sanitizedFileName'] as String,
      mimeType: jsonSerialization['mimeType'] as String,
      maxFileSizeBytes: jsonSerialization['maxFileSizeBytes'] as int,
      expiresAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['expiresAt'],
      ),
    );
  }

  String storagePath;

  String uploadDescription;

  String sanitizedFileName;

  String mimeType;

  int maxFileSizeBytes;

  DateTime expiresAt;

  /// Returns a shallow copy of this [AttachmentUploadTicket]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  AttachmentUploadTicket copyWith({
    String? storagePath,
    String? uploadDescription,
    String? sanitizedFileName,
    String? mimeType,
    int? maxFileSizeBytes,
    DateTime? expiresAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'AttachmentUploadTicket',
      'storagePath': storagePath,
      'uploadDescription': uploadDescription,
      'sanitizedFileName': sanitizedFileName,
      'mimeType': mimeType,
      'maxFileSizeBytes': maxFileSizeBytes,
      'expiresAt': expiresAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'AttachmentUploadTicket',
      'storagePath': storagePath,
      'uploadDescription': uploadDescription,
      'sanitizedFileName': sanitizedFileName,
      'mimeType': mimeType,
      'maxFileSizeBytes': maxFileSizeBytes,
      'expiresAt': expiresAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _AttachmentUploadTicketImpl extends AttachmentUploadTicket {
  _AttachmentUploadTicketImpl({
    required String storagePath,
    required String uploadDescription,
    required String sanitizedFileName,
    required String mimeType,
    required int maxFileSizeBytes,
    required DateTime expiresAt,
  }) : super._(
         storagePath: storagePath,
         uploadDescription: uploadDescription,
         sanitizedFileName: sanitizedFileName,
         mimeType: mimeType,
         maxFileSizeBytes: maxFileSizeBytes,
         expiresAt: expiresAt,
       );

  /// Returns a shallow copy of this [AttachmentUploadTicket]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  AttachmentUploadTicket copyWith({
    String? storagePath,
    String? uploadDescription,
    String? sanitizedFileName,
    String? mimeType,
    int? maxFileSizeBytes,
    DateTime? expiresAt,
  }) {
    return AttachmentUploadTicket(
      storagePath: storagePath ?? this.storagePath,
      uploadDescription: uploadDescription ?? this.uploadDescription,
      sanitizedFileName: sanitizedFileName ?? this.sanitizedFileName,
      mimeType: mimeType ?? this.mimeType,
      maxFileSizeBytes: maxFileSizeBytes ?? this.maxFileSizeBytes,
      expiresAt: expiresAt ?? this.expiresAt,
    );
  }
}
