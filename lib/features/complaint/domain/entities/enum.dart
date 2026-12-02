import 'package:flutter/material.dart';
import 'package:json_annotation/json_annotation.dart';

enum IssueType {
  @JsonValue('device_not_working')
  deviceNotWorking,
  @JsonValue('battery_drain')
  batteryDrain,
  @JsonValue('physical_damage')
  physicalDamage,
  @JsonValue('charging_issue')
  chargingIssue,
  @JsonValue('other')
  other,
}

extension IssueTypeExtension on IssueType {
  static IssueType fromString(String value) {
    return IssueType.values.firstWhere(
      (e) => e.toJson() == value,
      orElse: () => IssueType.other,
    );
  }

  String toJson() {
    return name.replaceAllMapped(RegExp(r'([a-z])([A-Z])'), (match) {
      return '${match.group(1)}_${match.group(2)?.toLowerCase()}';
    });
  }
  IconData get icon {
    switch (this) {
      case IssueType.deviceNotWorking:
        return Icons.device_unknown;
      case IssueType.batteryDrain:
        return Icons.battery_alert;
      case IssueType.physicalDamage:
        return Icons.broken_image;
      case IssueType.chargingIssue:
        return Icons.battery_charging_full;
      case IssueType.other:
        return Icons.more_horiz;
    }
  }
}

List<String> getIssueTypeValues() {
  return IssueType.values.map((e) => e.toJson()).toList();
}

List<IssueType> getIssueType() {
  return IssueType.values.map((e) => e).toList();
}
