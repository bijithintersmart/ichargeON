import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:json_annotation/json_annotation.dart';

part 'rental_model.g.dart';

@JsonSerializable()
class RentalModel {
  @JsonKey(name: 'order_id')
  final int id;

  @JsonKey(name: 'start_time')
  final DateTime startTime;

  final String status;

  @JsonKey(name: 'net_amount', defaultValue: "0", fromJson: _stringFromJson)
  final String netAmount;

  @JsonKey(name: 'extra_hours', defaultValue: 0)
  final int extraHour;
  final String? dispute;
  @JsonKey(name: 'extra_charge', defaultValue: 0)
  final double extraCharge;
  @JsonKey(name: 'totalTime', defaultValue: "")
  final String totalTime;

  RentalModel({
    required this.id,
    required this.startTime,
    required this.status,
    required this.netAmount,
    required this.dispute,
    required this.extraHour,
    required this.totalTime,
    this.extraCharge = 0.00,
  });

  factory RentalModel.fromJson(Map<String, dynamic> json) =>
      _$RentalModelFromJson(json);
  Map<String, dynamic> toJson() => _$RentalModelToJson(this);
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

  RentalPackage({
    required this.packageId,
    required this.name,
    required this.type,
    required this.duration,
  });

  factory RentalPackage.fromJson(Map<String, dynamic> json) =>
      _$RentalPackageFromJson(json);

  Map<String, dynamic> toJson() => _$RentalPackageToJson(this);
}
