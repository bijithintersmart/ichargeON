// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'rental_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

RentalModel _$RentalModelFromJson(Map<String, dynamic> json) => RentalModel(
      id: (json['order_id'] as num).toInt(),
      startTime: DateTime.parse(json['start_time'] as String),
      status: json['status'] as String,
      netAmount: json['net_amount'] == null
          ? '0'
          : RentalModel._stringFromJson(json['net_amount']),
      dispute: json['dispute'] as String?,
      extraHour: (json['extra_hours'] as num?)?.toInt() ?? 0,
      totalTime: json['totalTime'] as String? ?? '',
      extraCharge: (json['extra_charge'] as num?)?.toDouble() ?? 0,
    );

Map<String, dynamic> _$RentalModelToJson(RentalModel instance) =>
    <String, dynamic>{
      'order_id': instance.id,
      'start_time': instance.startTime.toIso8601String(),
      'status': instance.status,
      'net_amount': instance.netAmount,
      'extra_hours': instance.extraHour,
      'dispute': instance.dispute,
      'extra_charge': instance.extraCharge,
      'totalTime': instance.totalTime,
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
