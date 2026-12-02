enum BatteryDeviceType {
  corporate,
  local,
}

extension BatteryDeviceTypeExtension on BatteryDeviceType {
  String get label {
    switch (this) {
      case BatteryDeviceType.corporate:
        return 'Corporate';
      case BatteryDeviceType.local:
        return 'Local';
    }
  }

  String get value => name;

  bool get isCorporate => this == BatteryDeviceType.corporate;

  bool get isLocal => this == BatteryDeviceType.local;

  static BatteryDeviceType fromString(String value) {
    switch (value.toLowerCase()) {
      case 'corporate':
        return BatteryDeviceType.corporate;
      case 'location':
        return BatteryDeviceType.local;
      default:
        return BatteryDeviceType.corporate;
    }
  }

  String toJson() => value;

  static BatteryDeviceType? fromJson(String json) => fromString(json);
}
