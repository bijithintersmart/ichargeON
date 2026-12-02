import 'dart:convert';
import 'package:ichargeon/core/router/go_route.dart';

class QRDataModel {
  final String deviceId;
  final String? deviceType;
  final String routeName;
  final String previousRoute;
  final int previousIndex;
  final double? outstandingAmount;
  final String? packageId;
  final String? code;

  const QRDataModel({
    this.deviceId = '',
    this.packageId,
    this.deviceType,
    this.routeName = Routes.PACKAGE_LISTING,
    this.previousRoute = Routes.HOME,
    this.previousIndex = 0,
    this.outstandingAmount,
    this.code,
  });

  factory QRDataModel.fromJson(Map<String, dynamic> json) {
    return QRDataModel(
      deviceId: json['device_id'] ?? '',
      packageId: json['package_id'] ?? '',
      deviceType: json['device_type'] ?? '',
      routeName: json['route'] ?? Routes.PACKAGE_LISTING,
      previousIndex: json['previous_index'] ?? 0,
      code: json['code'],
      previousRoute: json['previous_route'] ?? Routes.HOME,
      outstandingAmount: json['outstanding_amount'] != null
          ? (json['outstanding_amount'] as num).toDouble()
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'device_id': deviceId,
      'route': routeName,
      'previous_route': previousRoute,
      'previous_index': previousIndex,
      'code': code,
      'outstanding_amount': outstandingAmount,
      'package_id': packageId,
    };
  }

  factory QRDataModel.fromMap(Map<String, dynamic> map) {
    return QRDataModel(
      deviceId: map['device_id'] ?? "",
      packageId: map['packageId'] ?? '',
      code: map['code'],
      deviceType: map['device_type'] ?? '',
      routeName: map['routeName'] ?? Routes.PACKAGE_LISTING,
      previousRoute: map['previousRoute'] ?? Routes.HOME,
      previousIndex: map['previousIndex'] ?? 0,
      outstandingAmount: map['outstandingAmount'] != null
          ? (map['outstandingAmount'] as num).toDouble()
          : null,
    );
  }

  QRDataModel copyWith({
    bool? enableSwap,
    String? routeName,
    String? previousRoute,
    int? previousIndex,
    double? outstandingAmount,
    int? totalSwap,
    int? currentSwap,
    String? deviceId,
    String? deviceType,
    String? packageId,
  }) {
    return QRDataModel(
      deviceId: deviceId ?? this.deviceId,
      packageId: packageId ?? this.packageId,
      deviceType: deviceType ?? this.deviceType,
      routeName: routeName ?? this.routeName,
      previousRoute: previousRoute ?? this.previousRoute,
      previousIndex: previousIndex ?? this.previousIndex,
      outstandingAmount: outstandingAmount ?? this.outstandingAmount,
    );
  }

  @override
  String toString() {
    return 'QRDataModel( routeName: $routeName, previousRoute: $previousRoute, previousIndex: $previousIndex, outstandingAmount: $outstandingAmount, packageId: $packageId)';
  }

  @override
  bool operator ==(covariant QRDataModel other) {
    if (identical(this, other)) return true;

    return other.deviceId == deviceId &&
        other.routeName == routeName &&
        other.previousRoute == previousRoute &&
        other.previousIndex == previousIndex &&
        other.outstandingAmount == outstandingAmount &&
        other.packageId == packageId;
  }

  @override
  int get hashCode {
    return deviceId.hashCode ^
        routeName.hashCode ^
        previousRoute.hashCode ^
        previousIndex.hashCode ^
        outstandingAmount.hashCode ^
        packageId.hashCode;
  }
}

class QrValidateResponse {
  final String deviceType;
  final bool isScanValid;
  final bool isCodeAvailable;
  final bool isCodeAleadyUsed;
  final int? entityId;
  final String? refferalCode;

  QrValidateResponse({
    required this.deviceType,
    this.isScanValid = false,
    this.isCodeAvailable = false,
    this.isCodeAleadyUsed = false,
    this.entityId,
    this.refferalCode,
  });

  QrValidateResponse copyWith({
    String? deviceType,
    bool? isScanValid,
    bool? isCodeAvailable,
    bool? isCodeAleadyUsed,
    int? entityId,
    String? refferalCode,
  }) {
    return QrValidateResponse(
      deviceType: deviceType ?? this.deviceType,
      isScanValid: isScanValid ?? this.isScanValid,
      isCodeAvailable: isCodeAvailable ?? this.isCodeAvailable,
      isCodeAleadyUsed: isCodeAleadyUsed ?? this.isCodeAleadyUsed,
      entityId: entityId ?? this.entityId,
      refferalCode: refferalCode ?? this.refferalCode,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'device_type': deviceType,
      'is_scan_valid': isScanValid,
      'is_code_available': isCodeAvailable,
      'is_code_already_used': isCodeAleadyUsed,
      'entity_id': entityId,
    };
  }

  factory QrValidateResponse.fromMap(Map<String, dynamic> map) {
    return QrValidateResponse(
      deviceType: map['device_type'] ?? "location",
      isScanValid: map['is_scan_valid'] as bool,
      isCodeAvailable: map['is_code_available'] ?? false,
      isCodeAleadyUsed: map['is_code_already_used'] ?? false,
      entityId: map['entity_id'] as int?,
    );
  }

  String toJson() => json.encode(toMap());

  factory QrValidateResponse.fromJson(String source) =>
      QrValidateResponse.fromMap(json.decode(source) as Map<String, dynamic>);

  @override
  String toString() {
    return 'QrValidateResponse(deviceType: $deviceType, isScanValid: $isScanValid, isCodeAvailable: $isCodeAvailable, entityId: $entityId)';
  }

  @override
  bool operator ==(covariant QrValidateResponse other) {
    if (identical(this, other)) return true;

    return other.deviceType == deviceType &&
        other.isScanValid == isScanValid &&
        other.isCodeAvailable == isCodeAvailable &&
        other.isCodeAleadyUsed == isCodeAleadyUsed &&
        other.entityId == entityId;
  }

  @override
  int get hashCode {
    return deviceType.hashCode ^
        isScanValid.hashCode ^
        isCodeAvailable.hashCode ^
        isCodeAleadyUsed.hashCode ^
        entityId.hashCode;
  }
}
