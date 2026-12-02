import 'package:json_annotation/json_annotation.dart';
import 'package:ichargeon/core/verification/user_verification.dart';
import 'package:ichargeon/features/authentication/domain/entities/enum.dart';

part 'home_model.g.dart';

@JsonSerializable()
class HomeData {
  @JsonKey(defaultValue: [])
  final List<Device> devices;
  final OnGoingRental? onGoingRental;
  final Notifications? notifications;
  @JsonKey(defaultValue: [])
  final List<StepModel> steps;
  final UserStatus? userStatus;
  @JsonKey(name: 'verification_methods')
  final VerficationMethods? verificationMethods;

  HomeData({
    this.devices = const [],
    this.onGoingRental,
    this.notifications,
    this.steps = const [],
    this.userStatus,
    this.verificationMethods = VerficationMethods.initial,
  });

  factory HomeData.fromJson(Map<String, dynamic> json) =>
      _$HomeDataFromJson(json);

  Map<String, dynamic> toJson() => _$HomeDataToJson(this);
}

@JsonSerializable()
class Device {
  @JsonKey(defaultValue: 0)
  final int id;
  @JsonKey(name: 'location_id', defaultValue: 0)
  final int deviceLocationId;
  @JsonKey(name: 'name', defaultValue: '')
  final String? deviceName;
  @JsonKey(defaultValue: 'inactive')
  final String status;
  @JsonKey(defaultValue: 0)
  final int batteries;
  @JsonKey(defaultValue: 0)
  final int slots;
  @JsonKey(name: 'unique_id', defaultValue: '')
  final String uniqueId;
  final DeviceLocation? location;

  Device({
    this.id = 0,
    this.deviceLocationId = 0,
    this.status = 'inactive',
    this.deviceName,
    this.batteries = 0,
    this.slots = 0,
    this.uniqueId = '',
    this.location,
  });

  factory Device.fromJson(Map<String, dynamic> json) => _$DeviceFromJson(json);

  Map<String, dynamic> toJson() => _$DeviceToJson(this);

  Device copyWith({
    int? id,
    int? deviceLocationId,
    String? status,
    String? deviceName,
    int? batteries,
    int? slots,
    DeviceLocation? location,
  }) {
    return Device(
      id: id ?? this.id,
      deviceLocationId: deviceLocationId ?? this.deviceLocationId,
      status: status ?? this.status,
      deviceName: deviceName ?? this.deviceName,
      batteries: batteries ?? this.batteries,
      slots: slots ?? this.slots,
      location: location ?? this.location,
    );
  }
}

@JsonSerializable()
class DeviceLocation {
  @JsonKey(defaultValue: 0)
  final int id;
  @JsonKey(defaultValue: '')
  final String name;
  @JsonKey(defaultValue: '')
  final String address;
  @JsonKey(defaultValue: '0.0')
  final String latitude;
  @JsonKey(defaultValue: '0.0')
  final String longitude;
  @JsonKey(name: 'start_time', defaultValue: '00:00 AM')
  final String startTime;
  @JsonKey(name: 'end_time', defaultValue: '00:00 PM')
  final String endTime;

  DeviceLocation({
    this.id = 0,
    this.name = '',
    this.address = '',
    this.latitude = '0.0',
    this.longitude = '0.0',
    this.startTime = '00:00 AM',
    this.endTime = '00:00 PM',
  });

  factory DeviceLocation.fromJson(Map<String, dynamic> json) =>
      _$DeviceLocationFromJson(json);

  Map<String, dynamic> toJson() => _$DeviceLocationToJson(this);
}

@JsonSerializable()
class OnGoingRental {
  @JsonKey(name: 'order_id', defaultValue: 0)
  final int orderId;

  @JsonKey(
    name: 'start_time',
    fromJson: _dateTimeFromJson,
    toJson: _dateTimeToJson,
  )
  final DateTime startTime;

  @JsonKey(name: 'end_time')
  final String? endTime;

  @JsonKey(name: 'start_on', defaultValue: '')
  final String startOn;

  @JsonKey(defaultValue: 'ongoing')
  final String status;

  @JsonKey(name: 'device_id', defaultValue: '')
  final String deviceId;

  @JsonKey(name: 'device_type', defaultValue: 'location')
  final String deviceType;

  @JsonKey(name: 'name', defaultValue: '')
  final String userName;

  @JsonKey(defaultValue: '')
  final String mobile;

  @JsonKey(name: 'net_amount', defaultValue: "0", fromJson: _stringFromJson)
  final String netAmount;

  final String? disputes;

  @JsonKey(name: 'package')
  final RentalPackage? package;

  @JsonKey(name: 'allowed_hours', defaultValue: 0)
  final int allowedHours;

  @JsonKey(name: 'extra_hours', defaultValue: 0)
  final int extraHours;

  @JsonKey(name: 'extra_charge', defaultValue: 0)
  final double extraCharge;

  @JsonKey(name: 'time_used', defaultValue: '')
  final String timeUsed;

  final Readable? readable;

  OnGoingRental({
    required this.orderId,
    required this.startTime,
    this.endTime,
    required this.startOn,
    required this.status,
    required this.deviceId,
    this.deviceType = "location",
    required this.userName,
    required this.mobile,
    required this.netAmount,
    this.disputes,
    this.package,
    required this.allowedHours,
    required this.extraHours,
    required this.extraCharge,
    required this.timeUsed,
    this.readable,
  });

  factory OnGoingRental.fromJson(Map<String, dynamic> json) =>
      _$OnGoingRentalFromJson(json);

  Map<String, dynamic> toJson() => _$OnGoingRentalToJson(this);

  static DateTime _dateTimeFromJson(String date) => DateTime.parse(date);
  static String _dateTimeToJson(DateTime date) =>
      date.toUtc().toIso8601String();

  static String _stringFromJson(dynamic data) => data.toString();
}

@JsonSerializable()
class Readable {
  @JsonKey(defaultValue: '')
  final String totalTime;
  @JsonKey(defaultValue: '')
  final String allowedTime;
  @JsonKey(defaultValue: '')
  final String overdueTime;

  Readable({
    this.totalTime = '',
    this.allowedTime = '',
    this.overdueTime = '',
  });

  factory Readable.fromJson(Map<String, dynamic> json) =>
      _$ReadableFromJson(json);

  Map<String, dynamic> toJson() => _$ReadableToJson(this);
}

@JsonSerializable()
class RentalPackage {
  @JsonKey(name: 'package_id', defaultValue: 0)
  final int packageId;
  @JsonKey(defaultValue: '')
  final String name;
  @JsonKey(defaultValue: '')
  final String type;
  @JsonKey(defaultValue: 0)
  final int duration;
  // @JsonKey(name: 'swap_limit', defaultValue: 0)
  // final int swapLimit;

  RentalPackage({
    required this.packageId,
    required this.name,
    required this.type,
    required this.duration,
    // required this.swapLimit,
  });

  factory RentalPackage.fromJson(Map<String, dynamic> json) =>
      _$RentalPackageFromJson(json);

  Map<String, dynamic> toJson() => _$RentalPackageToJson(this);
}

@JsonSerializable()
class Notifications {
  @JsonKey(defaultValue: '')
  final String title;
  @JsonKey(name: 'sub_title', defaultValue: '')
  final String subTitle;
  @JsonKey(defaultValue: '')
  final String status;

  Notifications({
    this.title = '',
    this.subTitle = '',
    this.status = '',
  });

  factory Notifications.fromJson(Map<String, dynamic> json) =>
      _$NotificationsFromJson(json);

  Map<String, dynamic> toJson() => _$NotificationsToJson(this);
}

@JsonSerializable()
class StepModel {
  @JsonKey(defaultValue: '')
  final String title;
  @JsonKey(defaultValue: '')
  final String description;
  @JsonKey(defaultValue: '')
  final String image;

  StepModel({
    this.title = '',
    this.description = '',
    this.image = '',
  });

  factory StepModel.fromJson(Map<String, dynamic> json) =>
      _$StepModelFromJson(json);

  Map<String, dynamic> toJson() => _$StepModelToJson(this);
}

@JsonSerializable()
class UserStatus {
  @JsonKey(defaultValue: 0)
  final int id;
  @JsonKey(defaultValue: '')
  final String name;
  final String? email;
  @JsonKey(defaultValue: '')
  final String mobile;
  @JsonKey(defaultValue: '')
  final String avatar;
  @JsonKey(defaultValue: true,name:"is_corporate")
  final bool isCorporate;
  @JsonKey(name: 'deposit_amount', defaultValue: '0.00')
  final String depositAmount;
  @JsonKey(name: 'outstanding_amount', defaultValue: '0.00')
  final String outstandingAmount;
  @JsonKey(name: 'block_status', defaultValue: false)
  final bool blockStatus;
  @JsonKey(defaultValue: '')
  final String status;
  @JsonKey(name: 'is_verified', defaultValue: false)
  final bool isVerified;
  @JsonKey(name: 'user_preferred_method', defaultValue: '')
  final String userPreferredMethod;
  @JsonKey(name: 'referel_applied', defaultValue: false)
  final bool referelApplied;
  // @JsonKey(name: 'swaps_remaining', defaultValue: 0)
  // final int swapsRemaining;
  // @JsonKey(name: 'can_swap', defaultValue: false)
  // final bool canSwap;
  @JsonKey(name: 'kyc_details')
  final KycDetails? kycDetails;

  UserStatus({
    required this.id,
    this.name = '',
    this.email,
    this.mobile = '',
    this.avatar = '',
    this.depositAmount = '0.00',
    this.outstandingAmount = '0.00',
    this.blockStatus = false,
    this.isCorporate = false,
    this.status = '',
    this.isVerified = false,
    this.userPreferredMethod = '',
    this.referelApplied = false,
    // this.swapsRemaining = 0,
    // this.canSwap = false,
    this.kycDetails,
  });

  factory UserStatus.fromJson(Map<String, dynamic> json) =>
      _$UserStatusFromJson(json);

  Map<String, dynamic> toJson() => _$UserStatusToJson(this);
}

@JsonSerializable()
class KycDetails {
  final int? id;
 final KycStatus? status;
  @JsonKey(name: 'reject_remarks')
  final String? rejectRemarks;

  KycDetails({this.id, this.status, this.rejectRemarks});

  factory KycDetails.fromJson(Map<String, dynamic> json) =>
      _$KycDetailsFromJson(json);

  Map<String, dynamic> toJson() => _$KycDetailsToJson(this);
}

@JsonSerializable()
class VerficationMethods {
  @JsonKey(name: "kyc_enable", defaultValue: UserVerificationMethods.KYC_ENABLED)
  final bool kycEnabled;

  @JsonKey(name: "deposit_enable",
      defaultValue: UserVerificationMethods.DEPOSIT_ENABLED)
  final bool depositEnabled;

  @JsonKey(name: 'deposit_amount', defaultValue: 0)
  final int depositAmount;

  const VerficationMethods({
    required this.kycEnabled,
    required this.depositEnabled,
    required this.depositAmount,
  });

  static const initial = VerficationMethods(
    depositEnabled: true,
    kycEnabled: true,
    depositAmount: 1500,
  );

  factory VerficationMethods.fromJson(Map<String, dynamic> json) =>
      _$VerficationMethodsFromJson(json);

  Map<String, dynamic> toJson() => _$VerficationMethodsToJson(this);
  VerficationMethods copyWith({
    bool? kycEnabled,
    bool? depositEnabled,
    int? depositAmount,
  }) {
    return VerficationMethods(
      kycEnabled: kycEnabled ?? this.kycEnabled,
      depositEnabled: depositEnabled ?? this.depositEnabled,
      depositAmount: depositAmount ?? this.depositAmount,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'kycEnabled': kycEnabled,
      'depositEnabled': depositEnabled,
      'depositAmount': depositAmount,
    };
  }
  }
