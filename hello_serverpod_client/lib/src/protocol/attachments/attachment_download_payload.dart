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
import 'dart:typed_data' as _idt;
import 'package:hello_serverpod_client/src/protocol/protocol.dart' as _irfvbxxn;
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import '../attachments/attachment_record.dart' as _ikokn2b4;

abstract class AttachmentDownloadPayload
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  AttachmentDownloadPayload._({
    required this.record,
    required this.bytes,
  });

  factory AttachmentDownloadPayload({
    required _ikokn2b4.AttachmentRecord record,
    required _idt.ByteData bytes,
  }) = _AttachmentDownloadPayloadImpl;

  factory AttachmentDownloadPayload.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return AttachmentDownloadPayload(
      record: _irfvbxxn.Protocol().deserialize<_ikokn2b4.AttachmentRecord>(
        jsonSerialization['record'],
      ),
      bytes: _isc.ByteDataJsonExtension.fromJson(jsonSerialization['bytes']),
    );
  }

  _ikokn2b4.AttachmentRecord record;

  _idt.ByteData bytes;

  /// Returns a shallow copy of this [AttachmentDownloadPayload]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  AttachmentDownloadPayload copyWith({
    _ikokn2b4.AttachmentRecord? record,
    _idt.ByteData? bytes,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'AttachmentDownloadPayload',
      'record': record.toJson(),
      'bytes': bytes.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'AttachmentDownloadPayload',
      'record': record.toJsonForProtocol(),
      'bytes': bytes.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _AttachmentDownloadPayloadImpl extends AttachmentDownloadPayload {
  _AttachmentDownloadPayloadImpl({
    required _ikokn2b4.AttachmentRecord record,
    required _idt.ByteData bytes,
  }) : super._(
         record: record,
         bytes: bytes,
       );

  /// Returns a shallow copy of this [AttachmentDownloadPayload]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  AttachmentDownloadPayload copyWith({
    _ikokn2b4.AttachmentRecord? record,
    _idt.ByteData? bytes,
  }) {
    return AttachmentDownloadPayload(
      record: record ?? this.record.copyWith(),
      bytes: bytes ?? this.bytes.clone(),
    );
  }
}
