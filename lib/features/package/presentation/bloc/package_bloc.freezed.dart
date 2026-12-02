// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'package_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$PackageEvent {
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() getPackageList,
    required TResult Function(BuildContext context) rentPackage,
    required TResult Function(String deviceId, String packageId, bool showError,
            OrderType orderType)
        sendPackageOtp,
    required TResult Function(PaymentSuccessResponse res) verifyOrder,
    required TResult Function(
            bool isPackageReturn,
            bool isPackageFree,
            String otp,
            String? deviceId,
            String? packageId,
            String? rentalId,
            BuildContext? context,
            String? usedHour,
            String? totalCharge,
            OrderType orderType)
        verifyPackageOtp,
    required TResult Function(BuildContext? context) createPackageOrder,
    required TResult Function(
            BuildContext? context, String rentalId, String deviceId)
        returnPackage,
    required TResult Function(String deviceId, String packageId,
            String duration, BuildContext context)
        rentFreePackage,
    required TResult Function(
            String deviceId, String packageId, String type, String userHour)
        startFreePackage,
    required TResult Function(
            String? packageId,
            String? amount,
            String? deviceId,
            String? deviceType,
            String? pendingAmount,
            bool? isPackageisFree,
            String? rentalId,
            String? code,
            int? selectedHours)
        updateSelectedPackage,
    required TResult Function(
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
            bool? shouldPreventBackNavigation)
        clearData,
    required TResult Function(PaymentSuccessResponse res, BuildContext context)
        handlePaymentSuccess,
    required TResult Function(BuildContext context) handlePaymentFailure,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? getPackageList,
    TResult? Function(BuildContext context)? rentPackage,
    TResult? Function(String deviceId, String packageId, bool showError,
            OrderType orderType)?
        sendPackageOtp,
    TResult? Function(PaymentSuccessResponse res)? verifyOrder,
    TResult? Function(
            bool isPackageReturn,
            bool isPackageFree,
            String otp,
            String? deviceId,
            String? packageId,
            String? rentalId,
            BuildContext? context,
            String? usedHour,
            String? totalCharge,
            OrderType orderType)?
        verifyPackageOtp,
    TResult? Function(BuildContext? context)? createPackageOrder,
    TResult? Function(BuildContext? context, String rentalId, String deviceId)?
        returnPackage,
    TResult? Function(String deviceId, String packageId, String duration,
            BuildContext context)?
        rentFreePackage,
    TResult? Function(
            String deviceId, String packageId, String type, String userHour)?
        startFreePackage,
    TResult? Function(
            String? packageId,
            String? amount,
            String? deviceId,
            String? deviceType,
            String? pendingAmount,
            bool? isPackageisFree,
            String? rentalId,
            String? code,
            int? selectedHours)?
        updateSelectedPackage,
    TResult? Function(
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
            bool? shouldPreventBackNavigation)?
        clearData,
    TResult? Function(PaymentSuccessResponse res, BuildContext context)?
        handlePaymentSuccess,
    TResult? Function(BuildContext context)? handlePaymentFailure,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? getPackageList,
    TResult Function(BuildContext context)? rentPackage,
    TResult Function(String deviceId, String packageId, bool showError,
            OrderType orderType)?
        sendPackageOtp,
    TResult Function(PaymentSuccessResponse res)? verifyOrder,
    TResult Function(
            bool isPackageReturn,
            bool isPackageFree,
            String otp,
            String? deviceId,
            String? packageId,
            String? rentalId,
            BuildContext? context,
            String? usedHour,
            String? totalCharge,
            OrderType orderType)?
        verifyPackageOtp,
    TResult Function(BuildContext? context)? createPackageOrder,
    TResult Function(BuildContext? context, String rentalId, String deviceId)?
        returnPackage,
    TResult Function(String deviceId, String packageId, String duration,
            BuildContext context)?
        rentFreePackage,
    TResult Function(
            String deviceId, String packageId, String type, String userHour)?
        startFreePackage,
    TResult Function(
            String? packageId,
            String? amount,
            String? deviceId,
            String? deviceType,
            String? pendingAmount,
            bool? isPackageisFree,
            String? rentalId,
            String? code,
            int? selectedHours)?
        updateSelectedPackage,
    TResult Function(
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
            bool? shouldPreventBackNavigation)?
        clearData,
    TResult Function(PaymentSuccessResponse res, BuildContext context)?
        handlePaymentSuccess,
    TResult Function(BuildContext context)? handlePaymentFailure,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_GetPackageList value) getPackageList,
    required TResult Function(_RentPackage value) rentPackage,
    required TResult Function(_SendPackageOtp value) sendPackageOtp,
    required TResult Function(_VerifyOrder value) verifyOrder,
    required TResult Function(_VerifyPackageOtp value) verifyPackageOtp,
    required TResult Function(_CreatePackageOrder value) createPackageOrder,
    required TResult Function(_ReturnPackage value) returnPackage,
    required TResult Function(_RentFreePackage value) rentFreePackage,
    required TResult Function(_StartFreePackage value) startFreePackage,
    required TResult Function(_UpdateSelectedPackage value)
        updateSelectedPackage,
    required TResult Function(_ClearData value) clearData,
    required TResult Function(_HandlePaymentSuccess value) handlePaymentSuccess,
    required TResult Function(_HandlePaymentFailure value) handlePaymentFailure,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_GetPackageList value)? getPackageList,
    TResult? Function(_RentPackage value)? rentPackage,
    TResult? Function(_SendPackageOtp value)? sendPackageOtp,
    TResult? Function(_VerifyOrder value)? verifyOrder,
    TResult? Function(_VerifyPackageOtp value)? verifyPackageOtp,
    TResult? Function(_CreatePackageOrder value)? createPackageOrder,
    TResult? Function(_ReturnPackage value)? returnPackage,
    TResult? Function(_RentFreePackage value)? rentFreePackage,
    TResult? Function(_StartFreePackage value)? startFreePackage,
    TResult? Function(_UpdateSelectedPackage value)? updateSelectedPackage,
    TResult? Function(_ClearData value)? clearData,
    TResult? Function(_HandlePaymentSuccess value)? handlePaymentSuccess,
    TResult? Function(_HandlePaymentFailure value)? handlePaymentFailure,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_GetPackageList value)? getPackageList,
    TResult Function(_RentPackage value)? rentPackage,
    TResult Function(_SendPackageOtp value)? sendPackageOtp,
    TResult Function(_VerifyOrder value)? verifyOrder,
    TResult Function(_VerifyPackageOtp value)? verifyPackageOtp,
    TResult Function(_CreatePackageOrder value)? createPackageOrder,
    TResult Function(_ReturnPackage value)? returnPackage,
    TResult Function(_RentFreePackage value)? rentFreePackage,
    TResult Function(_StartFreePackage value)? startFreePackage,
    TResult Function(_UpdateSelectedPackage value)? updateSelectedPackage,
    TResult Function(_ClearData value)? clearData,
    TResult Function(_HandlePaymentSuccess value)? handlePaymentSuccess,
    TResult Function(_HandlePaymentFailure value)? handlePaymentFailure,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PackageEventCopyWith<$Res> {
  factory $PackageEventCopyWith(
          PackageEvent value, $Res Function(PackageEvent) then) =
      _$PackageEventCopyWithImpl<$Res, PackageEvent>;
}

/// @nodoc
class _$PackageEventCopyWithImpl<$Res, $Val extends PackageEvent>
    implements $PackageEventCopyWith<$Res> {
  _$PackageEventCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of PackageEvent
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc
abstract class _$$GetPackageListImplCopyWith<$Res> {
  factory _$$GetPackageListImplCopyWith(_$GetPackageListImpl value,
          $Res Function(_$GetPackageListImpl) then) =
      __$$GetPackageListImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$GetPackageListImplCopyWithImpl<$Res>
    extends _$PackageEventCopyWithImpl<$Res, _$GetPackageListImpl>
    implements _$$GetPackageListImplCopyWith<$Res> {
  __$$GetPackageListImplCopyWithImpl(
      _$GetPackageListImpl _value, $Res Function(_$GetPackageListImpl) _then)
      : super(_value, _then);

  /// Create a copy of PackageEvent
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$GetPackageListImpl implements _GetPackageList {
  const _$GetPackageListImpl();

  @override
  String toString() {
    return 'PackageEvent.getPackageList()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$GetPackageListImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() getPackageList,
    required TResult Function(BuildContext context) rentPackage,
    required TResult Function(String deviceId, String packageId, bool showError,
            OrderType orderType)
        sendPackageOtp,
    required TResult Function(PaymentSuccessResponse res) verifyOrder,
    required TResult Function(
            bool isPackageReturn,
            bool isPackageFree,
            String otp,
            String? deviceId,
            String? packageId,
            String? rentalId,
            BuildContext? context,
            String? usedHour,
            String? totalCharge,
            OrderType orderType)
        verifyPackageOtp,
    required TResult Function(BuildContext? context) createPackageOrder,
    required TResult Function(
            BuildContext? context, String rentalId, String deviceId)
        returnPackage,
    required TResult Function(String deviceId, String packageId,
            String duration, BuildContext context)
        rentFreePackage,
    required TResult Function(
            String deviceId, String packageId, String type, String userHour)
        startFreePackage,
    required TResult Function(
            String? packageId,
            String? amount,
            String? deviceId,
            String? deviceType,
            String? pendingAmount,
            bool? isPackageisFree,
            String? rentalId,
            String? code,
            int? selectedHours)
        updateSelectedPackage,
    required TResult Function(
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
            bool? shouldPreventBackNavigation)
        clearData,
    required TResult Function(PaymentSuccessResponse res, BuildContext context)
        handlePaymentSuccess,
    required TResult Function(BuildContext context) handlePaymentFailure,
  }) {
    return getPackageList();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? getPackageList,
    TResult? Function(BuildContext context)? rentPackage,
    TResult? Function(String deviceId, String packageId, bool showError,
            OrderType orderType)?
        sendPackageOtp,
    TResult? Function(PaymentSuccessResponse res)? verifyOrder,
    TResult? Function(
            bool isPackageReturn,
            bool isPackageFree,
            String otp,
            String? deviceId,
            String? packageId,
            String? rentalId,
            BuildContext? context,
            String? usedHour,
            String? totalCharge,
            OrderType orderType)?
        verifyPackageOtp,
    TResult? Function(BuildContext? context)? createPackageOrder,
    TResult? Function(BuildContext? context, String rentalId, String deviceId)?
        returnPackage,
    TResult? Function(String deviceId, String packageId, String duration,
            BuildContext context)?
        rentFreePackage,
    TResult? Function(
            String deviceId, String packageId, String type, String userHour)?
        startFreePackage,
    TResult? Function(
            String? packageId,
            String? amount,
            String? deviceId,
            String? deviceType,
            String? pendingAmount,
            bool? isPackageisFree,
            String? rentalId,
            String? code,
            int? selectedHours)?
        updateSelectedPackage,
    TResult? Function(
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
            bool? shouldPreventBackNavigation)?
        clearData,
    TResult? Function(PaymentSuccessResponse res, BuildContext context)?
        handlePaymentSuccess,
    TResult? Function(BuildContext context)? handlePaymentFailure,
  }) {
    return getPackageList?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? getPackageList,
    TResult Function(BuildContext context)? rentPackage,
    TResult Function(String deviceId, String packageId, bool showError,
            OrderType orderType)?
        sendPackageOtp,
    TResult Function(PaymentSuccessResponse res)? verifyOrder,
    TResult Function(
            bool isPackageReturn,
            bool isPackageFree,
            String otp,
            String? deviceId,
            String? packageId,
            String? rentalId,
            BuildContext? context,
            String? usedHour,
            String? totalCharge,
            OrderType orderType)?
        verifyPackageOtp,
    TResult Function(BuildContext? context)? createPackageOrder,
    TResult Function(BuildContext? context, String rentalId, String deviceId)?
        returnPackage,
    TResult Function(String deviceId, String packageId, String duration,
            BuildContext context)?
        rentFreePackage,
    TResult Function(
            String deviceId, String packageId, String type, String userHour)?
        startFreePackage,
    TResult Function(
            String? packageId,
            String? amount,
            String? deviceId,
            String? deviceType,
            String? pendingAmount,
            bool? isPackageisFree,
            String? rentalId,
            String? code,
            int? selectedHours)?
        updateSelectedPackage,
    TResult Function(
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
            bool? shouldPreventBackNavigation)?
        clearData,
    TResult Function(PaymentSuccessResponse res, BuildContext context)?
        handlePaymentSuccess,
    TResult Function(BuildContext context)? handlePaymentFailure,
    required TResult orElse(),
  }) {
    if (getPackageList != null) {
      return getPackageList();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_GetPackageList value) getPackageList,
    required TResult Function(_RentPackage value) rentPackage,
    required TResult Function(_SendPackageOtp value) sendPackageOtp,
    required TResult Function(_VerifyOrder value) verifyOrder,
    required TResult Function(_VerifyPackageOtp value) verifyPackageOtp,
    required TResult Function(_CreatePackageOrder value) createPackageOrder,
    required TResult Function(_ReturnPackage value) returnPackage,
    required TResult Function(_RentFreePackage value) rentFreePackage,
    required TResult Function(_StartFreePackage value) startFreePackage,
    required TResult Function(_UpdateSelectedPackage value)
        updateSelectedPackage,
    required TResult Function(_ClearData value) clearData,
    required TResult Function(_HandlePaymentSuccess value) handlePaymentSuccess,
    required TResult Function(_HandlePaymentFailure value) handlePaymentFailure,
  }) {
    return getPackageList(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_GetPackageList value)? getPackageList,
    TResult? Function(_RentPackage value)? rentPackage,
    TResult? Function(_SendPackageOtp value)? sendPackageOtp,
    TResult? Function(_VerifyOrder value)? verifyOrder,
    TResult? Function(_VerifyPackageOtp value)? verifyPackageOtp,
    TResult? Function(_CreatePackageOrder value)? createPackageOrder,
    TResult? Function(_ReturnPackage value)? returnPackage,
    TResult? Function(_RentFreePackage value)? rentFreePackage,
    TResult? Function(_StartFreePackage value)? startFreePackage,
    TResult? Function(_UpdateSelectedPackage value)? updateSelectedPackage,
    TResult? Function(_ClearData value)? clearData,
    TResult? Function(_HandlePaymentSuccess value)? handlePaymentSuccess,
    TResult? Function(_HandlePaymentFailure value)? handlePaymentFailure,
  }) {
    return getPackageList?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_GetPackageList value)? getPackageList,
    TResult Function(_RentPackage value)? rentPackage,
    TResult Function(_SendPackageOtp value)? sendPackageOtp,
    TResult Function(_VerifyOrder value)? verifyOrder,
    TResult Function(_VerifyPackageOtp value)? verifyPackageOtp,
    TResult Function(_CreatePackageOrder value)? createPackageOrder,
    TResult Function(_ReturnPackage value)? returnPackage,
    TResult Function(_RentFreePackage value)? rentFreePackage,
    TResult Function(_StartFreePackage value)? startFreePackage,
    TResult Function(_UpdateSelectedPackage value)? updateSelectedPackage,
    TResult Function(_ClearData value)? clearData,
    TResult Function(_HandlePaymentSuccess value)? handlePaymentSuccess,
    TResult Function(_HandlePaymentFailure value)? handlePaymentFailure,
    required TResult orElse(),
  }) {
    if (getPackageList != null) {
      return getPackageList(this);
    }
    return orElse();
  }
}

abstract class _GetPackageList implements PackageEvent {
  const factory _GetPackageList() = _$GetPackageListImpl;
}

/// @nodoc
abstract class _$$RentPackageImplCopyWith<$Res> {
  factory _$$RentPackageImplCopyWith(
          _$RentPackageImpl value, $Res Function(_$RentPackageImpl) then) =
      __$$RentPackageImplCopyWithImpl<$Res>;
  @useResult
  $Res call({BuildContext context});
}

/// @nodoc
class __$$RentPackageImplCopyWithImpl<$Res>
    extends _$PackageEventCopyWithImpl<$Res, _$RentPackageImpl>
    implements _$$RentPackageImplCopyWith<$Res> {
  __$$RentPackageImplCopyWithImpl(
      _$RentPackageImpl _value, $Res Function(_$RentPackageImpl) _then)
      : super(_value, _then);

  /// Create a copy of PackageEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? context = null,
  }) {
    return _then(_$RentPackageImpl(
      context: null == context
          ? _value.context
          : context // ignore: cast_nullable_to_non_nullable
              as BuildContext,
    ));
  }
}

/// @nodoc

class _$RentPackageImpl implements _RentPackage {
  const _$RentPackageImpl({required this.context});

  @override
  final BuildContext context;

  @override
  String toString() {
    return 'PackageEvent.rentPackage(context: $context)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$RentPackageImpl &&
            (identical(other.context, context) || other.context == context));
  }

  @override
  int get hashCode => Object.hash(runtimeType, context);

  /// Create a copy of PackageEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$RentPackageImplCopyWith<_$RentPackageImpl> get copyWith =>
      __$$RentPackageImplCopyWithImpl<_$RentPackageImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() getPackageList,
    required TResult Function(BuildContext context) rentPackage,
    required TResult Function(String deviceId, String packageId, bool showError,
            OrderType orderType)
        sendPackageOtp,
    required TResult Function(PaymentSuccessResponse res) verifyOrder,
    required TResult Function(
            bool isPackageReturn,
            bool isPackageFree,
            String otp,
            String? deviceId,
            String? packageId,
            String? rentalId,
            BuildContext? context,
            String? usedHour,
            String? totalCharge,
            OrderType orderType)
        verifyPackageOtp,
    required TResult Function(BuildContext? context) createPackageOrder,
    required TResult Function(
            BuildContext? context, String rentalId, String deviceId)
        returnPackage,
    required TResult Function(String deviceId, String packageId,
            String duration, BuildContext context)
        rentFreePackage,
    required TResult Function(
            String deviceId, String packageId, String type, String userHour)
        startFreePackage,
    required TResult Function(
            String? packageId,
            String? amount,
            String? deviceId,
            String? deviceType,
            String? pendingAmount,
            bool? isPackageisFree,
            String? rentalId,
            String? code,
            int? selectedHours)
        updateSelectedPackage,
    required TResult Function(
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
            bool? shouldPreventBackNavigation)
        clearData,
    required TResult Function(PaymentSuccessResponse res, BuildContext context)
        handlePaymentSuccess,
    required TResult Function(BuildContext context) handlePaymentFailure,
  }) {
    return rentPackage(context);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? getPackageList,
    TResult? Function(BuildContext context)? rentPackage,
    TResult? Function(String deviceId, String packageId, bool showError,
            OrderType orderType)?
        sendPackageOtp,
    TResult? Function(PaymentSuccessResponse res)? verifyOrder,
    TResult? Function(
            bool isPackageReturn,
            bool isPackageFree,
            String otp,
            String? deviceId,
            String? packageId,
            String? rentalId,
            BuildContext? context,
            String? usedHour,
            String? totalCharge,
            OrderType orderType)?
        verifyPackageOtp,
    TResult? Function(BuildContext? context)? createPackageOrder,
    TResult? Function(BuildContext? context, String rentalId, String deviceId)?
        returnPackage,
    TResult? Function(String deviceId, String packageId, String duration,
            BuildContext context)?
        rentFreePackage,
    TResult? Function(
            String deviceId, String packageId, String type, String userHour)?
        startFreePackage,
    TResult? Function(
            String? packageId,
            String? amount,
            String? deviceId,
            String? deviceType,
            String? pendingAmount,
            bool? isPackageisFree,
            String? rentalId,
            String? code,
            int? selectedHours)?
        updateSelectedPackage,
    TResult? Function(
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
            bool? shouldPreventBackNavigation)?
        clearData,
    TResult? Function(PaymentSuccessResponse res, BuildContext context)?
        handlePaymentSuccess,
    TResult? Function(BuildContext context)? handlePaymentFailure,
  }) {
    return rentPackage?.call(context);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? getPackageList,
    TResult Function(BuildContext context)? rentPackage,
    TResult Function(String deviceId, String packageId, bool showError,
            OrderType orderType)?
        sendPackageOtp,
    TResult Function(PaymentSuccessResponse res)? verifyOrder,
    TResult Function(
            bool isPackageReturn,
            bool isPackageFree,
            String otp,
            String? deviceId,
            String? packageId,
            String? rentalId,
            BuildContext? context,
            String? usedHour,
            String? totalCharge,
            OrderType orderType)?
        verifyPackageOtp,
    TResult Function(BuildContext? context)? createPackageOrder,
    TResult Function(BuildContext? context, String rentalId, String deviceId)?
        returnPackage,
    TResult Function(String deviceId, String packageId, String duration,
            BuildContext context)?
        rentFreePackage,
    TResult Function(
            String deviceId, String packageId, String type, String userHour)?
        startFreePackage,
    TResult Function(
            String? packageId,
            String? amount,
            String? deviceId,
            String? deviceType,
            String? pendingAmount,
            bool? isPackageisFree,
            String? rentalId,
            String? code,
            int? selectedHours)?
        updateSelectedPackage,
    TResult Function(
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
            bool? shouldPreventBackNavigation)?
        clearData,
    TResult Function(PaymentSuccessResponse res, BuildContext context)?
        handlePaymentSuccess,
    TResult Function(BuildContext context)? handlePaymentFailure,
    required TResult orElse(),
  }) {
    if (rentPackage != null) {
      return rentPackage(context);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_GetPackageList value) getPackageList,
    required TResult Function(_RentPackage value) rentPackage,
    required TResult Function(_SendPackageOtp value) sendPackageOtp,
    required TResult Function(_VerifyOrder value) verifyOrder,
    required TResult Function(_VerifyPackageOtp value) verifyPackageOtp,
    required TResult Function(_CreatePackageOrder value) createPackageOrder,
    required TResult Function(_ReturnPackage value) returnPackage,
    required TResult Function(_RentFreePackage value) rentFreePackage,
    required TResult Function(_StartFreePackage value) startFreePackage,
    required TResult Function(_UpdateSelectedPackage value)
        updateSelectedPackage,
    required TResult Function(_ClearData value) clearData,
    required TResult Function(_HandlePaymentSuccess value) handlePaymentSuccess,
    required TResult Function(_HandlePaymentFailure value) handlePaymentFailure,
  }) {
    return rentPackage(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_GetPackageList value)? getPackageList,
    TResult? Function(_RentPackage value)? rentPackage,
    TResult? Function(_SendPackageOtp value)? sendPackageOtp,
    TResult? Function(_VerifyOrder value)? verifyOrder,
    TResult? Function(_VerifyPackageOtp value)? verifyPackageOtp,
    TResult? Function(_CreatePackageOrder value)? createPackageOrder,
    TResult? Function(_ReturnPackage value)? returnPackage,
    TResult? Function(_RentFreePackage value)? rentFreePackage,
    TResult? Function(_StartFreePackage value)? startFreePackage,
    TResult? Function(_UpdateSelectedPackage value)? updateSelectedPackage,
    TResult? Function(_ClearData value)? clearData,
    TResult? Function(_HandlePaymentSuccess value)? handlePaymentSuccess,
    TResult? Function(_HandlePaymentFailure value)? handlePaymentFailure,
  }) {
    return rentPackage?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_GetPackageList value)? getPackageList,
    TResult Function(_RentPackage value)? rentPackage,
    TResult Function(_SendPackageOtp value)? sendPackageOtp,
    TResult Function(_VerifyOrder value)? verifyOrder,
    TResult Function(_VerifyPackageOtp value)? verifyPackageOtp,
    TResult Function(_CreatePackageOrder value)? createPackageOrder,
    TResult Function(_ReturnPackage value)? returnPackage,
    TResult Function(_RentFreePackage value)? rentFreePackage,
    TResult Function(_StartFreePackage value)? startFreePackage,
    TResult Function(_UpdateSelectedPackage value)? updateSelectedPackage,
    TResult Function(_ClearData value)? clearData,
    TResult Function(_HandlePaymentSuccess value)? handlePaymentSuccess,
    TResult Function(_HandlePaymentFailure value)? handlePaymentFailure,
    required TResult orElse(),
  }) {
    if (rentPackage != null) {
      return rentPackage(this);
    }
    return orElse();
  }
}

abstract class _RentPackage implements PackageEvent {
  const factory _RentPackage({required final BuildContext context}) =
      _$RentPackageImpl;

  BuildContext get context;

  /// Create a copy of PackageEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$RentPackageImplCopyWith<_$RentPackageImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$SendPackageOtpImplCopyWith<$Res> {
  factory _$$SendPackageOtpImplCopyWith(_$SendPackageOtpImpl value,
          $Res Function(_$SendPackageOtpImpl) then) =
      __$$SendPackageOtpImplCopyWithImpl<$Res>;
  @useResult
  $Res call(
      {String deviceId, String packageId, bool showError, OrderType orderType});
}

/// @nodoc
class __$$SendPackageOtpImplCopyWithImpl<$Res>
    extends _$PackageEventCopyWithImpl<$Res, _$SendPackageOtpImpl>
    implements _$$SendPackageOtpImplCopyWith<$Res> {
  __$$SendPackageOtpImplCopyWithImpl(
      _$SendPackageOtpImpl _value, $Res Function(_$SendPackageOtpImpl) _then)
      : super(_value, _then);

  /// Create a copy of PackageEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? deviceId = null,
    Object? packageId = null,
    Object? showError = null,
    Object? orderType = null,
  }) {
    return _then(_$SendPackageOtpImpl(
      deviceId: null == deviceId
          ? _value.deviceId
          : deviceId // ignore: cast_nullable_to_non_nullable
              as String,
      packageId: null == packageId
          ? _value.packageId
          : packageId // ignore: cast_nullable_to_non_nullable
              as String,
      showError: null == showError
          ? _value.showError
          : showError // ignore: cast_nullable_to_non_nullable
              as bool,
      orderType: null == orderType
          ? _value.orderType
          : orderType // ignore: cast_nullable_to_non_nullable
              as OrderType,
    ));
  }
}

/// @nodoc

class _$SendPackageOtpImpl implements _SendPackageOtp {
  const _$SendPackageOtpImpl(
      {required this.deviceId,
      required this.packageId,
      this.showError = true,
      this.orderType = OrderType.rentalOrder});

  @override
  final String deviceId;
  @override
  final String packageId;
  @override
  @JsonKey()
  final bool showError;
  @override
  @JsonKey()
  final OrderType orderType;

  @override
  String toString() {
    return 'PackageEvent.sendPackageOtp(deviceId: $deviceId, packageId: $packageId, showError: $showError, orderType: $orderType)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SendPackageOtpImpl &&
            (identical(other.deviceId, deviceId) ||
                other.deviceId == deviceId) &&
            (identical(other.packageId, packageId) ||
                other.packageId == packageId) &&
            (identical(other.showError, showError) ||
                other.showError == showError) &&
            (identical(other.orderType, orderType) ||
                other.orderType == orderType));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, deviceId, packageId, showError, orderType);

  /// Create a copy of PackageEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SendPackageOtpImplCopyWith<_$SendPackageOtpImpl> get copyWith =>
      __$$SendPackageOtpImplCopyWithImpl<_$SendPackageOtpImpl>(
          this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() getPackageList,
    required TResult Function(BuildContext context) rentPackage,
    required TResult Function(String deviceId, String packageId, bool showError,
            OrderType orderType)
        sendPackageOtp,
    required TResult Function(PaymentSuccessResponse res) verifyOrder,
    required TResult Function(
            bool isPackageReturn,
            bool isPackageFree,
            String otp,
            String? deviceId,
            String? packageId,
            String? rentalId,
            BuildContext? context,
            String? usedHour,
            String? totalCharge,
            OrderType orderType)
        verifyPackageOtp,
    required TResult Function(BuildContext? context) createPackageOrder,
    required TResult Function(
            BuildContext? context, String rentalId, String deviceId)
        returnPackage,
    required TResult Function(String deviceId, String packageId,
            String duration, BuildContext context)
        rentFreePackage,
    required TResult Function(
            String deviceId, String packageId, String type, String userHour)
        startFreePackage,
    required TResult Function(
            String? packageId,
            String? amount,
            String? deviceId,
            String? deviceType,
            String? pendingAmount,
            bool? isPackageisFree,
            String? rentalId,
            String? code,
            int? selectedHours)
        updateSelectedPackage,
    required TResult Function(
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
            bool? shouldPreventBackNavigation)
        clearData,
    required TResult Function(PaymentSuccessResponse res, BuildContext context)
        handlePaymentSuccess,
    required TResult Function(BuildContext context) handlePaymentFailure,
  }) {
    return sendPackageOtp(deviceId, packageId, showError, orderType);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? getPackageList,
    TResult? Function(BuildContext context)? rentPackage,
    TResult? Function(String deviceId, String packageId, bool showError,
            OrderType orderType)?
        sendPackageOtp,
    TResult? Function(PaymentSuccessResponse res)? verifyOrder,
    TResult? Function(
            bool isPackageReturn,
            bool isPackageFree,
            String otp,
            String? deviceId,
            String? packageId,
            String? rentalId,
            BuildContext? context,
            String? usedHour,
            String? totalCharge,
            OrderType orderType)?
        verifyPackageOtp,
    TResult? Function(BuildContext? context)? createPackageOrder,
    TResult? Function(BuildContext? context, String rentalId, String deviceId)?
        returnPackage,
    TResult? Function(String deviceId, String packageId, String duration,
            BuildContext context)?
        rentFreePackage,
    TResult? Function(
            String deviceId, String packageId, String type, String userHour)?
        startFreePackage,
    TResult? Function(
            String? packageId,
            String? amount,
            String? deviceId,
            String? deviceType,
            String? pendingAmount,
            bool? isPackageisFree,
            String? rentalId,
            String? code,
            int? selectedHours)?
        updateSelectedPackage,
    TResult? Function(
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
            bool? shouldPreventBackNavigation)?
        clearData,
    TResult? Function(PaymentSuccessResponse res, BuildContext context)?
        handlePaymentSuccess,
    TResult? Function(BuildContext context)? handlePaymentFailure,
  }) {
    return sendPackageOtp?.call(deviceId, packageId, showError, orderType);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? getPackageList,
    TResult Function(BuildContext context)? rentPackage,
    TResult Function(String deviceId, String packageId, bool showError,
            OrderType orderType)?
        sendPackageOtp,
    TResult Function(PaymentSuccessResponse res)? verifyOrder,
    TResult Function(
            bool isPackageReturn,
            bool isPackageFree,
            String otp,
            String? deviceId,
            String? packageId,
            String? rentalId,
            BuildContext? context,
            String? usedHour,
            String? totalCharge,
            OrderType orderType)?
        verifyPackageOtp,
    TResult Function(BuildContext? context)? createPackageOrder,
    TResult Function(BuildContext? context, String rentalId, String deviceId)?
        returnPackage,
    TResult Function(String deviceId, String packageId, String duration,
            BuildContext context)?
        rentFreePackage,
    TResult Function(
            String deviceId, String packageId, String type, String userHour)?
        startFreePackage,
    TResult Function(
            String? packageId,
            String? amount,
            String? deviceId,
            String? deviceType,
            String? pendingAmount,
            bool? isPackageisFree,
            String? rentalId,
            String? code,
            int? selectedHours)?
        updateSelectedPackage,
    TResult Function(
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
            bool? shouldPreventBackNavigation)?
        clearData,
    TResult Function(PaymentSuccessResponse res, BuildContext context)?
        handlePaymentSuccess,
    TResult Function(BuildContext context)? handlePaymentFailure,
    required TResult orElse(),
  }) {
    if (sendPackageOtp != null) {
      return sendPackageOtp(deviceId, packageId, showError, orderType);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_GetPackageList value) getPackageList,
    required TResult Function(_RentPackage value) rentPackage,
    required TResult Function(_SendPackageOtp value) sendPackageOtp,
    required TResult Function(_VerifyOrder value) verifyOrder,
    required TResult Function(_VerifyPackageOtp value) verifyPackageOtp,
    required TResult Function(_CreatePackageOrder value) createPackageOrder,
    required TResult Function(_ReturnPackage value) returnPackage,
    required TResult Function(_RentFreePackage value) rentFreePackage,
    required TResult Function(_StartFreePackage value) startFreePackage,
    required TResult Function(_UpdateSelectedPackage value)
        updateSelectedPackage,
    required TResult Function(_ClearData value) clearData,
    required TResult Function(_HandlePaymentSuccess value) handlePaymentSuccess,
    required TResult Function(_HandlePaymentFailure value) handlePaymentFailure,
  }) {
    return sendPackageOtp(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_GetPackageList value)? getPackageList,
    TResult? Function(_RentPackage value)? rentPackage,
    TResult? Function(_SendPackageOtp value)? sendPackageOtp,
    TResult? Function(_VerifyOrder value)? verifyOrder,
    TResult? Function(_VerifyPackageOtp value)? verifyPackageOtp,
    TResult? Function(_CreatePackageOrder value)? createPackageOrder,
    TResult? Function(_ReturnPackage value)? returnPackage,
    TResult? Function(_RentFreePackage value)? rentFreePackage,
    TResult? Function(_StartFreePackage value)? startFreePackage,
    TResult? Function(_UpdateSelectedPackage value)? updateSelectedPackage,
    TResult? Function(_ClearData value)? clearData,
    TResult? Function(_HandlePaymentSuccess value)? handlePaymentSuccess,
    TResult? Function(_HandlePaymentFailure value)? handlePaymentFailure,
  }) {
    return sendPackageOtp?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_GetPackageList value)? getPackageList,
    TResult Function(_RentPackage value)? rentPackage,
    TResult Function(_SendPackageOtp value)? sendPackageOtp,
    TResult Function(_VerifyOrder value)? verifyOrder,
    TResult Function(_VerifyPackageOtp value)? verifyPackageOtp,
    TResult Function(_CreatePackageOrder value)? createPackageOrder,
    TResult Function(_ReturnPackage value)? returnPackage,
    TResult Function(_RentFreePackage value)? rentFreePackage,
    TResult Function(_StartFreePackage value)? startFreePackage,
    TResult Function(_UpdateSelectedPackage value)? updateSelectedPackage,
    TResult Function(_ClearData value)? clearData,
    TResult Function(_HandlePaymentSuccess value)? handlePaymentSuccess,
    TResult Function(_HandlePaymentFailure value)? handlePaymentFailure,
    required TResult orElse(),
  }) {
    if (sendPackageOtp != null) {
      return sendPackageOtp(this);
    }
    return orElse();
  }
}

abstract class _SendPackageOtp implements PackageEvent {
  const factory _SendPackageOtp(
      {required final String deviceId,
      required final String packageId,
      final bool showError,
      final OrderType orderType}) = _$SendPackageOtpImpl;

  String get deviceId;
  String get packageId;
  bool get showError;
  OrderType get orderType;

  /// Create a copy of PackageEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SendPackageOtpImplCopyWith<_$SendPackageOtpImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$VerifyOrderImplCopyWith<$Res> {
  factory _$$VerifyOrderImplCopyWith(
          _$VerifyOrderImpl value, $Res Function(_$VerifyOrderImpl) then) =
      __$$VerifyOrderImplCopyWithImpl<$Res>;
  @useResult
  $Res call({PaymentSuccessResponse res});
}

/// @nodoc
class __$$VerifyOrderImplCopyWithImpl<$Res>
    extends _$PackageEventCopyWithImpl<$Res, _$VerifyOrderImpl>
    implements _$$VerifyOrderImplCopyWith<$Res> {
  __$$VerifyOrderImplCopyWithImpl(
      _$VerifyOrderImpl _value, $Res Function(_$VerifyOrderImpl) _then)
      : super(_value, _then);

  /// Create a copy of PackageEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? res = null,
  }) {
    return _then(_$VerifyOrderImpl(
      res: null == res
          ? _value.res
          : res // ignore: cast_nullable_to_non_nullable
              as PaymentSuccessResponse,
    ));
  }
}

/// @nodoc

class _$VerifyOrderImpl implements _VerifyOrder {
  const _$VerifyOrderImpl({required this.res});

  @override
  final PaymentSuccessResponse res;

  @override
  String toString() {
    return 'PackageEvent.verifyOrder(res: $res)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$VerifyOrderImpl &&
            (identical(other.res, res) || other.res == res));
  }

  @override
  int get hashCode => Object.hash(runtimeType, res);

  /// Create a copy of PackageEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$VerifyOrderImplCopyWith<_$VerifyOrderImpl> get copyWith =>
      __$$VerifyOrderImplCopyWithImpl<_$VerifyOrderImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() getPackageList,
    required TResult Function(BuildContext context) rentPackage,
    required TResult Function(String deviceId, String packageId, bool showError,
            OrderType orderType)
        sendPackageOtp,
    required TResult Function(PaymentSuccessResponse res) verifyOrder,
    required TResult Function(
            bool isPackageReturn,
            bool isPackageFree,
            String otp,
            String? deviceId,
            String? packageId,
            String? rentalId,
            BuildContext? context,
            String? usedHour,
            String? totalCharge,
            OrderType orderType)
        verifyPackageOtp,
    required TResult Function(BuildContext? context) createPackageOrder,
    required TResult Function(
            BuildContext? context, String rentalId, String deviceId)
        returnPackage,
    required TResult Function(String deviceId, String packageId,
            String duration, BuildContext context)
        rentFreePackage,
    required TResult Function(
            String deviceId, String packageId, String type, String userHour)
        startFreePackage,
    required TResult Function(
            String? packageId,
            String? amount,
            String? deviceId,
            String? deviceType,
            String? pendingAmount,
            bool? isPackageisFree,
            String? rentalId,
            String? code,
            int? selectedHours)
        updateSelectedPackage,
    required TResult Function(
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
            bool? shouldPreventBackNavigation)
        clearData,
    required TResult Function(PaymentSuccessResponse res, BuildContext context)
        handlePaymentSuccess,
    required TResult Function(BuildContext context) handlePaymentFailure,
  }) {
    return verifyOrder(res);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? getPackageList,
    TResult? Function(BuildContext context)? rentPackage,
    TResult? Function(String deviceId, String packageId, bool showError,
            OrderType orderType)?
        sendPackageOtp,
    TResult? Function(PaymentSuccessResponse res)? verifyOrder,
    TResult? Function(
            bool isPackageReturn,
            bool isPackageFree,
            String otp,
            String? deviceId,
            String? packageId,
            String? rentalId,
            BuildContext? context,
            String? usedHour,
            String? totalCharge,
            OrderType orderType)?
        verifyPackageOtp,
    TResult? Function(BuildContext? context)? createPackageOrder,
    TResult? Function(BuildContext? context, String rentalId, String deviceId)?
        returnPackage,
    TResult? Function(String deviceId, String packageId, String duration,
            BuildContext context)?
        rentFreePackage,
    TResult? Function(
            String deviceId, String packageId, String type, String userHour)?
        startFreePackage,
    TResult? Function(
            String? packageId,
            String? amount,
            String? deviceId,
            String? deviceType,
            String? pendingAmount,
            bool? isPackageisFree,
            String? rentalId,
            String? code,
            int? selectedHours)?
        updateSelectedPackage,
    TResult? Function(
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
            bool? shouldPreventBackNavigation)?
        clearData,
    TResult? Function(PaymentSuccessResponse res, BuildContext context)?
        handlePaymentSuccess,
    TResult? Function(BuildContext context)? handlePaymentFailure,
  }) {
    return verifyOrder?.call(res);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? getPackageList,
    TResult Function(BuildContext context)? rentPackage,
    TResult Function(String deviceId, String packageId, bool showError,
            OrderType orderType)?
        sendPackageOtp,
    TResult Function(PaymentSuccessResponse res)? verifyOrder,
    TResult Function(
            bool isPackageReturn,
            bool isPackageFree,
            String otp,
            String? deviceId,
            String? packageId,
            String? rentalId,
            BuildContext? context,
            String? usedHour,
            String? totalCharge,
            OrderType orderType)?
        verifyPackageOtp,
    TResult Function(BuildContext? context)? createPackageOrder,
    TResult Function(BuildContext? context, String rentalId, String deviceId)?
        returnPackage,
    TResult Function(String deviceId, String packageId, String duration,
            BuildContext context)?
        rentFreePackage,
    TResult Function(
            String deviceId, String packageId, String type, String userHour)?
        startFreePackage,
    TResult Function(
            String? packageId,
            String? amount,
            String? deviceId,
            String? deviceType,
            String? pendingAmount,
            bool? isPackageisFree,
            String? rentalId,
            String? code,
            int? selectedHours)?
        updateSelectedPackage,
    TResult Function(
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
            bool? shouldPreventBackNavigation)?
        clearData,
    TResult Function(PaymentSuccessResponse res, BuildContext context)?
        handlePaymentSuccess,
    TResult Function(BuildContext context)? handlePaymentFailure,
    required TResult orElse(),
  }) {
    if (verifyOrder != null) {
      return verifyOrder(res);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_GetPackageList value) getPackageList,
    required TResult Function(_RentPackage value) rentPackage,
    required TResult Function(_SendPackageOtp value) sendPackageOtp,
    required TResult Function(_VerifyOrder value) verifyOrder,
    required TResult Function(_VerifyPackageOtp value) verifyPackageOtp,
    required TResult Function(_CreatePackageOrder value) createPackageOrder,
    required TResult Function(_ReturnPackage value) returnPackage,
    required TResult Function(_RentFreePackage value) rentFreePackage,
    required TResult Function(_StartFreePackage value) startFreePackage,
    required TResult Function(_UpdateSelectedPackage value)
        updateSelectedPackage,
    required TResult Function(_ClearData value) clearData,
    required TResult Function(_HandlePaymentSuccess value) handlePaymentSuccess,
    required TResult Function(_HandlePaymentFailure value) handlePaymentFailure,
  }) {
    return verifyOrder(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_GetPackageList value)? getPackageList,
    TResult? Function(_RentPackage value)? rentPackage,
    TResult? Function(_SendPackageOtp value)? sendPackageOtp,
    TResult? Function(_VerifyOrder value)? verifyOrder,
    TResult? Function(_VerifyPackageOtp value)? verifyPackageOtp,
    TResult? Function(_CreatePackageOrder value)? createPackageOrder,
    TResult? Function(_ReturnPackage value)? returnPackage,
    TResult? Function(_RentFreePackage value)? rentFreePackage,
    TResult? Function(_StartFreePackage value)? startFreePackage,
    TResult? Function(_UpdateSelectedPackage value)? updateSelectedPackage,
    TResult? Function(_ClearData value)? clearData,
    TResult? Function(_HandlePaymentSuccess value)? handlePaymentSuccess,
    TResult? Function(_HandlePaymentFailure value)? handlePaymentFailure,
  }) {
    return verifyOrder?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_GetPackageList value)? getPackageList,
    TResult Function(_RentPackage value)? rentPackage,
    TResult Function(_SendPackageOtp value)? sendPackageOtp,
    TResult Function(_VerifyOrder value)? verifyOrder,
    TResult Function(_VerifyPackageOtp value)? verifyPackageOtp,
    TResult Function(_CreatePackageOrder value)? createPackageOrder,
    TResult Function(_ReturnPackage value)? returnPackage,
    TResult Function(_RentFreePackage value)? rentFreePackage,
    TResult Function(_StartFreePackage value)? startFreePackage,
    TResult Function(_UpdateSelectedPackage value)? updateSelectedPackage,
    TResult Function(_ClearData value)? clearData,
    TResult Function(_HandlePaymentSuccess value)? handlePaymentSuccess,
    TResult Function(_HandlePaymentFailure value)? handlePaymentFailure,
    required TResult orElse(),
  }) {
    if (verifyOrder != null) {
      return verifyOrder(this);
    }
    return orElse();
  }
}

abstract class _VerifyOrder implements PackageEvent {
  const factory _VerifyOrder({required final PaymentSuccessResponse res}) =
      _$VerifyOrderImpl;

  PaymentSuccessResponse get res;

  /// Create a copy of PackageEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$VerifyOrderImplCopyWith<_$VerifyOrderImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$VerifyPackageOtpImplCopyWith<$Res> {
  factory _$$VerifyPackageOtpImplCopyWith(_$VerifyPackageOtpImpl value,
          $Res Function(_$VerifyPackageOtpImpl) then) =
      __$$VerifyPackageOtpImplCopyWithImpl<$Res>;
  @useResult
  $Res call(
      {bool isPackageReturn,
      bool isPackageFree,
      String otp,
      String? deviceId,
      String? packageId,
      String? rentalId,
      BuildContext? context,
      String? usedHour,
      String? totalCharge,
      OrderType orderType});
}

/// @nodoc
class __$$VerifyPackageOtpImplCopyWithImpl<$Res>
    extends _$PackageEventCopyWithImpl<$Res, _$VerifyPackageOtpImpl>
    implements _$$VerifyPackageOtpImplCopyWith<$Res> {
  __$$VerifyPackageOtpImplCopyWithImpl(_$VerifyPackageOtpImpl _value,
      $Res Function(_$VerifyPackageOtpImpl) _then)
      : super(_value, _then);

  /// Create a copy of PackageEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? isPackageReturn = null,
    Object? isPackageFree = null,
    Object? otp = null,
    Object? deviceId = freezed,
    Object? packageId = freezed,
    Object? rentalId = freezed,
    Object? context = freezed,
    Object? usedHour = freezed,
    Object? totalCharge = freezed,
    Object? orderType = null,
  }) {
    return _then(_$VerifyPackageOtpImpl(
      isPackageReturn: null == isPackageReturn
          ? _value.isPackageReturn
          : isPackageReturn // ignore: cast_nullable_to_non_nullable
              as bool,
      isPackageFree: null == isPackageFree
          ? _value.isPackageFree
          : isPackageFree // ignore: cast_nullable_to_non_nullable
              as bool,
      otp: null == otp
          ? _value.otp
          : otp // ignore: cast_nullable_to_non_nullable
              as String,
      deviceId: freezed == deviceId
          ? _value.deviceId
          : deviceId // ignore: cast_nullable_to_non_nullable
              as String?,
      packageId: freezed == packageId
          ? _value.packageId
          : packageId // ignore: cast_nullable_to_non_nullable
              as String?,
      rentalId: freezed == rentalId
          ? _value.rentalId
          : rentalId // ignore: cast_nullable_to_non_nullable
              as String?,
      context: freezed == context
          ? _value.context
          : context // ignore: cast_nullable_to_non_nullable
              as BuildContext?,
      usedHour: freezed == usedHour
          ? _value.usedHour
          : usedHour // ignore: cast_nullable_to_non_nullable
              as String?,
      totalCharge: freezed == totalCharge
          ? _value.totalCharge
          : totalCharge // ignore: cast_nullable_to_non_nullable
              as String?,
      orderType: null == orderType
          ? _value.orderType
          : orderType // ignore: cast_nullable_to_non_nullable
              as OrderType,
    ));
  }
}

/// @nodoc

class _$VerifyPackageOtpImpl implements _VerifyPackageOtp {
  const _$VerifyPackageOtpImpl(
      {this.isPackageReturn = false,
      this.isPackageFree = false,
      required this.otp,
      this.deviceId,
      this.packageId,
      this.rentalId,
      this.context,
      this.usedHour,
      this.totalCharge,
      this.orderType = OrderType.rentalOrder});

  @override
  @JsonKey()
  final bool isPackageReturn;
  @override
  @JsonKey()
  final bool isPackageFree;
  @override
  final String otp;
  @override
  final String? deviceId;
  @override
  final String? packageId;
  @override
  final String? rentalId;
  @override
  final BuildContext? context;
  @override
  final String? usedHour;
  @override
  final String? totalCharge;
  @override
  @JsonKey()
  final OrderType orderType;

  @override
  String toString() {
    return 'PackageEvent.verifyPackageOtp(isPackageReturn: $isPackageReturn, isPackageFree: $isPackageFree, otp: $otp, deviceId: $deviceId, packageId: $packageId, rentalId: $rentalId, context: $context, usedHour: $usedHour, totalCharge: $totalCharge, orderType: $orderType)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$VerifyPackageOtpImpl &&
            (identical(other.isPackageReturn, isPackageReturn) ||
                other.isPackageReturn == isPackageReturn) &&
            (identical(other.isPackageFree, isPackageFree) ||
                other.isPackageFree == isPackageFree) &&
            (identical(other.otp, otp) || other.otp == otp) &&
            (identical(other.deviceId, deviceId) ||
                other.deviceId == deviceId) &&
            (identical(other.packageId, packageId) ||
                other.packageId == packageId) &&
            (identical(other.rentalId, rentalId) ||
                other.rentalId == rentalId) &&
            (identical(other.context, context) || other.context == context) &&
            (identical(other.usedHour, usedHour) ||
                other.usedHour == usedHour) &&
            (identical(other.totalCharge, totalCharge) ||
                other.totalCharge == totalCharge) &&
            (identical(other.orderType, orderType) ||
                other.orderType == orderType));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      isPackageReturn,
      isPackageFree,
      otp,
      deviceId,
      packageId,
      rentalId,
      context,
      usedHour,
      totalCharge,
      orderType);

  /// Create a copy of PackageEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$VerifyPackageOtpImplCopyWith<_$VerifyPackageOtpImpl> get copyWith =>
      __$$VerifyPackageOtpImplCopyWithImpl<_$VerifyPackageOtpImpl>(
          this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() getPackageList,
    required TResult Function(BuildContext context) rentPackage,
    required TResult Function(String deviceId, String packageId, bool showError,
            OrderType orderType)
        sendPackageOtp,
    required TResult Function(PaymentSuccessResponse res) verifyOrder,
    required TResult Function(
            bool isPackageReturn,
            bool isPackageFree,
            String otp,
            String? deviceId,
            String? packageId,
            String? rentalId,
            BuildContext? context,
            String? usedHour,
            String? totalCharge,
            OrderType orderType)
        verifyPackageOtp,
    required TResult Function(BuildContext? context) createPackageOrder,
    required TResult Function(
            BuildContext? context, String rentalId, String deviceId)
        returnPackage,
    required TResult Function(String deviceId, String packageId,
            String duration, BuildContext context)
        rentFreePackage,
    required TResult Function(
            String deviceId, String packageId, String type, String userHour)
        startFreePackage,
    required TResult Function(
            String? packageId,
            String? amount,
            String? deviceId,
            String? deviceType,
            String? pendingAmount,
            bool? isPackageisFree,
            String? rentalId,
            String? code,
            int? selectedHours)
        updateSelectedPackage,
    required TResult Function(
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
            bool? shouldPreventBackNavigation)
        clearData,
    required TResult Function(PaymentSuccessResponse res, BuildContext context)
        handlePaymentSuccess,
    required TResult Function(BuildContext context) handlePaymentFailure,
  }) {
    return verifyPackageOtp(isPackageReturn, isPackageFree, otp, deviceId,
        packageId, rentalId, context, usedHour, totalCharge, orderType);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? getPackageList,
    TResult? Function(BuildContext context)? rentPackage,
    TResult? Function(String deviceId, String packageId, bool showError,
            OrderType orderType)?
        sendPackageOtp,
    TResult? Function(PaymentSuccessResponse res)? verifyOrder,
    TResult? Function(
            bool isPackageReturn,
            bool isPackageFree,
            String otp,
            String? deviceId,
            String? packageId,
            String? rentalId,
            BuildContext? context,
            String? usedHour,
            String? totalCharge,
            OrderType orderType)?
        verifyPackageOtp,
    TResult? Function(BuildContext? context)? createPackageOrder,
    TResult? Function(BuildContext? context, String rentalId, String deviceId)?
        returnPackage,
    TResult? Function(String deviceId, String packageId, String duration,
            BuildContext context)?
        rentFreePackage,
    TResult? Function(
            String deviceId, String packageId, String type, String userHour)?
        startFreePackage,
    TResult? Function(
            String? packageId,
            String? amount,
            String? deviceId,
            String? deviceType,
            String? pendingAmount,
            bool? isPackageisFree,
            String? rentalId,
            String? code,
            int? selectedHours)?
        updateSelectedPackage,
    TResult? Function(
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
            bool? shouldPreventBackNavigation)?
        clearData,
    TResult? Function(PaymentSuccessResponse res, BuildContext context)?
        handlePaymentSuccess,
    TResult? Function(BuildContext context)? handlePaymentFailure,
  }) {
    return verifyPackageOtp?.call(isPackageReturn, isPackageFree, otp, deviceId,
        packageId, rentalId, context, usedHour, totalCharge, orderType);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? getPackageList,
    TResult Function(BuildContext context)? rentPackage,
    TResult Function(String deviceId, String packageId, bool showError,
            OrderType orderType)?
        sendPackageOtp,
    TResult Function(PaymentSuccessResponse res)? verifyOrder,
    TResult Function(
            bool isPackageReturn,
            bool isPackageFree,
            String otp,
            String? deviceId,
            String? packageId,
            String? rentalId,
            BuildContext? context,
            String? usedHour,
            String? totalCharge,
            OrderType orderType)?
        verifyPackageOtp,
    TResult Function(BuildContext? context)? createPackageOrder,
    TResult Function(BuildContext? context, String rentalId, String deviceId)?
        returnPackage,
    TResult Function(String deviceId, String packageId, String duration,
            BuildContext context)?
        rentFreePackage,
    TResult Function(
            String deviceId, String packageId, String type, String userHour)?
        startFreePackage,
    TResult Function(
            String? packageId,
            String? amount,
            String? deviceId,
            String? deviceType,
            String? pendingAmount,
            bool? isPackageisFree,
            String? rentalId,
            String? code,
            int? selectedHours)?
        updateSelectedPackage,
    TResult Function(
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
            bool? shouldPreventBackNavigation)?
        clearData,
    TResult Function(PaymentSuccessResponse res, BuildContext context)?
        handlePaymentSuccess,
    TResult Function(BuildContext context)? handlePaymentFailure,
    required TResult orElse(),
  }) {
    if (verifyPackageOtp != null) {
      return verifyPackageOtp(isPackageReturn, isPackageFree, otp, deviceId,
          packageId, rentalId, context, usedHour, totalCharge, orderType);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_GetPackageList value) getPackageList,
    required TResult Function(_RentPackage value) rentPackage,
    required TResult Function(_SendPackageOtp value) sendPackageOtp,
    required TResult Function(_VerifyOrder value) verifyOrder,
    required TResult Function(_VerifyPackageOtp value) verifyPackageOtp,
    required TResult Function(_CreatePackageOrder value) createPackageOrder,
    required TResult Function(_ReturnPackage value) returnPackage,
    required TResult Function(_RentFreePackage value) rentFreePackage,
    required TResult Function(_StartFreePackage value) startFreePackage,
    required TResult Function(_UpdateSelectedPackage value)
        updateSelectedPackage,
    required TResult Function(_ClearData value) clearData,
    required TResult Function(_HandlePaymentSuccess value) handlePaymentSuccess,
    required TResult Function(_HandlePaymentFailure value) handlePaymentFailure,
  }) {
    return verifyPackageOtp(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_GetPackageList value)? getPackageList,
    TResult? Function(_RentPackage value)? rentPackage,
    TResult? Function(_SendPackageOtp value)? sendPackageOtp,
    TResult? Function(_VerifyOrder value)? verifyOrder,
    TResult? Function(_VerifyPackageOtp value)? verifyPackageOtp,
    TResult? Function(_CreatePackageOrder value)? createPackageOrder,
    TResult? Function(_ReturnPackage value)? returnPackage,
    TResult? Function(_RentFreePackage value)? rentFreePackage,
    TResult? Function(_StartFreePackage value)? startFreePackage,
    TResult? Function(_UpdateSelectedPackage value)? updateSelectedPackage,
    TResult? Function(_ClearData value)? clearData,
    TResult? Function(_HandlePaymentSuccess value)? handlePaymentSuccess,
    TResult? Function(_HandlePaymentFailure value)? handlePaymentFailure,
  }) {
    return verifyPackageOtp?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_GetPackageList value)? getPackageList,
    TResult Function(_RentPackage value)? rentPackage,
    TResult Function(_SendPackageOtp value)? sendPackageOtp,
    TResult Function(_VerifyOrder value)? verifyOrder,
    TResult Function(_VerifyPackageOtp value)? verifyPackageOtp,
    TResult Function(_CreatePackageOrder value)? createPackageOrder,
    TResult Function(_ReturnPackage value)? returnPackage,
    TResult Function(_RentFreePackage value)? rentFreePackage,
    TResult Function(_StartFreePackage value)? startFreePackage,
    TResult Function(_UpdateSelectedPackage value)? updateSelectedPackage,
    TResult Function(_ClearData value)? clearData,
    TResult Function(_HandlePaymentSuccess value)? handlePaymentSuccess,
    TResult Function(_HandlePaymentFailure value)? handlePaymentFailure,
    required TResult orElse(),
  }) {
    if (verifyPackageOtp != null) {
      return verifyPackageOtp(this);
    }
    return orElse();
  }
}

abstract class _VerifyPackageOtp implements PackageEvent {
  const factory _VerifyPackageOtp(
      {final bool isPackageReturn,
      final bool isPackageFree,
      required final String otp,
      final String? deviceId,
      final String? packageId,
      final String? rentalId,
      final BuildContext? context,
      final String? usedHour,
      final String? totalCharge,
      final OrderType orderType}) = _$VerifyPackageOtpImpl;

  bool get isPackageReturn;
  bool get isPackageFree;
  String get otp;
  String? get deviceId;
  String? get packageId;
  String? get rentalId;
  BuildContext? get context;
  String? get usedHour;
  String? get totalCharge;
  OrderType get orderType;

  /// Create a copy of PackageEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$VerifyPackageOtpImplCopyWith<_$VerifyPackageOtpImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$CreatePackageOrderImplCopyWith<$Res> {
  factory _$$CreatePackageOrderImplCopyWith(_$CreatePackageOrderImpl value,
          $Res Function(_$CreatePackageOrderImpl) then) =
      __$$CreatePackageOrderImplCopyWithImpl<$Res>;
  @useResult
  $Res call({BuildContext? context});
}

/// @nodoc
class __$$CreatePackageOrderImplCopyWithImpl<$Res>
    extends _$PackageEventCopyWithImpl<$Res, _$CreatePackageOrderImpl>
    implements _$$CreatePackageOrderImplCopyWith<$Res> {
  __$$CreatePackageOrderImplCopyWithImpl(_$CreatePackageOrderImpl _value,
      $Res Function(_$CreatePackageOrderImpl) _then)
      : super(_value, _then);

  /// Create a copy of PackageEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? context = freezed,
  }) {
    return _then(_$CreatePackageOrderImpl(
      context: freezed == context
          ? _value.context
          : context // ignore: cast_nullable_to_non_nullable
              as BuildContext?,
    ));
  }
}

/// @nodoc

class _$CreatePackageOrderImpl implements _CreatePackageOrder {
  const _$CreatePackageOrderImpl({required this.context});

  @override
  final BuildContext? context;

  @override
  String toString() {
    return 'PackageEvent.createPackageOrder(context: $context)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CreatePackageOrderImpl &&
            (identical(other.context, context) || other.context == context));
  }

  @override
  int get hashCode => Object.hash(runtimeType, context);

  /// Create a copy of PackageEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$CreatePackageOrderImplCopyWith<_$CreatePackageOrderImpl> get copyWith =>
      __$$CreatePackageOrderImplCopyWithImpl<_$CreatePackageOrderImpl>(
          this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() getPackageList,
    required TResult Function(BuildContext context) rentPackage,
    required TResult Function(String deviceId, String packageId, bool showError,
            OrderType orderType)
        sendPackageOtp,
    required TResult Function(PaymentSuccessResponse res) verifyOrder,
    required TResult Function(
            bool isPackageReturn,
            bool isPackageFree,
            String otp,
            String? deviceId,
            String? packageId,
            String? rentalId,
            BuildContext? context,
            String? usedHour,
            String? totalCharge,
            OrderType orderType)
        verifyPackageOtp,
    required TResult Function(BuildContext? context) createPackageOrder,
    required TResult Function(
            BuildContext? context, String rentalId, String deviceId)
        returnPackage,
    required TResult Function(String deviceId, String packageId,
            String duration, BuildContext context)
        rentFreePackage,
    required TResult Function(
            String deviceId, String packageId, String type, String userHour)
        startFreePackage,
    required TResult Function(
            String? packageId,
            String? amount,
            String? deviceId,
            String? deviceType,
            String? pendingAmount,
            bool? isPackageisFree,
            String? rentalId,
            String? code,
            int? selectedHours)
        updateSelectedPackage,
    required TResult Function(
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
            bool? shouldPreventBackNavigation)
        clearData,
    required TResult Function(PaymentSuccessResponse res, BuildContext context)
        handlePaymentSuccess,
    required TResult Function(BuildContext context) handlePaymentFailure,
  }) {
    return createPackageOrder(context);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? getPackageList,
    TResult? Function(BuildContext context)? rentPackage,
    TResult? Function(String deviceId, String packageId, bool showError,
            OrderType orderType)?
        sendPackageOtp,
    TResult? Function(PaymentSuccessResponse res)? verifyOrder,
    TResult? Function(
            bool isPackageReturn,
            bool isPackageFree,
            String otp,
            String? deviceId,
            String? packageId,
            String? rentalId,
            BuildContext? context,
            String? usedHour,
            String? totalCharge,
            OrderType orderType)?
        verifyPackageOtp,
    TResult? Function(BuildContext? context)? createPackageOrder,
    TResult? Function(BuildContext? context, String rentalId, String deviceId)?
        returnPackage,
    TResult? Function(String deviceId, String packageId, String duration,
            BuildContext context)?
        rentFreePackage,
    TResult? Function(
            String deviceId, String packageId, String type, String userHour)?
        startFreePackage,
    TResult? Function(
            String? packageId,
            String? amount,
            String? deviceId,
            String? deviceType,
            String? pendingAmount,
            bool? isPackageisFree,
            String? rentalId,
            String? code,
            int? selectedHours)?
        updateSelectedPackage,
    TResult? Function(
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
            bool? shouldPreventBackNavigation)?
        clearData,
    TResult? Function(PaymentSuccessResponse res, BuildContext context)?
        handlePaymentSuccess,
    TResult? Function(BuildContext context)? handlePaymentFailure,
  }) {
    return createPackageOrder?.call(context);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? getPackageList,
    TResult Function(BuildContext context)? rentPackage,
    TResult Function(String deviceId, String packageId, bool showError,
            OrderType orderType)?
        sendPackageOtp,
    TResult Function(PaymentSuccessResponse res)? verifyOrder,
    TResult Function(
            bool isPackageReturn,
            bool isPackageFree,
            String otp,
            String? deviceId,
            String? packageId,
            String? rentalId,
            BuildContext? context,
            String? usedHour,
            String? totalCharge,
            OrderType orderType)?
        verifyPackageOtp,
    TResult Function(BuildContext? context)? createPackageOrder,
    TResult Function(BuildContext? context, String rentalId, String deviceId)?
        returnPackage,
    TResult Function(String deviceId, String packageId, String duration,
            BuildContext context)?
        rentFreePackage,
    TResult Function(
            String deviceId, String packageId, String type, String userHour)?
        startFreePackage,
    TResult Function(
            String? packageId,
            String? amount,
            String? deviceId,
            String? deviceType,
            String? pendingAmount,
            bool? isPackageisFree,
            String? rentalId,
            String? code,
            int? selectedHours)?
        updateSelectedPackage,
    TResult Function(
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
            bool? shouldPreventBackNavigation)?
        clearData,
    TResult Function(PaymentSuccessResponse res, BuildContext context)?
        handlePaymentSuccess,
    TResult Function(BuildContext context)? handlePaymentFailure,
    required TResult orElse(),
  }) {
    if (createPackageOrder != null) {
      return createPackageOrder(context);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_GetPackageList value) getPackageList,
    required TResult Function(_RentPackage value) rentPackage,
    required TResult Function(_SendPackageOtp value) sendPackageOtp,
    required TResult Function(_VerifyOrder value) verifyOrder,
    required TResult Function(_VerifyPackageOtp value) verifyPackageOtp,
    required TResult Function(_CreatePackageOrder value) createPackageOrder,
    required TResult Function(_ReturnPackage value) returnPackage,
    required TResult Function(_RentFreePackage value) rentFreePackage,
    required TResult Function(_StartFreePackage value) startFreePackage,
    required TResult Function(_UpdateSelectedPackage value)
        updateSelectedPackage,
    required TResult Function(_ClearData value) clearData,
    required TResult Function(_HandlePaymentSuccess value) handlePaymentSuccess,
    required TResult Function(_HandlePaymentFailure value) handlePaymentFailure,
  }) {
    return createPackageOrder(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_GetPackageList value)? getPackageList,
    TResult? Function(_RentPackage value)? rentPackage,
    TResult? Function(_SendPackageOtp value)? sendPackageOtp,
    TResult? Function(_VerifyOrder value)? verifyOrder,
    TResult? Function(_VerifyPackageOtp value)? verifyPackageOtp,
    TResult? Function(_CreatePackageOrder value)? createPackageOrder,
    TResult? Function(_ReturnPackage value)? returnPackage,
    TResult? Function(_RentFreePackage value)? rentFreePackage,
    TResult? Function(_StartFreePackage value)? startFreePackage,
    TResult? Function(_UpdateSelectedPackage value)? updateSelectedPackage,
    TResult? Function(_ClearData value)? clearData,
    TResult? Function(_HandlePaymentSuccess value)? handlePaymentSuccess,
    TResult? Function(_HandlePaymentFailure value)? handlePaymentFailure,
  }) {
    return createPackageOrder?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_GetPackageList value)? getPackageList,
    TResult Function(_RentPackage value)? rentPackage,
    TResult Function(_SendPackageOtp value)? sendPackageOtp,
    TResult Function(_VerifyOrder value)? verifyOrder,
    TResult Function(_VerifyPackageOtp value)? verifyPackageOtp,
    TResult Function(_CreatePackageOrder value)? createPackageOrder,
    TResult Function(_ReturnPackage value)? returnPackage,
    TResult Function(_RentFreePackage value)? rentFreePackage,
    TResult Function(_StartFreePackage value)? startFreePackage,
    TResult Function(_UpdateSelectedPackage value)? updateSelectedPackage,
    TResult Function(_ClearData value)? clearData,
    TResult Function(_HandlePaymentSuccess value)? handlePaymentSuccess,
    TResult Function(_HandlePaymentFailure value)? handlePaymentFailure,
    required TResult orElse(),
  }) {
    if (createPackageOrder != null) {
      return createPackageOrder(this);
    }
    return orElse();
  }
}

abstract class _CreatePackageOrder implements PackageEvent {
  const factory _CreatePackageOrder({required final BuildContext? context}) =
      _$CreatePackageOrderImpl;

  BuildContext? get context;

  /// Create a copy of PackageEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$CreatePackageOrderImplCopyWith<_$CreatePackageOrderImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$ReturnPackageImplCopyWith<$Res> {
  factory _$$ReturnPackageImplCopyWith(
          _$ReturnPackageImpl value, $Res Function(_$ReturnPackageImpl) then) =
      __$$ReturnPackageImplCopyWithImpl<$Res>;
  @useResult
  $Res call({BuildContext? context, String rentalId, String deviceId});
}

/// @nodoc
class __$$ReturnPackageImplCopyWithImpl<$Res>
    extends _$PackageEventCopyWithImpl<$Res, _$ReturnPackageImpl>
    implements _$$ReturnPackageImplCopyWith<$Res> {
  __$$ReturnPackageImplCopyWithImpl(
      _$ReturnPackageImpl _value, $Res Function(_$ReturnPackageImpl) _then)
      : super(_value, _then);

  /// Create a copy of PackageEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? context = freezed,
    Object? rentalId = null,
    Object? deviceId = null,
  }) {
    return _then(_$ReturnPackageImpl(
      context: freezed == context
          ? _value.context
          : context // ignore: cast_nullable_to_non_nullable
              as BuildContext?,
      rentalId: null == rentalId
          ? _value.rentalId
          : rentalId // ignore: cast_nullable_to_non_nullable
              as String,
      deviceId: null == deviceId
          ? _value.deviceId
          : deviceId // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class _$ReturnPackageImpl implements _ReturnPackage {
  const _$ReturnPackageImpl(
      {required this.context, required this.rentalId, required this.deviceId});

  @override
  final BuildContext? context;
  @override
  final String rentalId;
  @override
  final String deviceId;

  @override
  String toString() {
    return 'PackageEvent.returnPackage(context: $context, rentalId: $rentalId, deviceId: $deviceId)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ReturnPackageImpl &&
            (identical(other.context, context) || other.context == context) &&
            (identical(other.rentalId, rentalId) ||
                other.rentalId == rentalId) &&
            (identical(other.deviceId, deviceId) ||
                other.deviceId == deviceId));
  }

  @override
  int get hashCode => Object.hash(runtimeType, context, rentalId, deviceId);

  /// Create a copy of PackageEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ReturnPackageImplCopyWith<_$ReturnPackageImpl> get copyWith =>
      __$$ReturnPackageImplCopyWithImpl<_$ReturnPackageImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() getPackageList,
    required TResult Function(BuildContext context) rentPackage,
    required TResult Function(String deviceId, String packageId, bool showError,
            OrderType orderType)
        sendPackageOtp,
    required TResult Function(PaymentSuccessResponse res) verifyOrder,
    required TResult Function(
            bool isPackageReturn,
            bool isPackageFree,
            String otp,
            String? deviceId,
            String? packageId,
            String? rentalId,
            BuildContext? context,
            String? usedHour,
            String? totalCharge,
            OrderType orderType)
        verifyPackageOtp,
    required TResult Function(BuildContext? context) createPackageOrder,
    required TResult Function(
            BuildContext? context, String rentalId, String deviceId)
        returnPackage,
    required TResult Function(String deviceId, String packageId,
            String duration, BuildContext context)
        rentFreePackage,
    required TResult Function(
            String deviceId, String packageId, String type, String userHour)
        startFreePackage,
    required TResult Function(
            String? packageId,
            String? amount,
            String? deviceId,
            String? deviceType,
            String? pendingAmount,
            bool? isPackageisFree,
            String? rentalId,
            String? code,
            int? selectedHours)
        updateSelectedPackage,
    required TResult Function(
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
            bool? shouldPreventBackNavigation)
        clearData,
    required TResult Function(PaymentSuccessResponse res, BuildContext context)
        handlePaymentSuccess,
    required TResult Function(BuildContext context) handlePaymentFailure,
  }) {
    return returnPackage(context, rentalId, deviceId);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? getPackageList,
    TResult? Function(BuildContext context)? rentPackage,
    TResult? Function(String deviceId, String packageId, bool showError,
            OrderType orderType)?
        sendPackageOtp,
    TResult? Function(PaymentSuccessResponse res)? verifyOrder,
    TResult? Function(
            bool isPackageReturn,
            bool isPackageFree,
            String otp,
            String? deviceId,
            String? packageId,
            String? rentalId,
            BuildContext? context,
            String? usedHour,
            String? totalCharge,
            OrderType orderType)?
        verifyPackageOtp,
    TResult? Function(BuildContext? context)? createPackageOrder,
    TResult? Function(BuildContext? context, String rentalId, String deviceId)?
        returnPackage,
    TResult? Function(String deviceId, String packageId, String duration,
            BuildContext context)?
        rentFreePackage,
    TResult? Function(
            String deviceId, String packageId, String type, String userHour)?
        startFreePackage,
    TResult? Function(
            String? packageId,
            String? amount,
            String? deviceId,
            String? deviceType,
            String? pendingAmount,
            bool? isPackageisFree,
            String? rentalId,
            String? code,
            int? selectedHours)?
        updateSelectedPackage,
    TResult? Function(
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
            bool? shouldPreventBackNavigation)?
        clearData,
    TResult? Function(PaymentSuccessResponse res, BuildContext context)?
        handlePaymentSuccess,
    TResult? Function(BuildContext context)? handlePaymentFailure,
  }) {
    return returnPackage?.call(context, rentalId, deviceId);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? getPackageList,
    TResult Function(BuildContext context)? rentPackage,
    TResult Function(String deviceId, String packageId, bool showError,
            OrderType orderType)?
        sendPackageOtp,
    TResult Function(PaymentSuccessResponse res)? verifyOrder,
    TResult Function(
            bool isPackageReturn,
            bool isPackageFree,
            String otp,
            String? deviceId,
            String? packageId,
            String? rentalId,
            BuildContext? context,
            String? usedHour,
            String? totalCharge,
            OrderType orderType)?
        verifyPackageOtp,
    TResult Function(BuildContext? context)? createPackageOrder,
    TResult Function(BuildContext? context, String rentalId, String deviceId)?
        returnPackage,
    TResult Function(String deviceId, String packageId, String duration,
            BuildContext context)?
        rentFreePackage,
    TResult Function(
            String deviceId, String packageId, String type, String userHour)?
        startFreePackage,
    TResult Function(
            String? packageId,
            String? amount,
            String? deviceId,
            String? deviceType,
            String? pendingAmount,
            bool? isPackageisFree,
            String? rentalId,
            String? code,
            int? selectedHours)?
        updateSelectedPackage,
    TResult Function(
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
            bool? shouldPreventBackNavigation)?
        clearData,
    TResult Function(PaymentSuccessResponse res, BuildContext context)?
        handlePaymentSuccess,
    TResult Function(BuildContext context)? handlePaymentFailure,
    required TResult orElse(),
  }) {
    if (returnPackage != null) {
      return returnPackage(context, rentalId, deviceId);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_GetPackageList value) getPackageList,
    required TResult Function(_RentPackage value) rentPackage,
    required TResult Function(_SendPackageOtp value) sendPackageOtp,
    required TResult Function(_VerifyOrder value) verifyOrder,
    required TResult Function(_VerifyPackageOtp value) verifyPackageOtp,
    required TResult Function(_CreatePackageOrder value) createPackageOrder,
    required TResult Function(_ReturnPackage value) returnPackage,
    required TResult Function(_RentFreePackage value) rentFreePackage,
    required TResult Function(_StartFreePackage value) startFreePackage,
    required TResult Function(_UpdateSelectedPackage value)
        updateSelectedPackage,
    required TResult Function(_ClearData value) clearData,
    required TResult Function(_HandlePaymentSuccess value) handlePaymentSuccess,
    required TResult Function(_HandlePaymentFailure value) handlePaymentFailure,
  }) {
    return returnPackage(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_GetPackageList value)? getPackageList,
    TResult? Function(_RentPackage value)? rentPackage,
    TResult? Function(_SendPackageOtp value)? sendPackageOtp,
    TResult? Function(_VerifyOrder value)? verifyOrder,
    TResult? Function(_VerifyPackageOtp value)? verifyPackageOtp,
    TResult? Function(_CreatePackageOrder value)? createPackageOrder,
    TResult? Function(_ReturnPackage value)? returnPackage,
    TResult? Function(_RentFreePackage value)? rentFreePackage,
    TResult? Function(_StartFreePackage value)? startFreePackage,
    TResult? Function(_UpdateSelectedPackage value)? updateSelectedPackage,
    TResult? Function(_ClearData value)? clearData,
    TResult? Function(_HandlePaymentSuccess value)? handlePaymentSuccess,
    TResult? Function(_HandlePaymentFailure value)? handlePaymentFailure,
  }) {
    return returnPackage?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_GetPackageList value)? getPackageList,
    TResult Function(_RentPackage value)? rentPackage,
    TResult Function(_SendPackageOtp value)? sendPackageOtp,
    TResult Function(_VerifyOrder value)? verifyOrder,
    TResult Function(_VerifyPackageOtp value)? verifyPackageOtp,
    TResult Function(_CreatePackageOrder value)? createPackageOrder,
    TResult Function(_ReturnPackage value)? returnPackage,
    TResult Function(_RentFreePackage value)? rentFreePackage,
    TResult Function(_StartFreePackage value)? startFreePackage,
    TResult Function(_UpdateSelectedPackage value)? updateSelectedPackage,
    TResult Function(_ClearData value)? clearData,
    TResult Function(_HandlePaymentSuccess value)? handlePaymentSuccess,
    TResult Function(_HandlePaymentFailure value)? handlePaymentFailure,
    required TResult orElse(),
  }) {
    if (returnPackage != null) {
      return returnPackage(this);
    }
    return orElse();
  }
}

abstract class _ReturnPackage implements PackageEvent {
  const factory _ReturnPackage(
      {required final BuildContext? context,
      required final String rentalId,
      required final String deviceId}) = _$ReturnPackageImpl;

  BuildContext? get context;
  String get rentalId;
  String get deviceId;

  /// Create a copy of PackageEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ReturnPackageImplCopyWith<_$ReturnPackageImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$RentFreePackageImplCopyWith<$Res> {
  factory _$$RentFreePackageImplCopyWith(_$RentFreePackageImpl value,
          $Res Function(_$RentFreePackageImpl) then) =
      __$$RentFreePackageImplCopyWithImpl<$Res>;
  @useResult
  $Res call(
      {String deviceId,
      String packageId,
      String duration,
      BuildContext context});
}

/// @nodoc
class __$$RentFreePackageImplCopyWithImpl<$Res>
    extends _$PackageEventCopyWithImpl<$Res, _$RentFreePackageImpl>
    implements _$$RentFreePackageImplCopyWith<$Res> {
  __$$RentFreePackageImplCopyWithImpl(
      _$RentFreePackageImpl _value, $Res Function(_$RentFreePackageImpl) _then)
      : super(_value, _then);

  /// Create a copy of PackageEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? deviceId = null,
    Object? packageId = null,
    Object? duration = null,
    Object? context = null,
  }) {
    return _then(_$RentFreePackageImpl(
      deviceId: null == deviceId
          ? _value.deviceId
          : deviceId // ignore: cast_nullable_to_non_nullable
              as String,
      packageId: null == packageId
          ? _value.packageId
          : packageId // ignore: cast_nullable_to_non_nullable
              as String,
      duration: null == duration
          ? _value.duration
          : duration // ignore: cast_nullable_to_non_nullable
              as String,
      context: null == context
          ? _value.context
          : context // ignore: cast_nullable_to_non_nullable
              as BuildContext,
    ));
  }
}

/// @nodoc

class _$RentFreePackageImpl implements _RentFreePackage {
  const _$RentFreePackageImpl(
      {required this.deviceId,
      required this.packageId,
      required this.duration,
      required this.context});

  @override
  final String deviceId;
  @override
  final String packageId;
  @override
  final String duration;
  @override
  final BuildContext context;

  @override
  String toString() {
    return 'PackageEvent.rentFreePackage(deviceId: $deviceId, packageId: $packageId, duration: $duration, context: $context)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$RentFreePackageImpl &&
            (identical(other.deviceId, deviceId) ||
                other.deviceId == deviceId) &&
            (identical(other.packageId, packageId) ||
                other.packageId == packageId) &&
            (identical(other.duration, duration) ||
                other.duration == duration) &&
            (identical(other.context, context) || other.context == context));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, deviceId, packageId, duration, context);

  /// Create a copy of PackageEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$RentFreePackageImplCopyWith<_$RentFreePackageImpl> get copyWith =>
      __$$RentFreePackageImplCopyWithImpl<_$RentFreePackageImpl>(
          this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() getPackageList,
    required TResult Function(BuildContext context) rentPackage,
    required TResult Function(String deviceId, String packageId, bool showError,
            OrderType orderType)
        sendPackageOtp,
    required TResult Function(PaymentSuccessResponse res) verifyOrder,
    required TResult Function(
            bool isPackageReturn,
            bool isPackageFree,
            String otp,
            String? deviceId,
            String? packageId,
            String? rentalId,
            BuildContext? context,
            String? usedHour,
            String? totalCharge,
            OrderType orderType)
        verifyPackageOtp,
    required TResult Function(BuildContext? context) createPackageOrder,
    required TResult Function(
            BuildContext? context, String rentalId, String deviceId)
        returnPackage,
    required TResult Function(String deviceId, String packageId,
            String duration, BuildContext context)
        rentFreePackage,
    required TResult Function(
            String deviceId, String packageId, String type, String userHour)
        startFreePackage,
    required TResult Function(
            String? packageId,
            String? amount,
            String? deviceId,
            String? deviceType,
            String? pendingAmount,
            bool? isPackageisFree,
            String? rentalId,
            String? code,
            int? selectedHours)
        updateSelectedPackage,
    required TResult Function(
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
            bool? shouldPreventBackNavigation)
        clearData,
    required TResult Function(PaymentSuccessResponse res, BuildContext context)
        handlePaymentSuccess,
    required TResult Function(BuildContext context) handlePaymentFailure,
  }) {
    return rentFreePackage(deviceId, packageId, duration, context);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? getPackageList,
    TResult? Function(BuildContext context)? rentPackage,
    TResult? Function(String deviceId, String packageId, bool showError,
            OrderType orderType)?
        sendPackageOtp,
    TResult? Function(PaymentSuccessResponse res)? verifyOrder,
    TResult? Function(
            bool isPackageReturn,
            bool isPackageFree,
            String otp,
            String? deviceId,
            String? packageId,
            String? rentalId,
            BuildContext? context,
            String? usedHour,
            String? totalCharge,
            OrderType orderType)?
        verifyPackageOtp,
    TResult? Function(BuildContext? context)? createPackageOrder,
    TResult? Function(BuildContext? context, String rentalId, String deviceId)?
        returnPackage,
    TResult? Function(String deviceId, String packageId, String duration,
            BuildContext context)?
        rentFreePackage,
    TResult? Function(
            String deviceId, String packageId, String type, String userHour)?
        startFreePackage,
    TResult? Function(
            String? packageId,
            String? amount,
            String? deviceId,
            String? deviceType,
            String? pendingAmount,
            bool? isPackageisFree,
            String? rentalId,
            String? code,
            int? selectedHours)?
        updateSelectedPackage,
    TResult? Function(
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
            bool? shouldPreventBackNavigation)?
        clearData,
    TResult? Function(PaymentSuccessResponse res, BuildContext context)?
        handlePaymentSuccess,
    TResult? Function(BuildContext context)? handlePaymentFailure,
  }) {
    return rentFreePackage?.call(deviceId, packageId, duration, context);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? getPackageList,
    TResult Function(BuildContext context)? rentPackage,
    TResult Function(String deviceId, String packageId, bool showError,
            OrderType orderType)?
        sendPackageOtp,
    TResult Function(PaymentSuccessResponse res)? verifyOrder,
    TResult Function(
            bool isPackageReturn,
            bool isPackageFree,
            String otp,
            String? deviceId,
            String? packageId,
            String? rentalId,
            BuildContext? context,
            String? usedHour,
            String? totalCharge,
            OrderType orderType)?
        verifyPackageOtp,
    TResult Function(BuildContext? context)? createPackageOrder,
    TResult Function(BuildContext? context, String rentalId, String deviceId)?
        returnPackage,
    TResult Function(String deviceId, String packageId, String duration,
            BuildContext context)?
        rentFreePackage,
    TResult Function(
            String deviceId, String packageId, String type, String userHour)?
        startFreePackage,
    TResult Function(
            String? packageId,
            String? amount,
            String? deviceId,
            String? deviceType,
            String? pendingAmount,
            bool? isPackageisFree,
            String? rentalId,
            String? code,
            int? selectedHours)?
        updateSelectedPackage,
    TResult Function(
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
            bool? shouldPreventBackNavigation)?
        clearData,
    TResult Function(PaymentSuccessResponse res, BuildContext context)?
        handlePaymentSuccess,
    TResult Function(BuildContext context)? handlePaymentFailure,
    required TResult orElse(),
  }) {
    if (rentFreePackage != null) {
      return rentFreePackage(deviceId, packageId, duration, context);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_GetPackageList value) getPackageList,
    required TResult Function(_RentPackage value) rentPackage,
    required TResult Function(_SendPackageOtp value) sendPackageOtp,
    required TResult Function(_VerifyOrder value) verifyOrder,
    required TResult Function(_VerifyPackageOtp value) verifyPackageOtp,
    required TResult Function(_CreatePackageOrder value) createPackageOrder,
    required TResult Function(_ReturnPackage value) returnPackage,
    required TResult Function(_RentFreePackage value) rentFreePackage,
    required TResult Function(_StartFreePackage value) startFreePackage,
    required TResult Function(_UpdateSelectedPackage value)
        updateSelectedPackage,
    required TResult Function(_ClearData value) clearData,
    required TResult Function(_HandlePaymentSuccess value) handlePaymentSuccess,
    required TResult Function(_HandlePaymentFailure value) handlePaymentFailure,
  }) {
    return rentFreePackage(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_GetPackageList value)? getPackageList,
    TResult? Function(_RentPackage value)? rentPackage,
    TResult? Function(_SendPackageOtp value)? sendPackageOtp,
    TResult? Function(_VerifyOrder value)? verifyOrder,
    TResult? Function(_VerifyPackageOtp value)? verifyPackageOtp,
    TResult? Function(_CreatePackageOrder value)? createPackageOrder,
    TResult? Function(_ReturnPackage value)? returnPackage,
    TResult? Function(_RentFreePackage value)? rentFreePackage,
    TResult? Function(_StartFreePackage value)? startFreePackage,
    TResult? Function(_UpdateSelectedPackage value)? updateSelectedPackage,
    TResult? Function(_ClearData value)? clearData,
    TResult? Function(_HandlePaymentSuccess value)? handlePaymentSuccess,
    TResult? Function(_HandlePaymentFailure value)? handlePaymentFailure,
  }) {
    return rentFreePackage?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_GetPackageList value)? getPackageList,
    TResult Function(_RentPackage value)? rentPackage,
    TResult Function(_SendPackageOtp value)? sendPackageOtp,
    TResult Function(_VerifyOrder value)? verifyOrder,
    TResult Function(_VerifyPackageOtp value)? verifyPackageOtp,
    TResult Function(_CreatePackageOrder value)? createPackageOrder,
    TResult Function(_ReturnPackage value)? returnPackage,
    TResult Function(_RentFreePackage value)? rentFreePackage,
    TResult Function(_StartFreePackage value)? startFreePackage,
    TResult Function(_UpdateSelectedPackage value)? updateSelectedPackage,
    TResult Function(_ClearData value)? clearData,
    TResult Function(_HandlePaymentSuccess value)? handlePaymentSuccess,
    TResult Function(_HandlePaymentFailure value)? handlePaymentFailure,
    required TResult orElse(),
  }) {
    if (rentFreePackage != null) {
      return rentFreePackage(this);
    }
    return orElse();
  }
}

abstract class _RentFreePackage implements PackageEvent {
  const factory _RentFreePackage(
      {required final String deviceId,
      required final String packageId,
      required final String duration,
      required final BuildContext context}) = _$RentFreePackageImpl;

  String get deviceId;
  String get packageId;
  String get duration;
  BuildContext get context;

  /// Create a copy of PackageEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$RentFreePackageImplCopyWith<_$RentFreePackageImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$StartFreePackageImplCopyWith<$Res> {
  factory _$$StartFreePackageImplCopyWith(_$StartFreePackageImpl value,
          $Res Function(_$StartFreePackageImpl) then) =
      __$$StartFreePackageImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String deviceId, String packageId, String type, String userHour});
}

/// @nodoc
class __$$StartFreePackageImplCopyWithImpl<$Res>
    extends _$PackageEventCopyWithImpl<$Res, _$StartFreePackageImpl>
    implements _$$StartFreePackageImplCopyWith<$Res> {
  __$$StartFreePackageImplCopyWithImpl(_$StartFreePackageImpl _value,
      $Res Function(_$StartFreePackageImpl) _then)
      : super(_value, _then);

  /// Create a copy of PackageEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? deviceId = null,
    Object? packageId = null,
    Object? type = null,
    Object? userHour = null,
  }) {
    return _then(_$StartFreePackageImpl(
      deviceId: null == deviceId
          ? _value.deviceId
          : deviceId // ignore: cast_nullable_to_non_nullable
              as String,
      packageId: null == packageId
          ? _value.packageId
          : packageId // ignore: cast_nullable_to_non_nullable
              as String,
      type: null == type
          ? _value.type
          : type // ignore: cast_nullable_to_non_nullable
              as String,
      userHour: null == userHour
          ? _value.userHour
          : userHour // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class _$StartFreePackageImpl implements _StartFreePackage {
  const _$StartFreePackageImpl(
      {required this.deviceId,
      required this.packageId,
      required this.type,
      required this.userHour});

  @override
  final String deviceId;
  @override
  final String packageId;
  @override
  final String type;
  @override
  final String userHour;

  @override
  String toString() {
    return 'PackageEvent.startFreePackage(deviceId: $deviceId, packageId: $packageId, type: $type, userHour: $userHour)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$StartFreePackageImpl &&
            (identical(other.deviceId, deviceId) ||
                other.deviceId == deviceId) &&
            (identical(other.packageId, packageId) ||
                other.packageId == packageId) &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.userHour, userHour) ||
                other.userHour == userHour));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, deviceId, packageId, type, userHour);

  /// Create a copy of PackageEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$StartFreePackageImplCopyWith<_$StartFreePackageImpl> get copyWith =>
      __$$StartFreePackageImplCopyWithImpl<_$StartFreePackageImpl>(
          this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() getPackageList,
    required TResult Function(BuildContext context) rentPackage,
    required TResult Function(String deviceId, String packageId, bool showError,
            OrderType orderType)
        sendPackageOtp,
    required TResult Function(PaymentSuccessResponse res) verifyOrder,
    required TResult Function(
            bool isPackageReturn,
            bool isPackageFree,
            String otp,
            String? deviceId,
            String? packageId,
            String? rentalId,
            BuildContext? context,
            String? usedHour,
            String? totalCharge,
            OrderType orderType)
        verifyPackageOtp,
    required TResult Function(BuildContext? context) createPackageOrder,
    required TResult Function(
            BuildContext? context, String rentalId, String deviceId)
        returnPackage,
    required TResult Function(String deviceId, String packageId,
            String duration, BuildContext context)
        rentFreePackage,
    required TResult Function(
            String deviceId, String packageId, String type, String userHour)
        startFreePackage,
    required TResult Function(
            String? packageId,
            String? amount,
            String? deviceId,
            String? deviceType,
            String? pendingAmount,
            bool? isPackageisFree,
            String? rentalId,
            String? code,
            int? selectedHours)
        updateSelectedPackage,
    required TResult Function(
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
            bool? shouldPreventBackNavigation)
        clearData,
    required TResult Function(PaymentSuccessResponse res, BuildContext context)
        handlePaymentSuccess,
    required TResult Function(BuildContext context) handlePaymentFailure,
  }) {
    return startFreePackage(deviceId, packageId, type, userHour);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? getPackageList,
    TResult? Function(BuildContext context)? rentPackage,
    TResult? Function(String deviceId, String packageId, bool showError,
            OrderType orderType)?
        sendPackageOtp,
    TResult? Function(PaymentSuccessResponse res)? verifyOrder,
    TResult? Function(
            bool isPackageReturn,
            bool isPackageFree,
            String otp,
            String? deviceId,
            String? packageId,
            String? rentalId,
            BuildContext? context,
            String? usedHour,
            String? totalCharge,
            OrderType orderType)?
        verifyPackageOtp,
    TResult? Function(BuildContext? context)? createPackageOrder,
    TResult? Function(BuildContext? context, String rentalId, String deviceId)?
        returnPackage,
    TResult? Function(String deviceId, String packageId, String duration,
            BuildContext context)?
        rentFreePackage,
    TResult? Function(
            String deviceId, String packageId, String type, String userHour)?
        startFreePackage,
    TResult? Function(
            String? packageId,
            String? amount,
            String? deviceId,
            String? deviceType,
            String? pendingAmount,
            bool? isPackageisFree,
            String? rentalId,
            String? code,
            int? selectedHours)?
        updateSelectedPackage,
    TResult? Function(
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
            bool? shouldPreventBackNavigation)?
        clearData,
    TResult? Function(PaymentSuccessResponse res, BuildContext context)?
        handlePaymentSuccess,
    TResult? Function(BuildContext context)? handlePaymentFailure,
  }) {
    return startFreePackage?.call(deviceId, packageId, type, userHour);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? getPackageList,
    TResult Function(BuildContext context)? rentPackage,
    TResult Function(String deviceId, String packageId, bool showError,
            OrderType orderType)?
        sendPackageOtp,
    TResult Function(PaymentSuccessResponse res)? verifyOrder,
    TResult Function(
            bool isPackageReturn,
            bool isPackageFree,
            String otp,
            String? deviceId,
            String? packageId,
            String? rentalId,
            BuildContext? context,
            String? usedHour,
            String? totalCharge,
            OrderType orderType)?
        verifyPackageOtp,
    TResult Function(BuildContext? context)? createPackageOrder,
    TResult Function(BuildContext? context, String rentalId, String deviceId)?
        returnPackage,
    TResult Function(String deviceId, String packageId, String duration,
            BuildContext context)?
        rentFreePackage,
    TResult Function(
            String deviceId, String packageId, String type, String userHour)?
        startFreePackage,
    TResult Function(
            String? packageId,
            String? amount,
            String? deviceId,
            String? deviceType,
            String? pendingAmount,
            bool? isPackageisFree,
            String? rentalId,
            String? code,
            int? selectedHours)?
        updateSelectedPackage,
    TResult Function(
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
            bool? shouldPreventBackNavigation)?
        clearData,
    TResult Function(PaymentSuccessResponse res, BuildContext context)?
        handlePaymentSuccess,
    TResult Function(BuildContext context)? handlePaymentFailure,
    required TResult orElse(),
  }) {
    if (startFreePackage != null) {
      return startFreePackage(deviceId, packageId, type, userHour);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_GetPackageList value) getPackageList,
    required TResult Function(_RentPackage value) rentPackage,
    required TResult Function(_SendPackageOtp value) sendPackageOtp,
    required TResult Function(_VerifyOrder value) verifyOrder,
    required TResult Function(_VerifyPackageOtp value) verifyPackageOtp,
    required TResult Function(_CreatePackageOrder value) createPackageOrder,
    required TResult Function(_ReturnPackage value) returnPackage,
    required TResult Function(_RentFreePackage value) rentFreePackage,
    required TResult Function(_StartFreePackage value) startFreePackage,
    required TResult Function(_UpdateSelectedPackage value)
        updateSelectedPackage,
    required TResult Function(_ClearData value) clearData,
    required TResult Function(_HandlePaymentSuccess value) handlePaymentSuccess,
    required TResult Function(_HandlePaymentFailure value) handlePaymentFailure,
  }) {
    return startFreePackage(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_GetPackageList value)? getPackageList,
    TResult? Function(_RentPackage value)? rentPackage,
    TResult? Function(_SendPackageOtp value)? sendPackageOtp,
    TResult? Function(_VerifyOrder value)? verifyOrder,
    TResult? Function(_VerifyPackageOtp value)? verifyPackageOtp,
    TResult? Function(_CreatePackageOrder value)? createPackageOrder,
    TResult? Function(_ReturnPackage value)? returnPackage,
    TResult? Function(_RentFreePackage value)? rentFreePackage,
    TResult? Function(_StartFreePackage value)? startFreePackage,
    TResult? Function(_UpdateSelectedPackage value)? updateSelectedPackage,
    TResult? Function(_ClearData value)? clearData,
    TResult? Function(_HandlePaymentSuccess value)? handlePaymentSuccess,
    TResult? Function(_HandlePaymentFailure value)? handlePaymentFailure,
  }) {
    return startFreePackage?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_GetPackageList value)? getPackageList,
    TResult Function(_RentPackage value)? rentPackage,
    TResult Function(_SendPackageOtp value)? sendPackageOtp,
    TResult Function(_VerifyOrder value)? verifyOrder,
    TResult Function(_VerifyPackageOtp value)? verifyPackageOtp,
    TResult Function(_CreatePackageOrder value)? createPackageOrder,
    TResult Function(_ReturnPackage value)? returnPackage,
    TResult Function(_RentFreePackage value)? rentFreePackage,
    TResult Function(_StartFreePackage value)? startFreePackage,
    TResult Function(_UpdateSelectedPackage value)? updateSelectedPackage,
    TResult Function(_ClearData value)? clearData,
    TResult Function(_HandlePaymentSuccess value)? handlePaymentSuccess,
    TResult Function(_HandlePaymentFailure value)? handlePaymentFailure,
    required TResult orElse(),
  }) {
    if (startFreePackage != null) {
      return startFreePackage(this);
    }
    return orElse();
  }
}

abstract class _StartFreePackage implements PackageEvent {
  const factory _StartFreePackage(
      {required final String deviceId,
      required final String packageId,
      required final String type,
      required final String userHour}) = _$StartFreePackageImpl;

  String get deviceId;
  String get packageId;
  String get type;
  String get userHour;

  /// Create a copy of PackageEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$StartFreePackageImplCopyWith<_$StartFreePackageImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$UpdateSelectedPackageImplCopyWith<$Res> {
  factory _$$UpdateSelectedPackageImplCopyWith(
          _$UpdateSelectedPackageImpl value,
          $Res Function(_$UpdateSelectedPackageImpl) then) =
      __$$UpdateSelectedPackageImplCopyWithImpl<$Res>;
  @useResult
  $Res call(
      {String? packageId,
      String? amount,
      String? deviceId,
      String? deviceType,
      String? pendingAmount,
      bool? isPackageisFree,
      String? rentalId,
      String? code,
      int? selectedHours});
}

/// @nodoc
class __$$UpdateSelectedPackageImplCopyWithImpl<$Res>
    extends _$PackageEventCopyWithImpl<$Res, _$UpdateSelectedPackageImpl>
    implements _$$UpdateSelectedPackageImplCopyWith<$Res> {
  __$$UpdateSelectedPackageImplCopyWithImpl(_$UpdateSelectedPackageImpl _value,
      $Res Function(_$UpdateSelectedPackageImpl) _then)
      : super(_value, _then);

  /// Create a copy of PackageEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? packageId = freezed,
    Object? amount = freezed,
    Object? deviceId = freezed,
    Object? deviceType = freezed,
    Object? pendingAmount = freezed,
    Object? isPackageisFree = freezed,
    Object? rentalId = freezed,
    Object? code = freezed,
    Object? selectedHours = freezed,
  }) {
    return _then(_$UpdateSelectedPackageImpl(
      packageId: freezed == packageId
          ? _value.packageId
          : packageId // ignore: cast_nullable_to_non_nullable
              as String?,
      amount: freezed == amount
          ? _value.amount
          : amount // ignore: cast_nullable_to_non_nullable
              as String?,
      deviceId: freezed == deviceId
          ? _value.deviceId
          : deviceId // ignore: cast_nullable_to_non_nullable
              as String?,
      deviceType: freezed == deviceType
          ? _value.deviceType
          : deviceType // ignore: cast_nullable_to_non_nullable
              as String?,
      pendingAmount: freezed == pendingAmount
          ? _value.pendingAmount
          : pendingAmount // ignore: cast_nullable_to_non_nullable
              as String?,
      isPackageisFree: freezed == isPackageisFree
          ? _value.isPackageisFree
          : isPackageisFree // ignore: cast_nullable_to_non_nullable
              as bool?,
      rentalId: freezed == rentalId
          ? _value.rentalId
          : rentalId // ignore: cast_nullable_to_non_nullable
              as String?,
      code: freezed == code
          ? _value.code
          : code // ignore: cast_nullable_to_non_nullable
              as String?,
      selectedHours: freezed == selectedHours
          ? _value.selectedHours
          : selectedHours // ignore: cast_nullable_to_non_nullable
              as int?,
    ));
  }
}

/// @nodoc

class _$UpdateSelectedPackageImpl implements _UpdateSelectedPackage {
  const _$UpdateSelectedPackageImpl(
      {this.packageId,
      this.amount,
      this.deviceId,
      this.deviceType,
      this.pendingAmount,
      this.isPackageisFree,
      this.rentalId,
      this.code,
      this.selectedHours});

  @override
  final String? packageId;
  @override
  final String? amount;
  @override
  final String? deviceId;
  @override
  final String? deviceType;
  @override
  final String? pendingAmount;
  @override
  final bool? isPackageisFree;
  @override
  final String? rentalId;
  @override
  final String? code;
  @override
  final int? selectedHours;

  @override
  String toString() {
    return 'PackageEvent.updateSelectedPackage(packageId: $packageId, amount: $amount, deviceId: $deviceId, deviceType: $deviceType, pendingAmount: $pendingAmount, isPackageisFree: $isPackageisFree, rentalId: $rentalId, code: $code, selectedHours: $selectedHours)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$UpdateSelectedPackageImpl &&
            (identical(other.packageId, packageId) ||
                other.packageId == packageId) &&
            (identical(other.amount, amount) || other.amount == amount) &&
            (identical(other.deviceId, deviceId) ||
                other.deviceId == deviceId) &&
            (identical(other.deviceType, deviceType) ||
                other.deviceType == deviceType) &&
            (identical(other.pendingAmount, pendingAmount) ||
                other.pendingAmount == pendingAmount) &&
            (identical(other.isPackageisFree, isPackageisFree) ||
                other.isPackageisFree == isPackageisFree) &&
            (identical(other.rentalId, rentalId) ||
                other.rentalId == rentalId) &&
            (identical(other.code, code) || other.code == code) &&
            (identical(other.selectedHours, selectedHours) ||
                other.selectedHours == selectedHours));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      packageId,
      amount,
      deviceId,
      deviceType,
      pendingAmount,
      isPackageisFree,
      rentalId,
      code,
      selectedHours);

  /// Create a copy of PackageEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$UpdateSelectedPackageImplCopyWith<_$UpdateSelectedPackageImpl>
      get copyWith => __$$UpdateSelectedPackageImplCopyWithImpl<
          _$UpdateSelectedPackageImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() getPackageList,
    required TResult Function(BuildContext context) rentPackage,
    required TResult Function(String deviceId, String packageId, bool showError,
            OrderType orderType)
        sendPackageOtp,
    required TResult Function(PaymentSuccessResponse res) verifyOrder,
    required TResult Function(
            bool isPackageReturn,
            bool isPackageFree,
            String otp,
            String? deviceId,
            String? packageId,
            String? rentalId,
            BuildContext? context,
            String? usedHour,
            String? totalCharge,
            OrderType orderType)
        verifyPackageOtp,
    required TResult Function(BuildContext? context) createPackageOrder,
    required TResult Function(
            BuildContext? context, String rentalId, String deviceId)
        returnPackage,
    required TResult Function(String deviceId, String packageId,
            String duration, BuildContext context)
        rentFreePackage,
    required TResult Function(
            String deviceId, String packageId, String type, String userHour)
        startFreePackage,
    required TResult Function(
            String? packageId,
            String? amount,
            String? deviceId,
            String? deviceType,
            String? pendingAmount,
            bool? isPackageisFree,
            String? rentalId,
            String? code,
            int? selectedHours)
        updateSelectedPackage,
    required TResult Function(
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
            bool? shouldPreventBackNavigation)
        clearData,
    required TResult Function(PaymentSuccessResponse res, BuildContext context)
        handlePaymentSuccess,
    required TResult Function(BuildContext context) handlePaymentFailure,
  }) {
    return updateSelectedPackage(packageId, amount, deviceId, deviceType,
        pendingAmount, isPackageisFree, rentalId, code, selectedHours);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? getPackageList,
    TResult? Function(BuildContext context)? rentPackage,
    TResult? Function(String deviceId, String packageId, bool showError,
            OrderType orderType)?
        sendPackageOtp,
    TResult? Function(PaymentSuccessResponse res)? verifyOrder,
    TResult? Function(
            bool isPackageReturn,
            bool isPackageFree,
            String otp,
            String? deviceId,
            String? packageId,
            String? rentalId,
            BuildContext? context,
            String? usedHour,
            String? totalCharge,
            OrderType orderType)?
        verifyPackageOtp,
    TResult? Function(BuildContext? context)? createPackageOrder,
    TResult? Function(BuildContext? context, String rentalId, String deviceId)?
        returnPackage,
    TResult? Function(String deviceId, String packageId, String duration,
            BuildContext context)?
        rentFreePackage,
    TResult? Function(
            String deviceId, String packageId, String type, String userHour)?
        startFreePackage,
    TResult? Function(
            String? packageId,
            String? amount,
            String? deviceId,
            String? deviceType,
            String? pendingAmount,
            bool? isPackageisFree,
            String? rentalId,
            String? code,
            int? selectedHours)?
        updateSelectedPackage,
    TResult? Function(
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
            bool? shouldPreventBackNavigation)?
        clearData,
    TResult? Function(PaymentSuccessResponse res, BuildContext context)?
        handlePaymentSuccess,
    TResult? Function(BuildContext context)? handlePaymentFailure,
  }) {
    return updateSelectedPackage?.call(packageId, amount, deviceId, deviceType,
        pendingAmount, isPackageisFree, rentalId, code, selectedHours);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? getPackageList,
    TResult Function(BuildContext context)? rentPackage,
    TResult Function(String deviceId, String packageId, bool showError,
            OrderType orderType)?
        sendPackageOtp,
    TResult Function(PaymentSuccessResponse res)? verifyOrder,
    TResult Function(
            bool isPackageReturn,
            bool isPackageFree,
            String otp,
            String? deviceId,
            String? packageId,
            String? rentalId,
            BuildContext? context,
            String? usedHour,
            String? totalCharge,
            OrderType orderType)?
        verifyPackageOtp,
    TResult Function(BuildContext? context)? createPackageOrder,
    TResult Function(BuildContext? context, String rentalId, String deviceId)?
        returnPackage,
    TResult Function(String deviceId, String packageId, String duration,
            BuildContext context)?
        rentFreePackage,
    TResult Function(
            String deviceId, String packageId, String type, String userHour)?
        startFreePackage,
    TResult Function(
            String? packageId,
            String? amount,
            String? deviceId,
            String? deviceType,
            String? pendingAmount,
            bool? isPackageisFree,
            String? rentalId,
            String? code,
            int? selectedHours)?
        updateSelectedPackage,
    TResult Function(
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
            bool? shouldPreventBackNavigation)?
        clearData,
    TResult Function(PaymentSuccessResponse res, BuildContext context)?
        handlePaymentSuccess,
    TResult Function(BuildContext context)? handlePaymentFailure,
    required TResult orElse(),
  }) {
    if (updateSelectedPackage != null) {
      return updateSelectedPackage(packageId, amount, deviceId, deviceType,
          pendingAmount, isPackageisFree, rentalId, code, selectedHours);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_GetPackageList value) getPackageList,
    required TResult Function(_RentPackage value) rentPackage,
    required TResult Function(_SendPackageOtp value) sendPackageOtp,
    required TResult Function(_VerifyOrder value) verifyOrder,
    required TResult Function(_VerifyPackageOtp value) verifyPackageOtp,
    required TResult Function(_CreatePackageOrder value) createPackageOrder,
    required TResult Function(_ReturnPackage value) returnPackage,
    required TResult Function(_RentFreePackage value) rentFreePackage,
    required TResult Function(_StartFreePackage value) startFreePackage,
    required TResult Function(_UpdateSelectedPackage value)
        updateSelectedPackage,
    required TResult Function(_ClearData value) clearData,
    required TResult Function(_HandlePaymentSuccess value) handlePaymentSuccess,
    required TResult Function(_HandlePaymentFailure value) handlePaymentFailure,
  }) {
    return updateSelectedPackage(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_GetPackageList value)? getPackageList,
    TResult? Function(_RentPackage value)? rentPackage,
    TResult? Function(_SendPackageOtp value)? sendPackageOtp,
    TResult? Function(_VerifyOrder value)? verifyOrder,
    TResult? Function(_VerifyPackageOtp value)? verifyPackageOtp,
    TResult? Function(_CreatePackageOrder value)? createPackageOrder,
    TResult? Function(_ReturnPackage value)? returnPackage,
    TResult? Function(_RentFreePackage value)? rentFreePackage,
    TResult? Function(_StartFreePackage value)? startFreePackage,
    TResult? Function(_UpdateSelectedPackage value)? updateSelectedPackage,
    TResult? Function(_ClearData value)? clearData,
    TResult? Function(_HandlePaymentSuccess value)? handlePaymentSuccess,
    TResult? Function(_HandlePaymentFailure value)? handlePaymentFailure,
  }) {
    return updateSelectedPackage?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_GetPackageList value)? getPackageList,
    TResult Function(_RentPackage value)? rentPackage,
    TResult Function(_SendPackageOtp value)? sendPackageOtp,
    TResult Function(_VerifyOrder value)? verifyOrder,
    TResult Function(_VerifyPackageOtp value)? verifyPackageOtp,
    TResult Function(_CreatePackageOrder value)? createPackageOrder,
    TResult Function(_ReturnPackage value)? returnPackage,
    TResult Function(_RentFreePackage value)? rentFreePackage,
    TResult Function(_StartFreePackage value)? startFreePackage,
    TResult Function(_UpdateSelectedPackage value)? updateSelectedPackage,
    TResult Function(_ClearData value)? clearData,
    TResult Function(_HandlePaymentSuccess value)? handlePaymentSuccess,
    TResult Function(_HandlePaymentFailure value)? handlePaymentFailure,
    required TResult orElse(),
  }) {
    if (updateSelectedPackage != null) {
      return updateSelectedPackage(this);
    }
    return orElse();
  }
}

abstract class _UpdateSelectedPackage implements PackageEvent {
  const factory _UpdateSelectedPackage(
      {final String? packageId,
      final String? amount,
      final String? deviceId,
      final String? deviceType,
      final String? pendingAmount,
      final bool? isPackageisFree,
      final String? rentalId,
      final String? code,
      final int? selectedHours}) = _$UpdateSelectedPackageImpl;

  String? get packageId;
  String? get amount;
  String? get deviceId;
  String? get deviceType;
  String? get pendingAmount;
  bool? get isPackageisFree;
  String? get rentalId;
  String? get code;
  int? get selectedHours;

  /// Create a copy of PackageEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$UpdateSelectedPackageImplCopyWith<_$UpdateSelectedPackageImpl>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$ClearDataImplCopyWith<$Res> {
  factory _$$ClearDataImplCopyWith(
          _$ClearDataImpl value, $Res Function(_$ClearDataImpl) then) =
      __$$ClearDataImplCopyWithImpl<$Res>;
  @useResult
  $Res call(
      {bool? isLoading,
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
      bool? shouldPreventBackNavigation});
}

/// @nodoc
class __$$ClearDataImplCopyWithImpl<$Res>
    extends _$PackageEventCopyWithImpl<$Res, _$ClearDataImpl>
    implements _$$ClearDataImplCopyWith<$Res> {
  __$$ClearDataImplCopyWithImpl(
      _$ClearDataImpl _value, $Res Function(_$ClearDataImpl) _then)
      : super(_value, _then);

  /// Create a copy of PackageEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? isLoading = freezed,
    Object? error = freezed,
    Object? otpError = freezed,
    Object? packageList = freezed,
    Object? rentalId = freezed,
    Object? otpVerified = freezed,
    Object? otpSent = freezed,
    Object? packageReturnedStatus = freezed,
    Object? selectedPackageId = freezed,
    Object? selectedPackageAmount = freezed,
    Object? selectedDeviceId = freezed,
    Object? selectedDeviceType = freezed,
    Object? isPackageisFree = freezed,
    Object? returnError = freezed,
    Object? isReturn = freezed,
    Object? pendingAmount = freezed,
    Object? isProcessingPayment = freezed,
    Object? orderId = freezed,
    Object? shouldPreventBackNavigation = freezed,
  }) {
    return _then(_$ClearDataImpl(
      isLoading: freezed == isLoading
          ? _value.isLoading
          : isLoading // ignore: cast_nullable_to_non_nullable
              as bool?,
      error: freezed == error
          ? _value.error
          : error // ignore: cast_nullable_to_non_nullable
              as String?,
      otpError: freezed == otpError
          ? _value.otpError
          : otpError // ignore: cast_nullable_to_non_nullable
              as String?,
      packageList: freezed == packageList
          ? _value._packageList
          : packageList // ignore: cast_nullable_to_non_nullable
              as List<PackageModel>?,
      rentalId: freezed == rentalId
          ? _value.rentalId
          : rentalId // ignore: cast_nullable_to_non_nullable
              as String?,
      otpVerified: freezed == otpVerified
          ? _value.otpVerified
          : otpVerified // ignore: cast_nullable_to_non_nullable
              as bool?,
      otpSent: freezed == otpSent
          ? _value.otpSent
          : otpSent // ignore: cast_nullable_to_non_nullable
              as bool?,
      packageReturnedStatus: freezed == packageReturnedStatus
          ? _value.packageReturnedStatus
          : packageReturnedStatus // ignore: cast_nullable_to_non_nullable
              as bool?,
      selectedPackageId: freezed == selectedPackageId
          ? _value.selectedPackageId
          : selectedPackageId // ignore: cast_nullable_to_non_nullable
              as String?,
      selectedPackageAmount: freezed == selectedPackageAmount
          ? _value.selectedPackageAmount
          : selectedPackageAmount // ignore: cast_nullable_to_non_nullable
              as String?,
      selectedDeviceId: freezed == selectedDeviceId
          ? _value.selectedDeviceId
          : selectedDeviceId // ignore: cast_nullable_to_non_nullable
              as String?,
      selectedDeviceType: freezed == selectedDeviceType
          ? _value.selectedDeviceType
          : selectedDeviceType // ignore: cast_nullable_to_non_nullable
              as String?,
      isPackageisFree: freezed == isPackageisFree
          ? _value.isPackageisFree
          : isPackageisFree // ignore: cast_nullable_to_non_nullable
              as bool?,
      returnError: freezed == returnError
          ? _value.returnError
          : returnError // ignore: cast_nullable_to_non_nullable
              as String?,
      isReturn: freezed == isReturn
          ? _value.isReturn
          : isReturn // ignore: cast_nullable_to_non_nullable
              as bool?,
      pendingAmount: freezed == pendingAmount
          ? _value.pendingAmount
          : pendingAmount // ignore: cast_nullable_to_non_nullable
              as String?,
      isProcessingPayment: freezed == isProcessingPayment
          ? _value.isProcessingPayment
          : isProcessingPayment // ignore: cast_nullable_to_non_nullable
              as bool?,
      orderId: freezed == orderId
          ? _value.orderId
          : orderId // ignore: cast_nullable_to_non_nullable
              as String?,
      shouldPreventBackNavigation: freezed == shouldPreventBackNavigation
          ? _value.shouldPreventBackNavigation
          : shouldPreventBackNavigation // ignore: cast_nullable_to_non_nullable
              as bool?,
    ));
  }
}

/// @nodoc

class _$ClearDataImpl implements _ClearData {
  const _$ClearDataImpl(
      {this.isLoading,
      this.error,
      this.otpError,
      final List<PackageModel>? packageList,
      this.rentalId,
      this.otpVerified,
      this.otpSent,
      this.packageReturnedStatus,
      this.selectedPackageId,
      this.selectedPackageAmount,
      this.selectedDeviceId,
      this.selectedDeviceType,
      this.isPackageisFree,
      this.returnError,
      this.isReturn,
      this.pendingAmount,
      this.isProcessingPayment,
      this.orderId,
      this.shouldPreventBackNavigation})
      : _packageList = packageList;

  @override
  final bool? isLoading;
  @override
  final String? error;
  @override
  final String? otpError;
  final List<PackageModel>? _packageList;
  @override
  List<PackageModel>? get packageList {
    final value = _packageList;
    if (value == null) return null;
    if (_packageList is EqualUnmodifiableListView) return _packageList;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  @override
  final String? rentalId;
  @override
  final bool? otpVerified;
  @override
  final bool? otpSent;
  @override
  final bool? packageReturnedStatus;
  @override
  final String? selectedPackageId;
  @override
  final String? selectedPackageAmount;
  @override
  final String? selectedDeviceId;
  @override
  final String? selectedDeviceType;
  @override
  final bool? isPackageisFree;
  @override
  final String? returnError;
  @override
  final bool? isReturn;
  @override
  final String? pendingAmount;
  @override
  final bool? isProcessingPayment;
  @override
  final String? orderId;
  @override
  final bool? shouldPreventBackNavigation;

  @override
  String toString() {
    return 'PackageEvent.clearData(isLoading: $isLoading, error: $error, otpError: $otpError, packageList: $packageList, rentalId: $rentalId, otpVerified: $otpVerified, otpSent: $otpSent, packageReturnedStatus: $packageReturnedStatus, selectedPackageId: $selectedPackageId, selectedPackageAmount: $selectedPackageAmount, selectedDeviceId: $selectedDeviceId, selectedDeviceType: $selectedDeviceType, isPackageisFree: $isPackageisFree, returnError: $returnError, isReturn: $isReturn, pendingAmount: $pendingAmount, isProcessingPayment: $isProcessingPayment, orderId: $orderId, shouldPreventBackNavigation: $shouldPreventBackNavigation)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ClearDataImpl &&
            (identical(other.isLoading, isLoading) ||
                other.isLoading == isLoading) &&
            (identical(other.error, error) || other.error == error) &&
            (identical(other.otpError, otpError) ||
                other.otpError == otpError) &&
            const DeepCollectionEquality()
                .equals(other._packageList, _packageList) &&
            (identical(other.rentalId, rentalId) ||
                other.rentalId == rentalId) &&
            (identical(other.otpVerified, otpVerified) ||
                other.otpVerified == otpVerified) &&
            (identical(other.otpSent, otpSent) || other.otpSent == otpSent) &&
            (identical(other.packageReturnedStatus, packageReturnedStatus) ||
                other.packageReturnedStatus == packageReturnedStatus) &&
            (identical(other.selectedPackageId, selectedPackageId) ||
                other.selectedPackageId == selectedPackageId) &&
            (identical(other.selectedPackageAmount, selectedPackageAmount) ||
                other.selectedPackageAmount == selectedPackageAmount) &&
            (identical(other.selectedDeviceId, selectedDeviceId) ||
                other.selectedDeviceId == selectedDeviceId) &&
            (identical(other.selectedDeviceType, selectedDeviceType) ||
                other.selectedDeviceType == selectedDeviceType) &&
            (identical(other.isPackageisFree, isPackageisFree) ||
                other.isPackageisFree == isPackageisFree) &&
            (identical(other.returnError, returnError) ||
                other.returnError == returnError) &&
            (identical(other.isReturn, isReturn) ||
                other.isReturn == isReturn) &&
            (identical(other.pendingAmount, pendingAmount) ||
                other.pendingAmount == pendingAmount) &&
            (identical(other.isProcessingPayment, isProcessingPayment) ||
                other.isProcessingPayment == isProcessingPayment) &&
            (identical(other.orderId, orderId) || other.orderId == orderId) &&
            (identical(other.shouldPreventBackNavigation,
                    shouldPreventBackNavigation) ||
                other.shouldPreventBackNavigation ==
                    shouldPreventBackNavigation));
  }

  @override
  int get hashCode => Object.hashAll([
        runtimeType,
        isLoading,
        error,
        otpError,
        const DeepCollectionEquality().hash(_packageList),
        rentalId,
        otpVerified,
        otpSent,
        packageReturnedStatus,
        selectedPackageId,
        selectedPackageAmount,
        selectedDeviceId,
        selectedDeviceType,
        isPackageisFree,
        returnError,
        isReturn,
        pendingAmount,
        isProcessingPayment,
        orderId,
        shouldPreventBackNavigation
      ]);

  /// Create a copy of PackageEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ClearDataImplCopyWith<_$ClearDataImpl> get copyWith =>
      __$$ClearDataImplCopyWithImpl<_$ClearDataImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() getPackageList,
    required TResult Function(BuildContext context) rentPackage,
    required TResult Function(String deviceId, String packageId, bool showError,
            OrderType orderType)
        sendPackageOtp,
    required TResult Function(PaymentSuccessResponse res) verifyOrder,
    required TResult Function(
            bool isPackageReturn,
            bool isPackageFree,
            String otp,
            String? deviceId,
            String? packageId,
            String? rentalId,
            BuildContext? context,
            String? usedHour,
            String? totalCharge,
            OrderType orderType)
        verifyPackageOtp,
    required TResult Function(BuildContext? context) createPackageOrder,
    required TResult Function(
            BuildContext? context, String rentalId, String deviceId)
        returnPackage,
    required TResult Function(String deviceId, String packageId,
            String duration, BuildContext context)
        rentFreePackage,
    required TResult Function(
            String deviceId, String packageId, String type, String userHour)
        startFreePackage,
    required TResult Function(
            String? packageId,
            String? amount,
            String? deviceId,
            String? deviceType,
            String? pendingAmount,
            bool? isPackageisFree,
            String? rentalId,
            String? code,
            int? selectedHours)
        updateSelectedPackage,
    required TResult Function(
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
            bool? shouldPreventBackNavigation)
        clearData,
    required TResult Function(PaymentSuccessResponse res, BuildContext context)
        handlePaymentSuccess,
    required TResult Function(BuildContext context) handlePaymentFailure,
  }) {
    return clearData(
        isLoading,
        error,
        otpError,
        packageList,
        rentalId,
        otpVerified,
        otpSent,
        packageReturnedStatus,
        selectedPackageId,
        selectedPackageAmount,
        selectedDeviceId,
        selectedDeviceType,
        isPackageisFree,
        returnError,
        isReturn,
        pendingAmount,
        isProcessingPayment,
        orderId,
        shouldPreventBackNavigation);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? getPackageList,
    TResult? Function(BuildContext context)? rentPackage,
    TResult? Function(String deviceId, String packageId, bool showError,
            OrderType orderType)?
        sendPackageOtp,
    TResult? Function(PaymentSuccessResponse res)? verifyOrder,
    TResult? Function(
            bool isPackageReturn,
            bool isPackageFree,
            String otp,
            String? deviceId,
            String? packageId,
            String? rentalId,
            BuildContext? context,
            String? usedHour,
            String? totalCharge,
            OrderType orderType)?
        verifyPackageOtp,
    TResult? Function(BuildContext? context)? createPackageOrder,
    TResult? Function(BuildContext? context, String rentalId, String deviceId)?
        returnPackage,
    TResult? Function(String deviceId, String packageId, String duration,
            BuildContext context)?
        rentFreePackage,
    TResult? Function(
            String deviceId, String packageId, String type, String userHour)?
        startFreePackage,
    TResult? Function(
            String? packageId,
            String? amount,
            String? deviceId,
            String? deviceType,
            String? pendingAmount,
            bool? isPackageisFree,
            String? rentalId,
            String? code,
            int? selectedHours)?
        updateSelectedPackage,
    TResult? Function(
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
            bool? shouldPreventBackNavigation)?
        clearData,
    TResult? Function(PaymentSuccessResponse res, BuildContext context)?
        handlePaymentSuccess,
    TResult? Function(BuildContext context)? handlePaymentFailure,
  }) {
    return clearData?.call(
        isLoading,
        error,
        otpError,
        packageList,
        rentalId,
        otpVerified,
        otpSent,
        packageReturnedStatus,
        selectedPackageId,
        selectedPackageAmount,
        selectedDeviceId,
        selectedDeviceType,
        isPackageisFree,
        returnError,
        isReturn,
        pendingAmount,
        isProcessingPayment,
        orderId,
        shouldPreventBackNavigation);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? getPackageList,
    TResult Function(BuildContext context)? rentPackage,
    TResult Function(String deviceId, String packageId, bool showError,
            OrderType orderType)?
        sendPackageOtp,
    TResult Function(PaymentSuccessResponse res)? verifyOrder,
    TResult Function(
            bool isPackageReturn,
            bool isPackageFree,
            String otp,
            String? deviceId,
            String? packageId,
            String? rentalId,
            BuildContext? context,
            String? usedHour,
            String? totalCharge,
            OrderType orderType)?
        verifyPackageOtp,
    TResult Function(BuildContext? context)? createPackageOrder,
    TResult Function(BuildContext? context, String rentalId, String deviceId)?
        returnPackage,
    TResult Function(String deviceId, String packageId, String duration,
            BuildContext context)?
        rentFreePackage,
    TResult Function(
            String deviceId, String packageId, String type, String userHour)?
        startFreePackage,
    TResult Function(
            String? packageId,
            String? amount,
            String? deviceId,
            String? deviceType,
            String? pendingAmount,
            bool? isPackageisFree,
            String? rentalId,
            String? code,
            int? selectedHours)?
        updateSelectedPackage,
    TResult Function(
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
            bool? shouldPreventBackNavigation)?
        clearData,
    TResult Function(PaymentSuccessResponse res, BuildContext context)?
        handlePaymentSuccess,
    TResult Function(BuildContext context)? handlePaymentFailure,
    required TResult orElse(),
  }) {
    if (clearData != null) {
      return clearData(
          isLoading,
          error,
          otpError,
          packageList,
          rentalId,
          otpVerified,
          otpSent,
          packageReturnedStatus,
          selectedPackageId,
          selectedPackageAmount,
          selectedDeviceId,
          selectedDeviceType,
          isPackageisFree,
          returnError,
          isReturn,
          pendingAmount,
          isProcessingPayment,
          orderId,
          shouldPreventBackNavigation);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_GetPackageList value) getPackageList,
    required TResult Function(_RentPackage value) rentPackage,
    required TResult Function(_SendPackageOtp value) sendPackageOtp,
    required TResult Function(_VerifyOrder value) verifyOrder,
    required TResult Function(_VerifyPackageOtp value) verifyPackageOtp,
    required TResult Function(_CreatePackageOrder value) createPackageOrder,
    required TResult Function(_ReturnPackage value) returnPackage,
    required TResult Function(_RentFreePackage value) rentFreePackage,
    required TResult Function(_StartFreePackage value) startFreePackage,
    required TResult Function(_UpdateSelectedPackage value)
        updateSelectedPackage,
    required TResult Function(_ClearData value) clearData,
    required TResult Function(_HandlePaymentSuccess value) handlePaymentSuccess,
    required TResult Function(_HandlePaymentFailure value) handlePaymentFailure,
  }) {
    return clearData(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_GetPackageList value)? getPackageList,
    TResult? Function(_RentPackage value)? rentPackage,
    TResult? Function(_SendPackageOtp value)? sendPackageOtp,
    TResult? Function(_VerifyOrder value)? verifyOrder,
    TResult? Function(_VerifyPackageOtp value)? verifyPackageOtp,
    TResult? Function(_CreatePackageOrder value)? createPackageOrder,
    TResult? Function(_ReturnPackage value)? returnPackage,
    TResult? Function(_RentFreePackage value)? rentFreePackage,
    TResult? Function(_StartFreePackage value)? startFreePackage,
    TResult? Function(_UpdateSelectedPackage value)? updateSelectedPackage,
    TResult? Function(_ClearData value)? clearData,
    TResult? Function(_HandlePaymentSuccess value)? handlePaymentSuccess,
    TResult? Function(_HandlePaymentFailure value)? handlePaymentFailure,
  }) {
    return clearData?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_GetPackageList value)? getPackageList,
    TResult Function(_RentPackage value)? rentPackage,
    TResult Function(_SendPackageOtp value)? sendPackageOtp,
    TResult Function(_VerifyOrder value)? verifyOrder,
    TResult Function(_VerifyPackageOtp value)? verifyPackageOtp,
    TResult Function(_CreatePackageOrder value)? createPackageOrder,
    TResult Function(_ReturnPackage value)? returnPackage,
    TResult Function(_RentFreePackage value)? rentFreePackage,
    TResult Function(_StartFreePackage value)? startFreePackage,
    TResult Function(_UpdateSelectedPackage value)? updateSelectedPackage,
    TResult Function(_ClearData value)? clearData,
    TResult Function(_HandlePaymentSuccess value)? handlePaymentSuccess,
    TResult Function(_HandlePaymentFailure value)? handlePaymentFailure,
    required TResult orElse(),
  }) {
    if (clearData != null) {
      return clearData(this);
    }
    return orElse();
  }
}

abstract class _ClearData implements PackageEvent {
  const factory _ClearData(
      {final bool? isLoading,
      final String? error,
      final String? otpError,
      final List<PackageModel>? packageList,
      final String? rentalId,
      final bool? otpVerified,
      final bool? otpSent,
      final bool? packageReturnedStatus,
      final String? selectedPackageId,
      final String? selectedPackageAmount,
      final String? selectedDeviceId,
      final String? selectedDeviceType,
      final bool? isPackageisFree,
      final String? returnError,
      final bool? isReturn,
      final String? pendingAmount,
      final bool? isProcessingPayment,
      final String? orderId,
      final bool? shouldPreventBackNavigation}) = _$ClearDataImpl;

  bool? get isLoading;
  String? get error;
  String? get otpError;
  List<PackageModel>? get packageList;
  String? get rentalId;
  bool? get otpVerified;
  bool? get otpSent;
  bool? get packageReturnedStatus;
  String? get selectedPackageId;
  String? get selectedPackageAmount;
  String? get selectedDeviceId;
  String? get selectedDeviceType;
  bool? get isPackageisFree;
  String? get returnError;
  bool? get isReturn;
  String? get pendingAmount;
  bool? get isProcessingPayment;
  String? get orderId;
  bool? get shouldPreventBackNavigation;

  /// Create a copy of PackageEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ClearDataImplCopyWith<_$ClearDataImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$HandlePaymentSuccessImplCopyWith<$Res> {
  factory _$$HandlePaymentSuccessImplCopyWith(_$HandlePaymentSuccessImpl value,
          $Res Function(_$HandlePaymentSuccessImpl) then) =
      __$$HandlePaymentSuccessImplCopyWithImpl<$Res>;
  @useResult
  $Res call({PaymentSuccessResponse res, BuildContext context});
}

/// @nodoc
class __$$HandlePaymentSuccessImplCopyWithImpl<$Res>
    extends _$PackageEventCopyWithImpl<$Res, _$HandlePaymentSuccessImpl>
    implements _$$HandlePaymentSuccessImplCopyWith<$Res> {
  __$$HandlePaymentSuccessImplCopyWithImpl(_$HandlePaymentSuccessImpl _value,
      $Res Function(_$HandlePaymentSuccessImpl) _then)
      : super(_value, _then);

  /// Create a copy of PackageEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? res = null,
    Object? context = null,
  }) {
    return _then(_$HandlePaymentSuccessImpl(
      res: null == res
          ? _value.res
          : res // ignore: cast_nullable_to_non_nullable
              as PaymentSuccessResponse,
      context: null == context
          ? _value.context
          : context // ignore: cast_nullable_to_non_nullable
              as BuildContext,
    ));
  }
}

/// @nodoc

class _$HandlePaymentSuccessImpl implements _HandlePaymentSuccess {
  const _$HandlePaymentSuccessImpl({required this.res, required this.context});

  @override
  final PaymentSuccessResponse res;
  @override
  final BuildContext context;

  @override
  String toString() {
    return 'PackageEvent.handlePaymentSuccess(res: $res, context: $context)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$HandlePaymentSuccessImpl &&
            (identical(other.res, res) || other.res == res) &&
            (identical(other.context, context) || other.context == context));
  }

  @override
  int get hashCode => Object.hash(runtimeType, res, context);

  /// Create a copy of PackageEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$HandlePaymentSuccessImplCopyWith<_$HandlePaymentSuccessImpl>
      get copyWith =>
          __$$HandlePaymentSuccessImplCopyWithImpl<_$HandlePaymentSuccessImpl>(
              this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() getPackageList,
    required TResult Function(BuildContext context) rentPackage,
    required TResult Function(String deviceId, String packageId, bool showError,
            OrderType orderType)
        sendPackageOtp,
    required TResult Function(PaymentSuccessResponse res) verifyOrder,
    required TResult Function(
            bool isPackageReturn,
            bool isPackageFree,
            String otp,
            String? deviceId,
            String? packageId,
            String? rentalId,
            BuildContext? context,
            String? usedHour,
            String? totalCharge,
            OrderType orderType)
        verifyPackageOtp,
    required TResult Function(BuildContext? context) createPackageOrder,
    required TResult Function(
            BuildContext? context, String rentalId, String deviceId)
        returnPackage,
    required TResult Function(String deviceId, String packageId,
            String duration, BuildContext context)
        rentFreePackage,
    required TResult Function(
            String deviceId, String packageId, String type, String userHour)
        startFreePackage,
    required TResult Function(
            String? packageId,
            String? amount,
            String? deviceId,
            String? deviceType,
            String? pendingAmount,
            bool? isPackageisFree,
            String? rentalId,
            String? code,
            int? selectedHours)
        updateSelectedPackage,
    required TResult Function(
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
            bool? shouldPreventBackNavigation)
        clearData,
    required TResult Function(PaymentSuccessResponse res, BuildContext context)
        handlePaymentSuccess,
    required TResult Function(BuildContext context) handlePaymentFailure,
  }) {
    return handlePaymentSuccess(res, context);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? getPackageList,
    TResult? Function(BuildContext context)? rentPackage,
    TResult? Function(String deviceId, String packageId, bool showError,
            OrderType orderType)?
        sendPackageOtp,
    TResult? Function(PaymentSuccessResponse res)? verifyOrder,
    TResult? Function(
            bool isPackageReturn,
            bool isPackageFree,
            String otp,
            String? deviceId,
            String? packageId,
            String? rentalId,
            BuildContext? context,
            String? usedHour,
            String? totalCharge,
            OrderType orderType)?
        verifyPackageOtp,
    TResult? Function(BuildContext? context)? createPackageOrder,
    TResult? Function(BuildContext? context, String rentalId, String deviceId)?
        returnPackage,
    TResult? Function(String deviceId, String packageId, String duration,
            BuildContext context)?
        rentFreePackage,
    TResult? Function(
            String deviceId, String packageId, String type, String userHour)?
        startFreePackage,
    TResult? Function(
            String? packageId,
            String? amount,
            String? deviceId,
            String? deviceType,
            String? pendingAmount,
            bool? isPackageisFree,
            String? rentalId,
            String? code,
            int? selectedHours)?
        updateSelectedPackage,
    TResult? Function(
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
            bool? shouldPreventBackNavigation)?
        clearData,
    TResult? Function(PaymentSuccessResponse res, BuildContext context)?
        handlePaymentSuccess,
    TResult? Function(BuildContext context)? handlePaymentFailure,
  }) {
    return handlePaymentSuccess?.call(res, context);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? getPackageList,
    TResult Function(BuildContext context)? rentPackage,
    TResult Function(String deviceId, String packageId, bool showError,
            OrderType orderType)?
        sendPackageOtp,
    TResult Function(PaymentSuccessResponse res)? verifyOrder,
    TResult Function(
            bool isPackageReturn,
            bool isPackageFree,
            String otp,
            String? deviceId,
            String? packageId,
            String? rentalId,
            BuildContext? context,
            String? usedHour,
            String? totalCharge,
            OrderType orderType)?
        verifyPackageOtp,
    TResult Function(BuildContext? context)? createPackageOrder,
    TResult Function(BuildContext? context, String rentalId, String deviceId)?
        returnPackage,
    TResult Function(String deviceId, String packageId, String duration,
            BuildContext context)?
        rentFreePackage,
    TResult Function(
            String deviceId, String packageId, String type, String userHour)?
        startFreePackage,
    TResult Function(
            String? packageId,
            String? amount,
            String? deviceId,
            String? deviceType,
            String? pendingAmount,
            bool? isPackageisFree,
            String? rentalId,
            String? code,
            int? selectedHours)?
        updateSelectedPackage,
    TResult Function(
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
            bool? shouldPreventBackNavigation)?
        clearData,
    TResult Function(PaymentSuccessResponse res, BuildContext context)?
        handlePaymentSuccess,
    TResult Function(BuildContext context)? handlePaymentFailure,
    required TResult orElse(),
  }) {
    if (handlePaymentSuccess != null) {
      return handlePaymentSuccess(res, context);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_GetPackageList value) getPackageList,
    required TResult Function(_RentPackage value) rentPackage,
    required TResult Function(_SendPackageOtp value) sendPackageOtp,
    required TResult Function(_VerifyOrder value) verifyOrder,
    required TResult Function(_VerifyPackageOtp value) verifyPackageOtp,
    required TResult Function(_CreatePackageOrder value) createPackageOrder,
    required TResult Function(_ReturnPackage value) returnPackage,
    required TResult Function(_RentFreePackage value) rentFreePackage,
    required TResult Function(_StartFreePackage value) startFreePackage,
    required TResult Function(_UpdateSelectedPackage value)
        updateSelectedPackage,
    required TResult Function(_ClearData value) clearData,
    required TResult Function(_HandlePaymentSuccess value) handlePaymentSuccess,
    required TResult Function(_HandlePaymentFailure value) handlePaymentFailure,
  }) {
    return handlePaymentSuccess(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_GetPackageList value)? getPackageList,
    TResult? Function(_RentPackage value)? rentPackage,
    TResult? Function(_SendPackageOtp value)? sendPackageOtp,
    TResult? Function(_VerifyOrder value)? verifyOrder,
    TResult? Function(_VerifyPackageOtp value)? verifyPackageOtp,
    TResult? Function(_CreatePackageOrder value)? createPackageOrder,
    TResult? Function(_ReturnPackage value)? returnPackage,
    TResult? Function(_RentFreePackage value)? rentFreePackage,
    TResult? Function(_StartFreePackage value)? startFreePackage,
    TResult? Function(_UpdateSelectedPackage value)? updateSelectedPackage,
    TResult? Function(_ClearData value)? clearData,
    TResult? Function(_HandlePaymentSuccess value)? handlePaymentSuccess,
    TResult? Function(_HandlePaymentFailure value)? handlePaymentFailure,
  }) {
    return handlePaymentSuccess?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_GetPackageList value)? getPackageList,
    TResult Function(_RentPackage value)? rentPackage,
    TResult Function(_SendPackageOtp value)? sendPackageOtp,
    TResult Function(_VerifyOrder value)? verifyOrder,
    TResult Function(_VerifyPackageOtp value)? verifyPackageOtp,
    TResult Function(_CreatePackageOrder value)? createPackageOrder,
    TResult Function(_ReturnPackage value)? returnPackage,
    TResult Function(_RentFreePackage value)? rentFreePackage,
    TResult Function(_StartFreePackage value)? startFreePackage,
    TResult Function(_UpdateSelectedPackage value)? updateSelectedPackage,
    TResult Function(_ClearData value)? clearData,
    TResult Function(_HandlePaymentSuccess value)? handlePaymentSuccess,
    TResult Function(_HandlePaymentFailure value)? handlePaymentFailure,
    required TResult orElse(),
  }) {
    if (handlePaymentSuccess != null) {
      return handlePaymentSuccess(this);
    }
    return orElse();
  }
}

abstract class _HandlePaymentSuccess implements PackageEvent {
  const factory _HandlePaymentSuccess(
      {required final PaymentSuccessResponse res,
      required final BuildContext context}) = _$HandlePaymentSuccessImpl;

  PaymentSuccessResponse get res;
  BuildContext get context;

  /// Create a copy of PackageEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$HandlePaymentSuccessImplCopyWith<_$HandlePaymentSuccessImpl>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$HandlePaymentFailureImplCopyWith<$Res> {
  factory _$$HandlePaymentFailureImplCopyWith(_$HandlePaymentFailureImpl value,
          $Res Function(_$HandlePaymentFailureImpl) then) =
      __$$HandlePaymentFailureImplCopyWithImpl<$Res>;
  @useResult
  $Res call({BuildContext context});
}

/// @nodoc
class __$$HandlePaymentFailureImplCopyWithImpl<$Res>
    extends _$PackageEventCopyWithImpl<$Res, _$HandlePaymentFailureImpl>
    implements _$$HandlePaymentFailureImplCopyWith<$Res> {
  __$$HandlePaymentFailureImplCopyWithImpl(_$HandlePaymentFailureImpl _value,
      $Res Function(_$HandlePaymentFailureImpl) _then)
      : super(_value, _then);

  /// Create a copy of PackageEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? context = null,
  }) {
    return _then(_$HandlePaymentFailureImpl(
      context: null == context
          ? _value.context
          : context // ignore: cast_nullable_to_non_nullable
              as BuildContext,
    ));
  }
}

/// @nodoc

class _$HandlePaymentFailureImpl implements _HandlePaymentFailure {
  const _$HandlePaymentFailureImpl({required this.context});

  @override
  final BuildContext context;

  @override
  String toString() {
    return 'PackageEvent.handlePaymentFailure(context: $context)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$HandlePaymentFailureImpl &&
            (identical(other.context, context) || other.context == context));
  }

  @override
  int get hashCode => Object.hash(runtimeType, context);

  /// Create a copy of PackageEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$HandlePaymentFailureImplCopyWith<_$HandlePaymentFailureImpl>
      get copyWith =>
          __$$HandlePaymentFailureImplCopyWithImpl<_$HandlePaymentFailureImpl>(
              this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() getPackageList,
    required TResult Function(BuildContext context) rentPackage,
    required TResult Function(String deviceId, String packageId, bool showError,
            OrderType orderType)
        sendPackageOtp,
    required TResult Function(PaymentSuccessResponse res) verifyOrder,
    required TResult Function(
            bool isPackageReturn,
            bool isPackageFree,
            String otp,
            String? deviceId,
            String? packageId,
            String? rentalId,
            BuildContext? context,
            String? usedHour,
            String? totalCharge,
            OrderType orderType)
        verifyPackageOtp,
    required TResult Function(BuildContext? context) createPackageOrder,
    required TResult Function(
            BuildContext? context, String rentalId, String deviceId)
        returnPackage,
    required TResult Function(String deviceId, String packageId,
            String duration, BuildContext context)
        rentFreePackage,
    required TResult Function(
            String deviceId, String packageId, String type, String userHour)
        startFreePackage,
    required TResult Function(
            String? packageId,
            String? amount,
            String? deviceId,
            String? deviceType,
            String? pendingAmount,
            bool? isPackageisFree,
            String? rentalId,
            String? code,
            int? selectedHours)
        updateSelectedPackage,
    required TResult Function(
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
            bool? shouldPreventBackNavigation)
        clearData,
    required TResult Function(PaymentSuccessResponse res, BuildContext context)
        handlePaymentSuccess,
    required TResult Function(BuildContext context) handlePaymentFailure,
  }) {
    return handlePaymentFailure(context);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? getPackageList,
    TResult? Function(BuildContext context)? rentPackage,
    TResult? Function(String deviceId, String packageId, bool showError,
            OrderType orderType)?
        sendPackageOtp,
    TResult? Function(PaymentSuccessResponse res)? verifyOrder,
    TResult? Function(
            bool isPackageReturn,
            bool isPackageFree,
            String otp,
            String? deviceId,
            String? packageId,
            String? rentalId,
            BuildContext? context,
            String? usedHour,
            String? totalCharge,
            OrderType orderType)?
        verifyPackageOtp,
    TResult? Function(BuildContext? context)? createPackageOrder,
    TResult? Function(BuildContext? context, String rentalId, String deviceId)?
        returnPackage,
    TResult? Function(String deviceId, String packageId, String duration,
            BuildContext context)?
        rentFreePackage,
    TResult? Function(
            String deviceId, String packageId, String type, String userHour)?
        startFreePackage,
    TResult? Function(
            String? packageId,
            String? amount,
            String? deviceId,
            String? deviceType,
            String? pendingAmount,
            bool? isPackageisFree,
            String? rentalId,
            String? code,
            int? selectedHours)?
        updateSelectedPackage,
    TResult? Function(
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
            bool? shouldPreventBackNavigation)?
        clearData,
    TResult? Function(PaymentSuccessResponse res, BuildContext context)?
        handlePaymentSuccess,
    TResult? Function(BuildContext context)? handlePaymentFailure,
  }) {
    return handlePaymentFailure?.call(context);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? getPackageList,
    TResult Function(BuildContext context)? rentPackage,
    TResult Function(String deviceId, String packageId, bool showError,
            OrderType orderType)?
        sendPackageOtp,
    TResult Function(PaymentSuccessResponse res)? verifyOrder,
    TResult Function(
            bool isPackageReturn,
            bool isPackageFree,
            String otp,
            String? deviceId,
            String? packageId,
            String? rentalId,
            BuildContext? context,
            String? usedHour,
            String? totalCharge,
            OrderType orderType)?
        verifyPackageOtp,
    TResult Function(BuildContext? context)? createPackageOrder,
    TResult Function(BuildContext? context, String rentalId, String deviceId)?
        returnPackage,
    TResult Function(String deviceId, String packageId, String duration,
            BuildContext context)?
        rentFreePackage,
    TResult Function(
            String deviceId, String packageId, String type, String userHour)?
        startFreePackage,
    TResult Function(
            String? packageId,
            String? amount,
            String? deviceId,
            String? deviceType,
            String? pendingAmount,
            bool? isPackageisFree,
            String? rentalId,
            String? code,
            int? selectedHours)?
        updateSelectedPackage,
    TResult Function(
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
            bool? shouldPreventBackNavigation)?
        clearData,
    TResult Function(PaymentSuccessResponse res, BuildContext context)?
        handlePaymentSuccess,
    TResult Function(BuildContext context)? handlePaymentFailure,
    required TResult orElse(),
  }) {
    if (handlePaymentFailure != null) {
      return handlePaymentFailure(context);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_GetPackageList value) getPackageList,
    required TResult Function(_RentPackage value) rentPackage,
    required TResult Function(_SendPackageOtp value) sendPackageOtp,
    required TResult Function(_VerifyOrder value) verifyOrder,
    required TResult Function(_VerifyPackageOtp value) verifyPackageOtp,
    required TResult Function(_CreatePackageOrder value) createPackageOrder,
    required TResult Function(_ReturnPackage value) returnPackage,
    required TResult Function(_RentFreePackage value) rentFreePackage,
    required TResult Function(_StartFreePackage value) startFreePackage,
    required TResult Function(_UpdateSelectedPackage value)
        updateSelectedPackage,
    required TResult Function(_ClearData value) clearData,
    required TResult Function(_HandlePaymentSuccess value) handlePaymentSuccess,
    required TResult Function(_HandlePaymentFailure value) handlePaymentFailure,
  }) {
    return handlePaymentFailure(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_GetPackageList value)? getPackageList,
    TResult? Function(_RentPackage value)? rentPackage,
    TResult? Function(_SendPackageOtp value)? sendPackageOtp,
    TResult? Function(_VerifyOrder value)? verifyOrder,
    TResult? Function(_VerifyPackageOtp value)? verifyPackageOtp,
    TResult? Function(_CreatePackageOrder value)? createPackageOrder,
    TResult? Function(_ReturnPackage value)? returnPackage,
    TResult? Function(_RentFreePackage value)? rentFreePackage,
    TResult? Function(_StartFreePackage value)? startFreePackage,
    TResult? Function(_UpdateSelectedPackage value)? updateSelectedPackage,
    TResult? Function(_ClearData value)? clearData,
    TResult? Function(_HandlePaymentSuccess value)? handlePaymentSuccess,
    TResult? Function(_HandlePaymentFailure value)? handlePaymentFailure,
  }) {
    return handlePaymentFailure?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_GetPackageList value)? getPackageList,
    TResult Function(_RentPackage value)? rentPackage,
    TResult Function(_SendPackageOtp value)? sendPackageOtp,
    TResult Function(_VerifyOrder value)? verifyOrder,
    TResult Function(_VerifyPackageOtp value)? verifyPackageOtp,
    TResult Function(_CreatePackageOrder value)? createPackageOrder,
    TResult Function(_ReturnPackage value)? returnPackage,
    TResult Function(_RentFreePackage value)? rentFreePackage,
    TResult Function(_StartFreePackage value)? startFreePackage,
    TResult Function(_UpdateSelectedPackage value)? updateSelectedPackage,
    TResult Function(_ClearData value)? clearData,
    TResult Function(_HandlePaymentSuccess value)? handlePaymentSuccess,
    TResult Function(_HandlePaymentFailure value)? handlePaymentFailure,
    required TResult orElse(),
  }) {
    if (handlePaymentFailure != null) {
      return handlePaymentFailure(this);
    }
    return orElse();
  }
}

abstract class _HandlePaymentFailure implements PackageEvent {
  const factory _HandlePaymentFailure({required final BuildContext context}) =
      _$HandlePaymentFailureImpl;

  BuildContext get context;

  /// Create a copy of PackageEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$HandlePaymentFailureImplCopyWith<_$HandlePaymentFailureImpl>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
mixin _$PackageState {
  bool get isLoading => throw _privateConstructorUsedError;
  bool get isReturn => throw _privateConstructorUsedError;
  String? get returnError => throw _privateConstructorUsedError;
  String? get error => throw _privateConstructorUsedError;
  String? get otpError => throw _privateConstructorUsedError;
  List<PackageModel> get packageList =>
      throw _privateConstructorUsedError; // String? deviceId,
// String? packageId,
  String? get rentalId => throw _privateConstructorUsedError;
  bool? get otpVerified => throw _privateConstructorUsedError;
  bool? get otpSent => throw _privateConstructorUsedError;
  bool? get packageReturnedStatus => throw _privateConstructorUsedError;
  String? get selectedPackageId => throw _privateConstructorUsedError;
  String? get selectedPackageAmount => throw _privateConstructorUsedError;
  String? get selectedDeviceId => throw _privateConstructorUsedError;
  String? get selectedDeviceType => throw _privateConstructorUsedError;
  bool get isSelectedPackageFree => throw _privateConstructorUsedError;
  String? get code => throw _privateConstructorUsedError;
  int? get selectedBatteryHour => throw _privateConstructorUsedError;
  String? get pendingAmount => throw _privateConstructorUsedError;
  bool? get isProcessingPayment => throw _privateConstructorUsedError;
  String? get orderId => throw _privateConstructorUsedError;
  bool get shouldPreventBackNavigation => throw _privateConstructorUsedError;

  /// Create a copy of PackageState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $PackageStateCopyWith<PackageState> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PackageStateCopyWith<$Res> {
  factory $PackageStateCopyWith(
          PackageState value, $Res Function(PackageState) then) =
      _$PackageStateCopyWithImpl<$Res, PackageState>;
  @useResult
  $Res call(
      {bool isLoading,
      bool isReturn,
      String? returnError,
      String? error,
      String? otpError,
      List<PackageModel> packageList,
      String? rentalId,
      bool? otpVerified,
      bool? otpSent,
      bool? packageReturnedStatus,
      String? selectedPackageId,
      String? selectedPackageAmount,
      String? selectedDeviceId,
      String? selectedDeviceType,
      bool isSelectedPackageFree,
      String? code,
      int? selectedBatteryHour,
      String? pendingAmount,
      bool? isProcessingPayment,
      String? orderId,
      bool shouldPreventBackNavigation});
}

/// @nodoc
class _$PackageStateCopyWithImpl<$Res, $Val extends PackageState>
    implements $PackageStateCopyWith<$Res> {
  _$PackageStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of PackageState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? isLoading = null,
    Object? isReturn = null,
    Object? returnError = freezed,
    Object? error = freezed,
    Object? otpError = freezed,
    Object? packageList = null,
    Object? rentalId = freezed,
    Object? otpVerified = freezed,
    Object? otpSent = freezed,
    Object? packageReturnedStatus = freezed,
    Object? selectedPackageId = freezed,
    Object? selectedPackageAmount = freezed,
    Object? selectedDeviceId = freezed,
    Object? selectedDeviceType = freezed,
    Object? isSelectedPackageFree = null,
    Object? code = freezed,
    Object? selectedBatteryHour = freezed,
    Object? pendingAmount = freezed,
    Object? isProcessingPayment = freezed,
    Object? orderId = freezed,
    Object? shouldPreventBackNavigation = null,
  }) {
    return _then(_value.copyWith(
      isLoading: null == isLoading
          ? _value.isLoading
          : isLoading // ignore: cast_nullable_to_non_nullable
              as bool,
      isReturn: null == isReturn
          ? _value.isReturn
          : isReturn // ignore: cast_nullable_to_non_nullable
              as bool,
      returnError: freezed == returnError
          ? _value.returnError
          : returnError // ignore: cast_nullable_to_non_nullable
              as String?,
      error: freezed == error
          ? _value.error
          : error // ignore: cast_nullable_to_non_nullable
              as String?,
      otpError: freezed == otpError
          ? _value.otpError
          : otpError // ignore: cast_nullable_to_non_nullable
              as String?,
      packageList: null == packageList
          ? _value.packageList
          : packageList // ignore: cast_nullable_to_non_nullable
              as List<PackageModel>,
      rentalId: freezed == rentalId
          ? _value.rentalId
          : rentalId // ignore: cast_nullable_to_non_nullable
              as String?,
      otpVerified: freezed == otpVerified
          ? _value.otpVerified
          : otpVerified // ignore: cast_nullable_to_non_nullable
              as bool?,
      otpSent: freezed == otpSent
          ? _value.otpSent
          : otpSent // ignore: cast_nullable_to_non_nullable
              as bool?,
      packageReturnedStatus: freezed == packageReturnedStatus
          ? _value.packageReturnedStatus
          : packageReturnedStatus // ignore: cast_nullable_to_non_nullable
              as bool?,
      selectedPackageId: freezed == selectedPackageId
          ? _value.selectedPackageId
          : selectedPackageId // ignore: cast_nullable_to_non_nullable
              as String?,
      selectedPackageAmount: freezed == selectedPackageAmount
          ? _value.selectedPackageAmount
          : selectedPackageAmount // ignore: cast_nullable_to_non_nullable
              as String?,
      selectedDeviceId: freezed == selectedDeviceId
          ? _value.selectedDeviceId
          : selectedDeviceId // ignore: cast_nullable_to_non_nullable
              as String?,
      selectedDeviceType: freezed == selectedDeviceType
          ? _value.selectedDeviceType
          : selectedDeviceType // ignore: cast_nullable_to_non_nullable
              as String?,
      isSelectedPackageFree: null == isSelectedPackageFree
          ? _value.isSelectedPackageFree
          : isSelectedPackageFree // ignore: cast_nullable_to_non_nullable
              as bool,
      code: freezed == code
          ? _value.code
          : code // ignore: cast_nullable_to_non_nullable
              as String?,
      selectedBatteryHour: freezed == selectedBatteryHour
          ? _value.selectedBatteryHour
          : selectedBatteryHour // ignore: cast_nullable_to_non_nullable
              as int?,
      pendingAmount: freezed == pendingAmount
          ? _value.pendingAmount
          : pendingAmount // ignore: cast_nullable_to_non_nullable
              as String?,
      isProcessingPayment: freezed == isProcessingPayment
          ? _value.isProcessingPayment
          : isProcessingPayment // ignore: cast_nullable_to_non_nullable
              as bool?,
      orderId: freezed == orderId
          ? _value.orderId
          : orderId // ignore: cast_nullable_to_non_nullable
              as String?,
      shouldPreventBackNavigation: null == shouldPreventBackNavigation
          ? _value.shouldPreventBackNavigation
          : shouldPreventBackNavigation // ignore: cast_nullable_to_non_nullable
              as bool,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$PackageStateImplCopyWith<$Res>
    implements $PackageStateCopyWith<$Res> {
  factory _$$PackageStateImplCopyWith(
          _$PackageStateImpl value, $Res Function(_$PackageStateImpl) then) =
      __$$PackageStateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {bool isLoading,
      bool isReturn,
      String? returnError,
      String? error,
      String? otpError,
      List<PackageModel> packageList,
      String? rentalId,
      bool? otpVerified,
      bool? otpSent,
      bool? packageReturnedStatus,
      String? selectedPackageId,
      String? selectedPackageAmount,
      String? selectedDeviceId,
      String? selectedDeviceType,
      bool isSelectedPackageFree,
      String? code,
      int? selectedBatteryHour,
      String? pendingAmount,
      bool? isProcessingPayment,
      String? orderId,
      bool shouldPreventBackNavigation});
}

/// @nodoc
class __$$PackageStateImplCopyWithImpl<$Res>
    extends _$PackageStateCopyWithImpl<$Res, _$PackageStateImpl>
    implements _$$PackageStateImplCopyWith<$Res> {
  __$$PackageStateImplCopyWithImpl(
      _$PackageStateImpl _value, $Res Function(_$PackageStateImpl) _then)
      : super(_value, _then);

  /// Create a copy of PackageState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? isLoading = null,
    Object? isReturn = null,
    Object? returnError = freezed,
    Object? error = freezed,
    Object? otpError = freezed,
    Object? packageList = null,
    Object? rentalId = freezed,
    Object? otpVerified = freezed,
    Object? otpSent = freezed,
    Object? packageReturnedStatus = freezed,
    Object? selectedPackageId = freezed,
    Object? selectedPackageAmount = freezed,
    Object? selectedDeviceId = freezed,
    Object? selectedDeviceType = freezed,
    Object? isSelectedPackageFree = null,
    Object? code = freezed,
    Object? selectedBatteryHour = freezed,
    Object? pendingAmount = freezed,
    Object? isProcessingPayment = freezed,
    Object? orderId = freezed,
    Object? shouldPreventBackNavigation = null,
  }) {
    return _then(_$PackageStateImpl(
      isLoading: null == isLoading
          ? _value.isLoading
          : isLoading // ignore: cast_nullable_to_non_nullable
              as bool,
      isReturn: null == isReturn
          ? _value.isReturn
          : isReturn // ignore: cast_nullable_to_non_nullable
              as bool,
      returnError: freezed == returnError
          ? _value.returnError
          : returnError // ignore: cast_nullable_to_non_nullable
              as String?,
      error: freezed == error
          ? _value.error
          : error // ignore: cast_nullable_to_non_nullable
              as String?,
      otpError: freezed == otpError
          ? _value.otpError
          : otpError // ignore: cast_nullable_to_non_nullable
              as String?,
      packageList: null == packageList
          ? _value._packageList
          : packageList // ignore: cast_nullable_to_non_nullable
              as List<PackageModel>,
      rentalId: freezed == rentalId
          ? _value.rentalId
          : rentalId // ignore: cast_nullable_to_non_nullable
              as String?,
      otpVerified: freezed == otpVerified
          ? _value.otpVerified
          : otpVerified // ignore: cast_nullable_to_non_nullable
              as bool?,
      otpSent: freezed == otpSent
          ? _value.otpSent
          : otpSent // ignore: cast_nullable_to_non_nullable
              as bool?,
      packageReturnedStatus: freezed == packageReturnedStatus
          ? _value.packageReturnedStatus
          : packageReturnedStatus // ignore: cast_nullable_to_non_nullable
              as bool?,
      selectedPackageId: freezed == selectedPackageId
          ? _value.selectedPackageId
          : selectedPackageId // ignore: cast_nullable_to_non_nullable
              as String?,
      selectedPackageAmount: freezed == selectedPackageAmount
          ? _value.selectedPackageAmount
          : selectedPackageAmount // ignore: cast_nullable_to_non_nullable
              as String?,
      selectedDeviceId: freezed == selectedDeviceId
          ? _value.selectedDeviceId
          : selectedDeviceId // ignore: cast_nullable_to_non_nullable
              as String?,
      selectedDeviceType: freezed == selectedDeviceType
          ? _value.selectedDeviceType
          : selectedDeviceType // ignore: cast_nullable_to_non_nullable
              as String?,
      isSelectedPackageFree: null == isSelectedPackageFree
          ? _value.isSelectedPackageFree
          : isSelectedPackageFree // ignore: cast_nullable_to_non_nullable
              as bool,
      code: freezed == code
          ? _value.code
          : code // ignore: cast_nullable_to_non_nullable
              as String?,
      selectedBatteryHour: freezed == selectedBatteryHour
          ? _value.selectedBatteryHour
          : selectedBatteryHour // ignore: cast_nullable_to_non_nullable
              as int?,
      pendingAmount: freezed == pendingAmount
          ? _value.pendingAmount
          : pendingAmount // ignore: cast_nullable_to_non_nullable
              as String?,
      isProcessingPayment: freezed == isProcessingPayment
          ? _value.isProcessingPayment
          : isProcessingPayment // ignore: cast_nullable_to_non_nullable
              as bool?,
      orderId: freezed == orderId
          ? _value.orderId
          : orderId // ignore: cast_nullable_to_non_nullable
              as String?,
      shouldPreventBackNavigation: null == shouldPreventBackNavigation
          ? _value.shouldPreventBackNavigation
          : shouldPreventBackNavigation // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

/// @nodoc

class _$PackageStateImpl implements _PackageState {
  const _$PackageStateImpl(
      {this.isLoading = false,
      this.isReturn = false,
      this.returnError,
      this.error,
      this.otpError,
      final List<PackageModel> packageList = const [],
      this.rentalId,
      this.otpVerified,
      this.otpSent,
      this.packageReturnedStatus,
      this.selectedPackageId,
      this.selectedPackageAmount,
      this.selectedDeviceId,
      this.selectedDeviceType,
      this.isSelectedPackageFree = false,
      this.code,
      this.selectedBatteryHour,
      this.pendingAmount,
      this.isProcessingPayment,
      this.orderId,
      this.shouldPreventBackNavigation = false})
      : _packageList = packageList;

  @override
  @JsonKey()
  final bool isLoading;
  @override
  @JsonKey()
  final bool isReturn;
  @override
  final String? returnError;
  @override
  final String? error;
  @override
  final String? otpError;
  final List<PackageModel> _packageList;
  @override
  @JsonKey()
  List<PackageModel> get packageList {
    if (_packageList is EqualUnmodifiableListView) return _packageList;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_packageList);
  }

// String? deviceId,
// String? packageId,
  @override
  final String? rentalId;
  @override
  final bool? otpVerified;
  @override
  final bool? otpSent;
  @override
  final bool? packageReturnedStatus;
  @override
  final String? selectedPackageId;
  @override
  final String? selectedPackageAmount;
  @override
  final String? selectedDeviceId;
  @override
  final String? selectedDeviceType;
  @override
  @JsonKey()
  final bool isSelectedPackageFree;
  @override
  final String? code;
  @override
  final int? selectedBatteryHour;
  @override
  final String? pendingAmount;
  @override
  final bool? isProcessingPayment;
  @override
  final String? orderId;
  @override
  @JsonKey()
  final bool shouldPreventBackNavigation;

  @override
  String toString() {
    return 'PackageState(isLoading: $isLoading, isReturn: $isReturn, returnError: $returnError, error: $error, otpError: $otpError, packageList: $packageList, rentalId: $rentalId, otpVerified: $otpVerified, otpSent: $otpSent, packageReturnedStatus: $packageReturnedStatus, selectedPackageId: $selectedPackageId, selectedPackageAmount: $selectedPackageAmount, selectedDeviceId: $selectedDeviceId, selectedDeviceType: $selectedDeviceType, isSelectedPackageFree: $isSelectedPackageFree, code: $code, selectedBatteryHour: $selectedBatteryHour, pendingAmount: $pendingAmount, isProcessingPayment: $isProcessingPayment, orderId: $orderId, shouldPreventBackNavigation: $shouldPreventBackNavigation)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PackageStateImpl &&
            (identical(other.isLoading, isLoading) ||
                other.isLoading == isLoading) &&
            (identical(other.isReturn, isReturn) ||
                other.isReturn == isReturn) &&
            (identical(other.returnError, returnError) ||
                other.returnError == returnError) &&
            (identical(other.error, error) || other.error == error) &&
            (identical(other.otpError, otpError) ||
                other.otpError == otpError) &&
            const DeepCollectionEquality()
                .equals(other._packageList, _packageList) &&
            (identical(other.rentalId, rentalId) ||
                other.rentalId == rentalId) &&
            (identical(other.otpVerified, otpVerified) ||
                other.otpVerified == otpVerified) &&
            (identical(other.otpSent, otpSent) || other.otpSent == otpSent) &&
            (identical(other.packageReturnedStatus, packageReturnedStatus) ||
                other.packageReturnedStatus == packageReturnedStatus) &&
            (identical(other.selectedPackageId, selectedPackageId) ||
                other.selectedPackageId == selectedPackageId) &&
            (identical(other.selectedPackageAmount, selectedPackageAmount) ||
                other.selectedPackageAmount == selectedPackageAmount) &&
            (identical(other.selectedDeviceId, selectedDeviceId) ||
                other.selectedDeviceId == selectedDeviceId) &&
            (identical(other.selectedDeviceType, selectedDeviceType) ||
                other.selectedDeviceType == selectedDeviceType) &&
            (identical(other.isSelectedPackageFree, isSelectedPackageFree) ||
                other.isSelectedPackageFree == isSelectedPackageFree) &&
            (identical(other.code, code) || other.code == code) &&
            (identical(other.selectedBatteryHour, selectedBatteryHour) ||
                other.selectedBatteryHour == selectedBatteryHour) &&
            (identical(other.pendingAmount, pendingAmount) ||
                other.pendingAmount == pendingAmount) &&
            (identical(other.isProcessingPayment, isProcessingPayment) ||
                other.isProcessingPayment == isProcessingPayment) &&
            (identical(other.orderId, orderId) || other.orderId == orderId) &&
            (identical(other.shouldPreventBackNavigation,
                    shouldPreventBackNavigation) ||
                other.shouldPreventBackNavigation ==
                    shouldPreventBackNavigation));
  }

  @override
  int get hashCode => Object.hashAll([
        runtimeType,
        isLoading,
        isReturn,
        returnError,
        error,
        otpError,
        const DeepCollectionEquality().hash(_packageList),
        rentalId,
        otpVerified,
        otpSent,
        packageReturnedStatus,
        selectedPackageId,
        selectedPackageAmount,
        selectedDeviceId,
        selectedDeviceType,
        isSelectedPackageFree,
        code,
        selectedBatteryHour,
        pendingAmount,
        isProcessingPayment,
        orderId,
        shouldPreventBackNavigation
      ]);

  /// Create a copy of PackageState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$PackageStateImplCopyWith<_$PackageStateImpl> get copyWith =>
      __$$PackageStateImplCopyWithImpl<_$PackageStateImpl>(this, _$identity);
}

abstract class _PackageState implements PackageState {
  const factory _PackageState(
      {final bool isLoading,
      final bool isReturn,
      final String? returnError,
      final String? error,
      final String? otpError,
      final List<PackageModel> packageList,
      final String? rentalId,
      final bool? otpVerified,
      final bool? otpSent,
      final bool? packageReturnedStatus,
      final String? selectedPackageId,
      final String? selectedPackageAmount,
      final String? selectedDeviceId,
      final String? selectedDeviceType,
      final bool isSelectedPackageFree,
      final String? code,
      final int? selectedBatteryHour,
      final String? pendingAmount,
      final bool? isProcessingPayment,
      final String? orderId,
      final bool shouldPreventBackNavigation}) = _$PackageStateImpl;

  @override
  bool get isLoading;
  @override
  bool get isReturn;
  @override
  String? get returnError;
  @override
  String? get error;
  @override
  String? get otpError;
  @override
  List<PackageModel> get packageList; // String? deviceId,
// String? packageId,
  @override
  String? get rentalId;
  @override
  bool? get otpVerified;
  @override
  bool? get otpSent;
  @override
  bool? get packageReturnedStatus;
  @override
  String? get selectedPackageId;
  @override
  String? get selectedPackageAmount;
  @override
  String? get selectedDeviceId;
  @override
  String? get selectedDeviceType;
  @override
  bool get isSelectedPackageFree;
  @override
  String? get code;
  @override
  int? get selectedBatteryHour;
  @override
  String? get pendingAmount;
  @override
  bool? get isProcessingPayment;
  @override
  String? get orderId;
  @override
  bool get shouldPreventBackNavigation;

  /// Create a copy of PackageState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$PackageStateImplCopyWith<_$PackageStateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
