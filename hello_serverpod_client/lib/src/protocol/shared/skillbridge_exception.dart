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

abstract class SkillBridgeException
    implements
        _isc.SerializableException,
        _isc.SerializableModel,
        _isc.ProtocolSerialization {
  SkillBridgeException._({
    required this.code,
    required this.message,
    this.field,
    bool? retryable,
  }) : retryable = retryable ?? false;

  factory SkillBridgeException({
    required String code,
    required String message,
    String? field,
    bool? retryable,
  }) = _SkillBridgeExceptionImpl;

  factory SkillBridgeException.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return SkillBridgeException(
      code: jsonSerialization['code'] as String,
      message: jsonSerialization['message'] as String,
      field: jsonSerialization['field'] as String?,
      retryable: jsonSerialization['retryable'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(jsonSerialization['retryable']),
    );
  }

  String code;

  String message;

  String? field;

  bool retryable;

  /// Returns a shallow copy of this [SkillBridgeException]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  SkillBridgeException copyWith({
    String? code,
    String? message,
    String? field,
    bool? retryable,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'SkillBridgeException',
      'code': code,
      'message': message,
      if (field != null) 'field': field,
      'retryable': retryable,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'SkillBridgeException',
      'code': code,
      'message': message,
      if (field != null) 'field': field,
      'retryable': retryable,
    };
  }

  @override
  String toString() {
    return 'SkillBridgeException(code: $code, message: $message, field: $field, retryable: $retryable)';
  }
}

class _Undefined {}

class _SkillBridgeExceptionImpl extends SkillBridgeException {
  _SkillBridgeExceptionImpl({
    required String code,
    required String message,
    String? field,
    bool? retryable,
  }) : super._(
         code: code,
         message: message,
         field: field,
         retryable: retryable,
       );

  /// Returns a shallow copy of this [SkillBridgeException]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  SkillBridgeException copyWith({
    String? code,
    String? message,
    Object? field = _Undefined,
    bool? retryable,
  }) {
    return SkillBridgeException(
      code: code ?? this.code,
      message: message ?? this.message,
      field: field is String? ? field : this.field,
      retryable: retryable ?? this.retryable,
    );
  }
}
