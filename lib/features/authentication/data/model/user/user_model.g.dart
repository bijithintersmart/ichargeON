// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

UserModel _$UserModelFromJson(Map<String, dynamic> json) => UserModel(
      id: (json['id'] as num).toInt(),
      name: json['name'] as String,
      mobile: json['mobile'] as String,
      status: json['status'] as String,
      role: json['role'] as String,
      depositAmount: json['deposit_amount'] as String,
      outstandingAmount: json['outstanding_amount'] as String,
      blockStatus: json['block_status'] as bool,
      isGuest: json['is_guest'] as bool? ?? false,
      isVerified: json['is_verified'] as bool? ?? false,
      referelApplied: json['referel_applied'] as bool? ?? false,
      userPreferredMethod: json['user_preferred_method'] as String?,
      deviceToken: json['device_token'] as String?,
      email: json['email'] as String?,
      dob: json['dob'] as String?,
      avatar: json['avatar'] as String?,
      kycStatus: $enumDecodeNullable(_$KycStatusEnumMap, json['kycStatus']) ??
          KycStatus.PENDING,
    );

Map<String, dynamic> _$UserModelToJson(UserModel instance) => <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'mobile': instance.mobile,
      'status': instance.status,
      'role': instance.role,
      'email': instance.email,
      'dob': instance.dob,
      'avatar': instance.avatar,
      'deposit_amount': instance.depositAmount,
      'outstanding_amount': instance.outstandingAmount,
      'block_status': instance.blockStatus,
      'is_guest': instance.isGuest,
      'is_verified': instance.isVerified,
      'referel_applied': instance.referelApplied,
      'user_preferred_method': instance.userPreferredMethod,
      'device_token': instance.deviceToken,
      'kycStatus': _$KycStatusEnumMap[instance.kycStatus],
    };

const _$KycStatusEnumMap = {
  KycStatus.PENDING: 'pending',
  KycStatus.REJECTED: 'rejected',
  KycStatus.VERIFIED: 'verified',
  KycStatus.PRIVILEGED: 'privileged',
};
