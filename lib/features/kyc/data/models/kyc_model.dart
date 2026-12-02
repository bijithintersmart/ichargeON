import 'package:json_annotation/json_annotation.dart';

part 'kyc_model.g.dart';

@JsonSerializable()
class KycModel {
  @JsonKey(name: 'id')
  final int id;
  @JsonKey(name: 'user_id')
  final int userId;
  @JsonKey(name: 'full_name')
  final String fullName;
  @JsonKey(name: 'photo')
  final String? photo;
  @JsonKey(name: 'proof_type')
  final String proofType;
  @JsonKey(name: 'proof_number')
  final String proofNumber;
  @JsonKey(name: 'proof_front')
  final String proofFront;
  @JsonKey(name: 'proof_back')
  final String proofBack;
  @JsonKey(name: 'status')
  final String status;
  @JsonKey(name: 'user',)
  final User? user;
  @JsonKey(
    name: 'reject_remarks',
  )
  final String? rejectRemarks;

  KycModel({
    required this.id,
    required this.userId,
    required this.fullName,
    this.photo,
    required this.proofType,
    required this.proofNumber,
    required this.proofFront,
    required this.proofBack,
    required this.status,
    this.user,
    this.rejectRemarks,
  });

  factory KycModel.fromJson(Map<String, dynamic> json) =>
      _$KycModelFromJson(json);
  Map<String, dynamic> toJson() => _$KycModelToJson(this);
}

@JsonSerializable()
class User {
  @JsonKey(name: 'id')
  final int id;
  @JsonKey(name: 'name')
  final String name;
  @JsonKey(name: 'email')
  final String? email;
  @JsonKey(name: 'mobile')
  final String mobile;

  User({
    required this.id,
    required this.name,
    this.email,
    required this.mobile,
  });

  factory User.fromJson(Map<String, dynamic> json) => _$UserFromJson(json);
  Map<String, dynamic> toJson() => _$UserToJson(this);
}
