part of 'package_bloc.dart';

@freezed
class PackageEvent with _$PackageEvent {
  const factory PackageEvent.getPackageList() = _GetPackageList;
  const factory PackageEvent.rentPackage({
    required BuildContext context,
  }) = _RentPackage;
  const factory PackageEvent.sendPackageOtp({
    required String deviceId,
    required String packageId,
    @Default(true) bool showError,
    @Default(OrderType.rentalOrder) OrderType orderType,
  }) = _SendPackageOtp;
  const factory PackageEvent.verifyOrder({
    required PaymentSuccessResponse res,
  }) = _VerifyOrder;
  const factory PackageEvent.verifyPackageOtp(
      {@Default(false) bool isPackageReturn,
      @Default(false) bool isPackageFree,
      required String otp,
      String? deviceId,
      String? packageId,
      String? rentalId,
      BuildContext? context,
      String? usedHour,
      String? totalCharge,
      @Default(OrderType.rentalOrder) OrderType orderType}) = _VerifyPackageOtp;
  const factory PackageEvent.createPackageOrder({
    required BuildContext? context,
  }) = _CreatePackageOrder;
  const factory PackageEvent.returnPackage({
    required BuildContext? context,
    required String rentalId,
    required String deviceId,
  }) = _ReturnPackage;
  const factory PackageEvent.rentFreePackage({
    required String deviceId,
    required String packageId,
    required String duration,
    required BuildContext context,
  }) = _RentFreePackage;
  const factory PackageEvent.startFreePackage({
    required String deviceId,
    required String packageId,
    required String type,
    required String userHour,
  }) = _StartFreePackage;
  const factory PackageEvent.updateSelectedPackage({
    String? packageId,
    String? amount,
    String? deviceId,
    String? deviceType,
    String? pendingAmount,
    bool? isPackageisFree,
    String? rentalId,
    String? code,
    int? selectedHours,
  }) = _UpdateSelectedPackage;
  const factory PackageEvent.clearData({
    bool? isLoading,
    String? error,
    String? otpError,
    List<PackageModel>? packageList,
    String? rentalId,
    bool? otpVerified,
    bool? otpSent,
    bool? packageReturnedStatus,
    String? selectedPackageId,
    String? selectedPackageAmount,
    String? selectedDeviceId,
    String? selectedDeviceType,
    bool? isPackageisFree,
    String? returnError,
    bool? isReturn,
    String? pendingAmount,
    bool? isProcessingPayment,
    String? orderId,
    bool? shouldPreventBackNavigation,
  }) = _ClearData;
  const factory PackageEvent.handlePaymentSuccess(
      {required PaymentSuccessResponse res,
      required BuildContext context}) = _HandlePaymentSuccess;
  const factory PackageEvent.handlePaymentFailure(
      {required BuildContext context}) = _HandlePaymentFailure;
}
