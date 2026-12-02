// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'kyc_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

KycModel _$KycModelFromJson(Map<String, dynamic> json) => KycModel(
      id: (json['id'] as num).toInt(),
      userId: (json['user_id'] as num).toInt(),
      fullName: json['full_name'] as String,
      photo: json['photo'] as String?,
      proofType: json['proof_type'] as String,
      proofNumber: json['proof_number'] as String,
      proofFront: json['proof_front'] as String,
      proofBack: json['proof_back'] as String,
      status: json['status'] as String,
      user: json['user'] == null
          ? null
          : User.fromJson(json['user'] as Map<String, dynamic>),
      rejectRemarks: json['reject_remarks'] as String?,
    );

Map<String, dynamic> _$KycModelToJson(KycModel instance) => <String, dynamic>{
      'id': instance.id,
      'user_id': instance.userId,
      'full_name': instance.fullName,
      'photo': instance.photo,
      'proof_type': instance.proofType,
      'proof_number': instance.proofNumber,
      'proof_front': instance.proofFront,
      'proof_back': instance.proofBack,
      'status': instance.status,
      'user': instance.user,
      'reject_remarks': instance.rejectRemarks,
    };

User _$UserFromJson(Map<String, dynamic> json) => User(
      id: (json['id'] as num).toInt(),
      name: json['name'] as String,
      email: json['email'] as String?,
      mobile: json['mobile'] as String,
    );

Map<String, dynamic> _$UserToJson(User instance) => <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'email': instance.email,
      'mobile': instance.mobile,
    };
