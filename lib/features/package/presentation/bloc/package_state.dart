part of 'package_bloc.dart';

@freezed
class PackageState with _$PackageState {
  const factory PackageState({
    @Default(false) bool isLoading,
    @Default(false) bool isReturn,
    String? returnError,
    String? error,
    String? otpError,
    @Default([]) List<PackageModel> packageList,
    // String? deviceId,
    // String? packageId,
    String? rentalId,
    bool? otpVerified,
    bool? otpSent,
    bool? packageReturnedStatus,
    String? selectedPackageId,
    String? selectedPackageAmount,
    String? selectedDeviceId,
    String? selectedDeviceType,
    @Default(false) bool isSelectedPackageFree,
    String? code,
    int? selectedBatteryHour,
    String? pendingAmount,
    bool? isProcessingPayment,
    String? orderId,
    @Default(false) bool shouldPreventBackNavigation,
  }) = _PackageState;
}
