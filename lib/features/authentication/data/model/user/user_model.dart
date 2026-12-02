import 'package:json_annotation/json_annotation.dart';
import 'package:ichargeon/features/authentication/domain/entities/enum.dart';

part 'user_model.g.dart';

@JsonSerializable()
class UserModel {
  final int id;
  final String name;
  final String mobile;
  final String status;
  final String role;
  final String? email;
  final String? dob;
  final String? avatar;
  @JsonKey(name: 'deposit_amount')
  final String depositAmount;
  @JsonKey(name: 'outstanding_amount')
  final String outstandingAmount;
  @JsonKey(name: 'block_status')
  final bool blockStatus;
  @JsonKey(name: 'is_guest', defaultValue: false)
  final bool isGuest;
  @JsonKey(name: 'is_verified', defaultValue: false)
  final bool isVerified;
  @JsonKey(name: 'referel_applied', defaultValue: false)
  final bool referelApplied;
  @JsonKey(name: 'user_preferred_method')
  final String? userPreferredMethod;
  @JsonKey(name: 'device_token')
  final String? deviceToken;
  @JsonKey(defaultValue: KycStatus.PENDING)
  final KycStatus? kycStatus;

  UserModel({
    required this.id,
    required this.name,
    required this.mobile,
    required this.status,
    required this.role,
    required this.depositAmount,
    required this.outstandingAmount,
    required this.blockStatus,
    this.isGuest = false,
    this.isVerified = false,
    this.referelApplied = false,
    this.userPreferredMethod,
    this.deviceToken,
    this.email,
    this.dob,
    this.avatar,
    this.kycStatus = KycStatus.PENDING,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) =>
      _$UserModelFromJson(json);

  Map<String, dynamic> toJson() => _$UserModelToJson(this);

  UserModel copyWith({
    int? id,
    String? name,
    String? mobile,
    String? status,
    String? role,
    String? email,
    String? dob,
    String? avatar,
    String? depositAmount,
    String? outstandingAmount,
    bool? blockStatus,
    bool? isGuest,
    bool? isVerified,
    bool? referelApplied,
    String? userPreferredMethod,
    String? deviceToken,
    int? swapsUsed,
    int? swapsRemaining,
    bool? canSwap,
    String? createdAt,
    String? updatedAt,
    String? deletedAt,
    KycStatus? kycStatus,
  }) {
    return UserModel(
      id: id ?? this.id,
      name: name ?? this.name,
      mobile: mobile ?? this.mobile,
      status: status ?? this.status,
      role: role ?? this.role,
      email: email ?? this.email,
      dob: dob ?? this.dob,
      avatar: avatar ?? this.avatar,
      depositAmount: depositAmount ?? this.depositAmount,
      outstandingAmount: outstandingAmount ?? this.outstandingAmount,
      blockStatus: blockStatus ?? this.blockStatus,
      isGuest: isGuest ?? this.isGuest,
      isVerified: isVerified ?? this.isVerified,
      referelApplied: referelApplied ?? this.referelApplied,
      userPreferredMethod: userPreferredMethod ?? this.userPreferredMethod,
      deviceToken: deviceToken ?? this.deviceToken,
      kycStatus: kycStatus ?? this.kycStatus,
    );
  }
}
