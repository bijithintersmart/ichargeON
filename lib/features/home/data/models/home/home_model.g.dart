// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'home_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

HomeData _$HomeDataFromJson(Map<String, dynamic> json) => HomeData(
      devices: (json['devices'] as List<dynamic>?)
              ?.map((e) => Device.fromJson(e as Map<String, dynamic>))
              .toList() ??
          [],
      onGoingRental: json['onGoingRental'] == null
          ? null
          : OnGoingRental.fromJson(
              json['onGoingRental'] as Map<String, dynamic>),
      notifications: json['notifications'] == null
          ? null
          : Notifications.fromJson(
              json['notifications'] as Map<String, dynamic>),
      steps: (json['steps'] as List<dynamic>?)
              ?.map((e) => StepModel.fromJson(e as Map<String, dynamic>))
              .toList() ??
          [],
      userStatus: json['userStatus'] == null
          ? null
          : UserStatus.fromJson(json['userStatus'] as Map<String, dynamic>),
      verificationMethods: json['verification_methods'] == null
          ? VerficationMethods.initial
          : VerficationMethods.fromJson(
              json['verification_methods'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$HomeDataToJson(HomeData instance) => <String, dynamic>{
      'devices': instance.devices,
      'onGoingRental': instance.onGoingRental,
      'notifications': instance.notifications,
      'steps': instance.steps,
      'userStatus': instance.userStatus,
      'verification_methods': instance.verificationMethods,
    };

Device _$DeviceFromJson(Map<String, dynamic> json) => Device(
      id: (json['id'] as num?)?.toInt() ?? 0,
      deviceLocationId: (json['location_id'] as num?)?.toInt() ?? 0,
      status: json['status'] as String? ?? 'inactive',
      deviceName: json['name'] as String? ?? '',
      batteries: (json['batteries'] as num?)?.toInt() ?? 0,
      slots: (json['slots'] as num?)?.toInt() ?? 0,
      uniqueId: json['unique_id'] as String? ?? '',
      location: json['location'] == null
          ? null
          : DeviceLocation.fromJson(json['location'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$DeviceToJson(Device instance) => <String, dynamic>{
      'id': instance.id,
      'location_id': instance.deviceLocationId,
      'name': instance.deviceName,
      'status': instance.status,
      'batteries': instance.batteries,
      'slots': instance.slots,
      'unique_id': instance.uniqueId,
      'location': instance.location,
    };

DeviceLocation _$DeviceLocationFromJson(Map<String, dynamic> json) =>
    DeviceLocation(
      id: (json['id'] as num?)?.toInt() ?? 0,
      name: json['name'] as String? ?? '',
      address: json['address'] as String? ?? '',
      latitude: json['latitude'] as String? ?? '0.0',
      longitude: json['longitude'] as String? ?? '0.0',
      startTime: json['start_time'] as String? ?? '00:00 AM',
      endTime: json['end_time'] as String? ?? '00:00 PM',
    );

Map<String, dynamic> _$DeviceLocationToJson(DeviceLocation instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'address': instance.address,
      'latitude': instance.latitude,
      'longitude': instance.longitude,
      'start_time': instance.startTime,
      'end_time': instance.endTime,
    };

OnGoingRental _$OnGoingRentalFromJson(Map<String, dynamic> json) =>
    OnGoingRental(
      orderId: (json['order_id'] as num?)?.toInt() ?? 0,
      startTime: OnGoingRental._dateTimeFromJson(json['start_time'] as String),
      endTime: json['end_time'] as String?,
      startOn: json['start_on'] as String? ?? '',
      status: json['status'] as String? ?? 'ongoing',
      deviceId: json['device_id'] as String? ?? '',
      deviceType: json['device_type'] as String? ?? 'location',
      userName: json['name'] as String? ?? '',
      mobile: json['mobile'] as String? ?? '',
      netAmount: json['net_amount'] == null
          ? '0'
          : OnGoingRental._stringFromJson(json['net_amount']),
      disputes: json['disputes'] as String?,
      package: json['package'] == null
          ? null
          : RentalPackage.fromJson(json['package'] as Map<String, dynamic>),
      allowedHours: (json['allowed_hours'] as num?)?.toInt() ?? 0,
      extraHours: (json['extra_hours'] as num?)?.toInt() ?? 0,
      extraCharge: (json['extra_charge'] as num?)?.toDouble() ?? 0,
      timeUsed: json['time_used'] as String? ?? '',
      readable: json['readable'] == null
          ? null
          : Readable.fromJson(json['readable'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$OnGoingRentalToJson(OnGoingRental instance) =>
    <String, dynamic>{
      'order_id': instance.orderId,
      'start_time': OnGoingRental._dateTimeToJson(instance.startTime),
      'end_time': instance.endTime,
      'start_on': instance.startOn,
      'status': instance.status,
      'device_id': instance.deviceId,
      'device_type': instance.deviceType,
      'name': instance.userName,
      'mobile': instance.mobile,
      'net_amount': instance.netAmount,
      'disputes': instance.disputes,
      'package': instance.package,
      'allowed_hours': instance.allowedHours,
      'extra_hours': instance.extraHours,
      'extra_charge': instance.extraCharge,
      'time_used': instance.timeUsed,
      'readable': instance.readable,
    };

Readable _$ReadableFromJson(Map<String, dynamic> json) => Readable(
      totalTime: json['totalTime'] as String? ?? '',
      allowedTime: json['allowedTime'] as String? ?? '',
      overdueTime: json['overdueTime'] as String? ?? '',
    );

Map<String, dynamic> _$ReadableToJson(Readable instance) => <String, dynamic>{
      'totalTime': instance.totalTime,
      'allowedTime': instance.allowedTime,
      'overdueTime': instance.overdueTime,
    };

RentalPackage _$RentalPackageFromJson(Map<String, dynamic> json) =>
    RentalPackage(
      packageId: (json['package_id'] as num?)?.toInt() ?? 0,
      name: json['name'] as String? ?? '',
      type: json['type'] as String? ?? '',
      duration: (json['duration'] as num?)?.toInt() ?? 0,
    );

Map<String, dynamic> _$RentalPackageToJson(RentalPackage instance) =>
    <String, dynamic>{
      'package_id': instance.packageId,
      'name': instance.name,
      'type': instance.type,
      'duration': instance.duration,
    };

Notifications _$NotificationsFromJson(Map<String, dynamic> json) =>
    Notifications(
      title: json['title'] as String? ?? '',
      subTitle: json['sub_title'] as String? ?? '',
      status: json['status'] as String? ?? '',
    );

Map<String, dynamic> _$NotificationsToJson(Notifications instance) =>
    <String, dynamic>{
      'title': instance.title,
      'sub_title': instance.subTitle,
      'status': instance.status,
    };

StepModel _$StepModelFromJson(Map<String, dynamic> json) => StepModel(
      title: json['title'] as String? ?? '',
      description: json['description'] as String? ?? '',
      image: json['image'] as String? ?? '',
    );

Map<String, dynamic> _$StepModelToJson(StepModel instance) => <String, dynamic>{
      'title': instance.title,
      'description': instance.description,
      'image': instance.image,
    };

UserStatus _$UserStatusFromJson(Map<String, dynamic> json) => UserStatus(
      id: (json['id'] as num?)?.toInt() ?? 0,
      name: json['name'] as String? ?? '',
      email: json['email'] as String?,
      mobile: json['mobile'] as String? ?? '',
      avatar: json['avatar'] as String? ?? '',
      depositAmount: json['deposit_amount'] as String? ?? '0.00',
      outstandingAmount: json['outstanding_amount'] as String? ?? '0.00',
      blockStatus: json['block_status'] as bool? ?? false,
      isCorporate: json['is_corporate'] as bool? ?? true,
      status: json['status'] as String? ?? '',
      isVerified: json['is_verified'] as bool? ?? false,
      userPreferredMethod: json['user_preferred_method'] as String? ?? '',
      referelApplied: json['referel_applied'] as bool? ?? false,
      kycDetails: json['kyc_details'] == null
          ? null
          : KycDetails.fromJson(json['kyc_details'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$UserStatusToJson(UserStatus instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'email': instance.email,
      'mobile': instance.mobile,
      'avatar': instance.avatar,
      'is_corporate': instance.isCorporate,
      'deposit_amount': instance.depositAmount,
      'outstanding_amount': instance.outstandingAmount,
      'block_status': instance.blockStatus,
      'status': instance.status,
      'is_verified': instance.isVerified,
      'user_preferred_method': instance.userPreferredMethod,
      'referel_applied': instance.referelApplied,
      'kyc_details': instance.kycDetails,
    };

KycDetails _$KycDetailsFromJson(Map<String, dynamic> json) => KycDetails(
      id: (json['id'] as num?)?.toInt(),
      status: $enumDecodeNullable(_$KycStatusEnumMap, json['status']),
      rejectRemarks: json['reject_remarks'] as String?,
    );

Map<String, dynamic> _$KycDetailsToJson(KycDetails instance) =>
    <String, dynamic>{
      'id': instance.id,
      'status': _$KycStatusEnumMap[instance.status],
      'reject_remarks': instance.rejectRemarks,
    };

const _$KycStatusEnumMap = {
  KycStatus.PENDING: 'pending',
  KycStatus.REJECTED: 'rejected',
  KycStatus.VERIFIED: 'verified',
  KycStatus.PRIVILEGED: 'privileged',
};

VerficationMethods _$VerficationMethodsFromJson(Map<String, dynamic> json) =>
    VerficationMethods(
      kycEnabled: json['kyc_enable'] as bool? ?? false,
      depositEnabled: json['deposit_enable'] as bool? ?? true,
      depositAmount: (json['deposit_amount'] as num?)?.toInt() ?? 0,
    );

Map<String, dynamic> _$VerficationMethodsToJson(VerficationMethods instance) =>
    <String, dynamic>{
      'kyc_enable': instance.kycEnabled,
      'deposit_enable': instance.depositEnabled,
      'deposit_amount': instance.depositAmount,
    };
