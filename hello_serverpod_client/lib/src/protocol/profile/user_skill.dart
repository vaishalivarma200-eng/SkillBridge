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
import '../profile/skill_evidence_type.dart' as _imjhsfbh;
import '../profile/skill_verification_status.dart' as _i7p2rhcl;

abstract class UserSkill
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  UserSkill._({
    this.id,
    required this.profileId,
    required this.authUserId,
    required this.skillName,
    required this.technologyCategory,
    required this.proficiencyDescription,
    _i7p2rhcl.SkillVerificationStatus? verificationStatus,
    _imjhsfbh.SkillEvidenceType? evidenceType,
    this.evidenceReference,
    this.evidenceDescription,
    required this.createdAt,
    required this.updatedAt,
  }) : verificationStatus =
           verificationStatus ?? _i7p2rhcl.SkillVerificationStatus.selfReported,
       evidenceType = evidenceType ?? _imjhsfbh.SkillEvidenceType.none;

  factory UserSkill({
    int? id,
    required int profileId,
    required String authUserId,
    required String skillName,
    required String technologyCategory,
    required String proficiencyDescription,
    _i7p2rhcl.SkillVerificationStatus? verificationStatus,
    _imjhsfbh.SkillEvidenceType? evidenceType,
    String? evidenceReference,
    String? evidenceDescription,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _UserSkillImpl;

  factory UserSkill.fromJson(Map<String, dynamic> jsonSerialization) {
    return UserSkill(
      id: jsonSerialization['id'] as int?,
      profileId: jsonSerialization['profileId'] as int,
      authUserId: jsonSerialization['authUserId'] as String,
      skillName: jsonSerialization['skillName'] as String,
      technologyCategory: jsonSerialization['technologyCategory'] as String,
      proficiencyDescription:
          jsonSerialization['proficiencyDescription'] as String,
      verificationStatus: jsonSerialization['verificationStatus'] == null
          ? null
          : _i7p2rhcl.SkillVerificationStatus.fromJson(
              (jsonSerialization['verificationStatus'] as String),
            ),
      evidenceType: jsonSerialization['evidenceType'] == null
          ? null
          : _imjhsfbh.SkillEvidenceType.fromJson(
              (jsonSerialization['evidenceType'] as String),
            ),
      evidenceReference: jsonSerialization['evidenceReference'] as String?,
      evidenceDescription: jsonSerialization['evidenceDescription'] as String?,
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

  int profileId;

  String authUserId;

  String skillName;

  String technologyCategory;

  String proficiencyDescription;

  _i7p2rhcl.SkillVerificationStatus verificationStatus;

  _imjhsfbh.SkillEvidenceType evidenceType;

  String? evidenceReference;

  String? evidenceDescription;

  DateTime createdAt;

  DateTime updatedAt;

  /// Returns a shallow copy of this [UserSkill]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  UserSkill copyWith({
    int? id,
    int? profileId,
    String? authUserId,
    String? skillName,
    String? technologyCategory,
    String? proficiencyDescription,
    _i7p2rhcl.SkillVerificationStatus? verificationStatus,
    _imjhsfbh.SkillEvidenceType? evidenceType,
    String? evidenceReference,
    String? evidenceDescription,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'UserSkill',
      if (id != null) 'id': id,
      'profileId': profileId,
      'authUserId': authUserId,
      'skillName': skillName,
      'technologyCategory': technologyCategory,
      'proficiencyDescription': proficiencyDescription,
      'verificationStatus': verificationStatus.toJson(),
      'evidenceType': evidenceType.toJson(),
      if (evidenceReference != null) 'evidenceReference': evidenceReference,
      if (evidenceDescription != null)
        'evidenceDescription': evidenceDescription,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'UserSkill',
      if (id != null) 'id': id,
      'profileId': profileId,
      'authUserId': authUserId,
      'skillName': skillName,
      'technologyCategory': technologyCategory,
      'proficiencyDescription': proficiencyDescription,
      'verificationStatus': verificationStatus.toJson(),
      'evidenceType': evidenceType.toJson(),
      if (evidenceReference != null) 'evidenceReference': evidenceReference,
      if (evidenceDescription != null)
        'evidenceDescription': evidenceDescription,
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

class _UserSkillImpl extends UserSkill {
  _UserSkillImpl({
    int? id,
    required int profileId,
    required String authUserId,
    required String skillName,
    required String technologyCategory,
    required String proficiencyDescription,
    _i7p2rhcl.SkillVerificationStatus? verificationStatus,
    _imjhsfbh.SkillEvidenceType? evidenceType,
    String? evidenceReference,
    String? evidenceDescription,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) : super._(
         id: id,
         profileId: profileId,
         authUserId: authUserId,
         skillName: skillName,
         technologyCategory: technologyCategory,
         proficiencyDescription: proficiencyDescription,
         verificationStatus: verificationStatus,
         evidenceType: evidenceType,
         evidenceReference: evidenceReference,
         evidenceDescription: evidenceDescription,
         createdAt: createdAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [UserSkill]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  UserSkill copyWith({
    Object? id = _Undefined,
    int? profileId,
    String? authUserId,
    String? skillName,
    String? technologyCategory,
    String? proficiencyDescription,
    _i7p2rhcl.SkillVerificationStatus? verificationStatus,
    _imjhsfbh.SkillEvidenceType? evidenceType,
    Object? evidenceReference = _Undefined,
    Object? evidenceDescription = _Undefined,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return UserSkill(
      id: id is int? ? id : this.id,
      profileId: profileId ?? this.profileId,
      authUserId: authUserId ?? this.authUserId,
      skillName: skillName ?? this.skillName,
      technologyCategory: technologyCategory ?? this.technologyCategory,
      proficiencyDescription:
          proficiencyDescription ?? this.proficiencyDescription,
      verificationStatus: verificationStatus ?? this.verificationStatus,
      evidenceType: evidenceType ?? this.evidenceType,
      evidenceReference: evidenceReference is String?
          ? evidenceReference
          : this.evidenceReference,
      evidenceDescription: evidenceDescription is String?
          ? evidenceDescription
          : this.evidenceDescription,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
