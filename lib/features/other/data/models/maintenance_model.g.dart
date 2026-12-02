// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'maintenance_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MaintenanceModel _$MaintenanceModelFromJson(Map<String, dynamic> json) =>
    MaintenanceModel(
      reason: json['reason'] as String? ?? '',
      estimateData:
          MaintenanceModel._parseEstimateDate(json['estimate_date'] as String?),
      maintenanceStatus: json['maintenance_status'] as bool? ?? false,
      appVersion: json['app_version'] as String? ?? '1.0.0',
      forceUpdate: json['force_update'] as bool? ?? false,
      title: json['title'] as String? ?? '',
      footer: json['footer'] as String? ?? '',
    );

Map<String, dynamic> _$MaintenanceModelToJson(MaintenanceModel instance) =>
    <String, dynamic>{
      'reason': instance.reason,
      'maintenance_status': instance.maintenanceStatus,
      'estimate_date':
          MaintenanceModel._formatEstimateDate(instance.estimateData),
      'app_version': instance.appVersion,
      'force_update': instance.forceUpdate,
      'title': instance.title,
      'footer': instance.footer,
    };
