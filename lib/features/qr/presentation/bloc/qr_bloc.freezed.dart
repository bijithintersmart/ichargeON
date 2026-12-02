// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'qr_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$QrEvent {
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String data, bool isReturn) validateQRCode,
    required TResult Function() reset,
    required TResult Function() clearReferralError,
    required TResult Function(QrValidateResponse data) applyRefferal,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String data, bool isReturn)? validateQRCode,
    TResult? Function()? reset,
    TResult? Function()? clearReferralError,
    TResult? Function(QrValidateResponse data)? applyRefferal,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String data, bool isReturn)? validateQRCode,
    TResult Function()? reset,
    TResult Function()? clearReferralError,
    TResult Function(QrValidateResponse data)? applyRefferal,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_ValidateQRCode value) validateQRCode,
    required TResult Function(_Reset value) reset,
    required TResult Function(_ClearReferralError value) clearReferralError,
    required TResult Function(_ApplyRefferal value) applyRefferal,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_ValidateQRCode value)? validateQRCode,
    TResult? Function(_Reset value)? reset,
    TResult? Function(_ClearReferralError value)? clearReferralError,
    TResult? Function(_ApplyRefferal value)? applyRefferal,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_ValidateQRCode value)? validateQRCode,
    TResult Function(_Reset value)? reset,
    TResult Function(_ClearReferralError value)? clearReferralError,
    TResult Function(_ApplyRefferal value)? applyRefferal,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $QrEventCopyWith<$Res> {
  factory $QrEventCopyWith(QrEvent value, $Res Function(QrEvent) then) =
      _$QrEventCopyWithImpl<$Res, QrEvent>;
}

/// @nodoc
class _$QrEventCopyWithImpl<$Res, $Val extends QrEvent>
    implements $QrEventCopyWith<$Res> {
  _$QrEventCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of QrEvent
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc
abstract class _$$ValidateQRCodeImplCopyWith<$Res> {
  factory _$$ValidateQRCodeImplCopyWith(_$ValidateQRCodeImpl value,
          $Res Function(_$ValidateQRCodeImpl) then) =
      __$$ValidateQRCodeImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String data, bool isReturn});
}

/// @nodoc
class __$$ValidateQRCodeImplCopyWithImpl<$Res>
    extends _$QrEventCopyWithImpl<$Res, _$ValidateQRCodeImpl>
    implements _$$ValidateQRCodeImplCopyWith<$Res> {
  __$$ValidateQRCodeImplCopyWithImpl(
      _$ValidateQRCodeImpl _value, $Res Function(_$ValidateQRCodeImpl) _then)
      : super(_value, _then);

  /// Create a copy of QrEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? data = null,
    Object? isReturn = null,
  }) {
    return _then(_$ValidateQRCodeImpl(
      data: null == data
          ? _value.data
          : data // ignore: cast_nullable_to_non_nullable
              as String,
      isReturn: null == isReturn
          ? _value.isReturn
          : isReturn // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

/// @nodoc

class _$ValidateQRCodeImpl implements _ValidateQRCode {
  const _$ValidateQRCodeImpl({required this.data, this.isReturn = false});

  @override
  final String data;
  @override
  @JsonKey()
  final bool isReturn;

  @override
  String toString() {
    return 'QrEvent.validateQRCode(data: $data, isReturn: $isReturn)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ValidateQRCodeImpl &&
            (identical(other.data, data) || other.data == data) &&
            (identical(other.isReturn, isReturn) ||
                other.isReturn == isReturn));
  }

  @override
  int get hashCode => Object.hash(runtimeType, data, isReturn);

  /// Create a copy of QrEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ValidateQRCodeImplCopyWith<_$ValidateQRCodeImpl> get copyWith =>
      __$$ValidateQRCodeImplCopyWithImpl<_$ValidateQRCodeImpl>(
          this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String data, bool isReturn) validateQRCode,
    required TResult Function() reset,
    required TResult Function() clearReferralError,
    required TResult Function(QrValidateResponse data) applyRefferal,
  }) {
    return validateQRCode(data, isReturn);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String data, bool isReturn)? validateQRCode,
    TResult? Function()? reset,
    TResult? Function()? clearReferralError,
    TResult? Function(QrValidateResponse data)? applyRefferal,
  }) {
    return validateQRCode?.call(data, isReturn);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String data, bool isReturn)? validateQRCode,
    TResult Function()? reset,
    TResult Function()? clearReferralError,
    TResult Function(QrValidateResponse data)? applyRefferal,
    required TResult orElse(),
  }) {
    if (validateQRCode != null) {
      return validateQRCode(data, isReturn);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_ValidateQRCode value) validateQRCode,
    required TResult Function(_Reset value) reset,
    required TResult Function(_ClearReferralError value) clearReferralError,
    required TResult Function(_ApplyRefferal value) applyRefferal,
  }) {
    return validateQRCode(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_ValidateQRCode value)? validateQRCode,
    TResult? Function(_Reset value)? reset,
    TResult? Function(_ClearReferralError value)? clearReferralError,
    TResult? Function(_ApplyRefferal value)? applyRefferal,
  }) {
    return validateQRCode?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_ValidateQRCode value)? validateQRCode,
    TResult Function(_Reset value)? reset,
    TResult Function(_ClearReferralError value)? clearReferralError,
    TResult Function(_ApplyRefferal value)? applyRefferal,
    required TResult orElse(),
  }) {
    if (validateQRCode != null) {
      return validateQRCode(this);
    }
    return orElse();
  }
}

abstract class _ValidateQRCode implements QrEvent {
  const factory _ValidateQRCode(
      {required final String data, final bool isReturn}) = _$ValidateQRCodeImpl;

  String get data;
  bool get isReturn;

  /// Create a copy of QrEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ValidateQRCodeImplCopyWith<_$ValidateQRCodeImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$ResetImplCopyWith<$Res> {
  factory _$$ResetImplCopyWith(
          _$ResetImpl value, $Res Function(_$ResetImpl) then) =
      __$$ResetImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$ResetImplCopyWithImpl<$Res>
    extends _$QrEventCopyWithImpl<$Res, _$ResetImpl>
    implements _$$ResetImplCopyWith<$Res> {
  __$$ResetImplCopyWithImpl(
      _$ResetImpl _value, $Res Function(_$ResetImpl) _then)
      : super(_value, _then);

  /// Create a copy of QrEvent
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$ResetImpl implements _Reset {
  const _$ResetImpl();

  @override
  String toString() {
    return 'QrEvent.reset()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$ResetImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String data, bool isReturn) validateQRCode,
    required TResult Function() reset,
    required TResult Function() clearReferralError,
    required TResult Function(QrValidateResponse data) applyRefferal,
  }) {
    return reset();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String data, bool isReturn)? validateQRCode,
    TResult? Function()? reset,
    TResult? Function()? clearReferralError,
    TResult? Function(QrValidateResponse data)? applyRefferal,
  }) {
    return reset?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String data, bool isReturn)? validateQRCode,
    TResult Function()? reset,
    TResult Function()? clearReferralError,
    TResult Function(QrValidateResponse data)? applyRefferal,
    required TResult orElse(),
  }) {
    if (reset != null) {
      return reset();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_ValidateQRCode value) validateQRCode,
    required TResult Function(_Reset value) reset,
    required TResult Function(_ClearReferralError value) clearReferralError,
    required TResult Function(_ApplyRefferal value) applyRefferal,
  }) {
    return reset(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_ValidateQRCode value)? validateQRCode,
    TResult? Function(_Reset value)? reset,
    TResult? Function(_ClearReferralError value)? clearReferralError,
    TResult? Function(_ApplyRefferal value)? applyRefferal,
  }) {
    return reset?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_ValidateQRCode value)? validateQRCode,
    TResult Function(_Reset value)? reset,
    TResult Function(_ClearReferralError value)? clearReferralError,
    TResult Function(_ApplyRefferal value)? applyRefferal,
    required TResult orElse(),
  }) {
    if (reset != null) {
      return reset(this);
    }
    return orElse();
  }
}

abstract class _Reset implements QrEvent {
  const factory _Reset() = _$ResetImpl;
}

/// @nodoc
abstract class _$$ClearReferralErrorImplCopyWith<$Res> {
  factory _$$ClearReferralErrorImplCopyWith(_$ClearReferralErrorImpl value,
          $Res Function(_$ClearReferralErrorImpl) then) =
      __$$ClearReferralErrorImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$ClearReferralErrorImplCopyWithImpl<$Res>
    extends _$QrEventCopyWithImpl<$Res, _$ClearReferralErrorImpl>
    implements _$$ClearReferralErrorImplCopyWith<$Res> {
  __$$ClearReferralErrorImplCopyWithImpl(_$ClearReferralErrorImpl _value,
      $Res Function(_$ClearReferralErrorImpl) _then)
      : super(_value, _then);

  /// Create a copy of QrEvent
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$ClearReferralErrorImpl implements _ClearReferralError {
  const _$ClearReferralErrorImpl();

  @override
  String toString() {
    return 'QrEvent.clearReferralError()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$ClearReferralErrorImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String data, bool isReturn) validateQRCode,
    required TResult Function() reset,
    required TResult Function() clearReferralError,
    required TResult Function(QrValidateResponse data) applyRefferal,
  }) {
    return clearReferralError();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String data, bool isReturn)? validateQRCode,
    TResult? Function()? reset,
    TResult? Function()? clearReferralError,
    TResult? Function(QrValidateResponse data)? applyRefferal,
  }) {
    return clearReferralError?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String data, bool isReturn)? validateQRCode,
    TResult Function()? reset,
    TResult Function()? clearReferralError,
    TResult Function(QrValidateResponse data)? applyRefferal,
    required TResult orElse(),
  }) {
    if (clearReferralError != null) {
      return clearReferralError();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_ValidateQRCode value) validateQRCode,
    required TResult Function(_Reset value) reset,
    required TResult Function(_ClearReferralError value) clearReferralError,
    required TResult Function(_ApplyRefferal value) applyRefferal,
  }) {
    return clearReferralError(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_ValidateQRCode value)? validateQRCode,
    TResult? Function(_Reset value)? reset,
    TResult? Function(_ClearReferralError value)? clearReferralError,
    TResult? Function(_ApplyRefferal value)? applyRefferal,
  }) {
    return clearReferralError?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_ValidateQRCode value)? validateQRCode,
    TResult Function(_Reset value)? reset,
    TResult Function(_ClearReferralError value)? clearReferralError,
    TResult Function(_ApplyRefferal value)? applyRefferal,
    required TResult orElse(),
  }) {
    if (clearReferralError != null) {
      return clearReferralError(this);
    }
    return orElse();
  }
}

abstract class _ClearReferralError implements QrEvent {
  const factory _ClearReferralError() = _$ClearReferralErrorImpl;
}

/// @nodoc
abstract class _$$ApplyRefferalImplCopyWith<$Res> {
  factory _$$ApplyRefferalImplCopyWith(
          _$ApplyRefferalImpl value, $Res Function(_$ApplyRefferalImpl) then) =
      __$$ApplyRefferalImplCopyWithImpl<$Res>;
  @useResult
  $Res call({QrValidateResponse data});
}

/// @nodoc
class __$$ApplyRefferalImplCopyWithImpl<$Res>
    extends _$QrEventCopyWithImpl<$Res, _$ApplyRefferalImpl>
    implements _$$ApplyRefferalImplCopyWith<$Res> {
  __$$ApplyRefferalImplCopyWithImpl(
      _$ApplyRefferalImpl _value, $Res Function(_$ApplyRefferalImpl) _then)
      : super(_value, _then);

  /// Create a copy of QrEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? data = null,
  }) {
    return _then(_$ApplyRefferalImpl(
      data: null == data
          ? _value.data
          : data // ignore: cast_nullable_to_non_nullable
              as QrValidateResponse,
    ));
  }
}

/// @nodoc

class _$ApplyRefferalImpl implements _ApplyRefferal {
  const _$ApplyRefferalImpl({required this.data});

  @override
  final QrValidateResponse data;

  @override
  String toString() {
    return 'QrEvent.applyRefferal(data: $data)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ApplyRefferalImpl &&
            (identical(other.data, data) || other.data == data));
  }

  @override
  int get hashCode => Object.hash(runtimeType, data);

  /// Create a copy of QrEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ApplyRefferalImplCopyWith<_$ApplyRefferalImpl> get copyWith =>
      __$$ApplyRefferalImplCopyWithImpl<_$ApplyRefferalImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String data, bool isReturn) validateQRCode,
    required TResult Function() reset,
    required TResult Function() clearReferralError,
    required TResult Function(QrValidateResponse data) applyRefferal,
  }) {
    return applyRefferal(data);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String data, bool isReturn)? validateQRCode,
    TResult? Function()? reset,
    TResult? Function()? clearReferralError,
    TResult? Function(QrValidateResponse data)? applyRefferal,
  }) {
    return applyRefferal?.call(data);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String data, bool isReturn)? validateQRCode,
    TResult Function()? reset,
    TResult Function()? clearReferralError,
    TResult Function(QrValidateResponse data)? applyRefferal,
    required TResult orElse(),
  }) {
    if (applyRefferal != null) {
      return applyRefferal(data);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_ValidateQRCode value) validateQRCode,
    required TResult Function(_Reset value) reset,
    required TResult Function(_ClearReferralError value) clearReferralError,
    required TResult Function(_ApplyRefferal value) applyRefferal,
  }) {
    return applyRefferal(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_ValidateQRCode value)? validateQRCode,
    TResult? Function(_Reset value)? reset,
    TResult? Function(_ClearReferralError value)? clearReferralError,
    TResult? Function(_ApplyRefferal value)? applyRefferal,
  }) {
    return applyRefferal?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_ValidateQRCode value)? validateQRCode,
    TResult Function(_Reset value)? reset,
    TResult Function(_ClearReferralError value)? clearReferralError,
    TResult Function(_ApplyRefferal value)? applyRefferal,
    required TResult orElse(),
  }) {
    if (applyRefferal != null) {
      return applyRefferal(this);
    }
    return orElse();
  }
}

abstract class _ApplyRefferal implements QrEvent {
  const factory _ApplyRefferal({required final QrValidateResponse data}) =
      _$ApplyRefferalImpl;

  QrValidateResponse get data;

  /// Create a copy of QrEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ApplyRefferalImplCopyWith<_$ApplyRefferalImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
mixin _$QrState {
  bool? get isValid => throw _privateConstructorUsedError;
  QrValidateResponse? get qrValidateResponse =>
      throw _privateConstructorUsedError;
  bool get refferalAppliedSuccess => throw _privateConstructorUsedError;
  bool get refferalAlreadyApplied => throw _privateConstructorUsedError;
  String? get refferalErrorCode => throw _privateConstructorUsedError;
  bool get isLoading => throw _privateConstructorUsedError;
  bool get isRefferalChecking => throw _privateConstructorUsedError;
  int? get timestamp => throw _privateConstructorUsedError;
  String? get errorCode => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(
            bool? isValid,
            QrValidateResponse? qrValidateResponse,
            bool refferalAppliedSuccess,
            bool refferalAlreadyApplied,
            String? refferalErrorCode,
            bool isLoading,
            bool isRefferalChecking,
            int? timestamp,
            String? errorCode)
        validateStatus,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(
            bool? isValid,
            QrValidateResponse? qrValidateResponse,
            bool refferalAppliedSuccess,
            bool refferalAlreadyApplied,
            String? refferalErrorCode,
            bool isLoading,
            bool isRefferalChecking,
            int? timestamp,
            String? errorCode)?
        validateStatus,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(
            bool? isValid,
            QrValidateResponse? qrValidateResponse,
            bool refferalAppliedSuccess,
            bool refferalAlreadyApplied,
            String? refferalErrorCode,
            bool isLoading,
            bool isRefferalChecking,
            int? timestamp,
            String? errorCode)?
        validateStatus,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_ValidateStatus value) validateStatus,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_ValidateStatus value)? validateStatus,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_ValidateStatus value)? validateStatus,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;

  /// Create a copy of QrState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $QrStateCopyWith<QrState> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $QrStateCopyWith<$Res> {
  factory $QrStateCopyWith(QrState value, $Res Function(QrState) then) =
      _$QrStateCopyWithImpl<$Res, QrState>;
  @useResult
  $Res call(
      {bool? isValid,
      QrValidateResponse? qrValidateResponse,
      bool refferalAppliedSuccess,
      bool refferalAlreadyApplied,
      String? refferalErrorCode,
      bool isLoading,
      bool isRefferalChecking,
      int? timestamp,
      String? errorCode});
}

/// @nodoc
class _$QrStateCopyWithImpl<$Res, $Val extends QrState>
    implements $QrStateCopyWith<$Res> {
  _$QrStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of QrState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? isValid = freezed,
    Object? qrValidateResponse = freezed,
    Object? refferalAppliedSuccess = null,
    Object? refferalAlreadyApplied = null,
    Object? refferalErrorCode = freezed,
    Object? isLoading = null,
    Object? isRefferalChecking = null,
    Object? timestamp = freezed,
    Object? errorCode = freezed,
  }) {
    return _then(_value.copyWith(
      isValid: freezed == isValid
          ? _value.isValid
          : isValid // ignore: cast_nullable_to_non_nullable
              as bool?,
      qrValidateResponse: freezed == qrValidateResponse
          ? _value.qrValidateResponse
          : qrValidateResponse // ignore: cast_nullable_to_non_nullable
              as QrValidateResponse?,
      refferalAppliedSuccess: null == refferalAppliedSuccess
          ? _value.refferalAppliedSuccess
          : refferalAppliedSuccess // ignore: cast_nullable_to_non_nullable
              as bool,
      refferalAlreadyApplied: null == refferalAlreadyApplied
          ? _value.refferalAlreadyApplied
          : refferalAlreadyApplied // ignore: cast_nullable_to_non_nullable
              as bool,
      refferalErrorCode: freezed == refferalErrorCode
          ? _value.refferalErrorCode
          : refferalErrorCode // ignore: cast_nullable_to_non_nullable
              as String?,
      isLoading: null == isLoading
          ? _value.isLoading
          : isLoading // ignore: cast_nullable_to_non_nullable
              as bool,
      isRefferalChecking: null == isRefferalChecking
          ? _value.isRefferalChecking
          : isRefferalChecking // ignore: cast_nullable_to_non_nullable
              as bool,
      timestamp: freezed == timestamp
          ? _value.timestamp
          : timestamp // ignore: cast_nullable_to_non_nullable
              as int?,
      errorCode: freezed == errorCode
          ? _value.errorCode
          : errorCode // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$ValidateStatusImplCopyWith<$Res>
    implements $QrStateCopyWith<$Res> {
  factory _$$ValidateStatusImplCopyWith(_$ValidateStatusImpl value,
          $Res Function(_$ValidateStatusImpl) then) =
      __$$ValidateStatusImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {bool? isValid,
      QrValidateResponse? qrValidateResponse,
      bool refferalAppliedSuccess,
      bool refferalAlreadyApplied,
      String? refferalErrorCode,
      bool isLoading,
      bool isRefferalChecking,
      int? timestamp,
      String? errorCode});
}

/// @nodoc
class __$$ValidateStatusImplCopyWithImpl<$Res>
    extends _$QrStateCopyWithImpl<$Res, _$ValidateStatusImpl>
    implements _$$ValidateStatusImplCopyWith<$Res> {
  __$$ValidateStatusImplCopyWithImpl(
      _$ValidateStatusImpl _value, $Res Function(_$ValidateStatusImpl) _then)
      : super(_value, _then);

  /// Create a copy of QrState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? isValid = freezed,
    Object? qrValidateResponse = freezed,
    Object? refferalAppliedSuccess = null,
    Object? refferalAlreadyApplied = null,
    Object? refferalErrorCode = freezed,
    Object? isLoading = null,
    Object? isRefferalChecking = null,
    Object? timestamp = freezed,
    Object? errorCode = freezed,
  }) {
    return _then(_$ValidateStatusImpl(
      isValid: freezed == isValid
          ? _value.isValid
          : isValid // ignore: cast_nullable_to_non_nullable
              as bool?,
      qrValidateResponse: freezed == qrValidateResponse
          ? _value.qrValidateResponse
          : qrValidateResponse // ignore: cast_nullable_to_non_nullable
              as QrValidateResponse?,
      refferalAppliedSuccess: null == refferalAppliedSuccess
          ? _value.refferalAppliedSuccess
          : refferalAppliedSuccess // ignore: cast_nullable_to_non_nullable
              as bool,
      refferalAlreadyApplied: null == refferalAlreadyApplied
          ? _value.refferalAlreadyApplied
          : refferalAlreadyApplied // ignore: cast_nullable_to_non_nullable
              as bool,
      refferalErrorCode: freezed == refferalErrorCode
          ? _value.refferalErrorCode
          : refferalErrorCode // ignore: cast_nullable_to_non_nullable
              as String?,
      isLoading: null == isLoading
          ? _value.isLoading
          : isLoading // ignore: cast_nullable_to_non_nullable
              as bool,
      isRefferalChecking: null == isRefferalChecking
          ? _value.isRefferalChecking
          : isRefferalChecking // ignore: cast_nullable_to_non_nullable
              as bool,
      timestamp: freezed == timestamp
          ? _value.timestamp
          : timestamp // ignore: cast_nullable_to_non_nullable
              as int?,
      errorCode: freezed == errorCode
          ? _value.errorCode
          : errorCode // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc

class _$ValidateStatusImpl implements _ValidateStatus {
  const _$ValidateStatusImpl(
      {this.isValid,
      this.qrValidateResponse,
      this.refferalAppliedSuccess = false,
      this.refferalAlreadyApplied = false,
      this.refferalErrorCode,
      this.isLoading = false,
      this.isRefferalChecking = false,
      this.timestamp,
      this.errorCode});

  @override
  final bool? isValid;
  @override
  final QrValidateResponse? qrValidateResponse;
  @override
  @JsonKey()
  final bool refferalAppliedSuccess;
  @override
  @JsonKey()
  final bool refferalAlreadyApplied;
  @override
  final String? refferalErrorCode;
  @override
  @JsonKey()
  final bool isLoading;
  @override
  @JsonKey()
  final bool isRefferalChecking;
  @override
  final int? timestamp;
  @override
  final String? errorCode;

  @override
  String toString() {
    return 'QrState.validateStatus(isValid: $isValid, qrValidateResponse: $qrValidateResponse, refferalAppliedSuccess: $refferalAppliedSuccess, refferalAlreadyApplied: $refferalAlreadyApplied, refferalErrorCode: $refferalErrorCode, isLoading: $isLoading, isRefferalChecking: $isRefferalChecking, timestamp: $timestamp, errorCode: $errorCode)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ValidateStatusImpl &&
            (identical(other.isValid, isValid) || other.isValid == isValid) &&
            (identical(other.qrValidateResponse, qrValidateResponse) ||
                other.qrValidateResponse == qrValidateResponse) &&
            (identical(other.refferalAppliedSuccess, refferalAppliedSuccess) ||
                other.refferalAppliedSuccess == refferalAppliedSuccess) &&
            (identical(other.refferalAlreadyApplied, refferalAlreadyApplied) ||
                other.refferalAlreadyApplied == refferalAlreadyApplied) &&
            (identical(other.refferalErrorCode, refferalErrorCode) ||
                other.refferalErrorCode == refferalErrorCode) &&
            (identical(other.isLoading, isLoading) ||
                other.isLoading == isLoading) &&
            (identical(other.isRefferalChecking, isRefferalChecking) ||
                other.isRefferalChecking == isRefferalChecking) &&
            (identical(other.timestamp, timestamp) ||
                other.timestamp == timestamp) &&
            (identical(other.errorCode, errorCode) ||
                other.errorCode == errorCode));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      isValid,
      qrValidateResponse,
      refferalAppliedSuccess,
      refferalAlreadyApplied,
      refferalErrorCode,
      isLoading,
      isRefferalChecking,
      timestamp,
      errorCode);

  /// Create a copy of QrState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ValidateStatusImplCopyWith<_$ValidateStatusImpl> get copyWith =>
      __$$ValidateStatusImplCopyWithImpl<_$ValidateStatusImpl>(
          this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(
            bool? isValid,
            QrValidateResponse? qrValidateResponse,
            bool refferalAppliedSuccess,
            bool refferalAlreadyApplied,
            String? refferalErrorCode,
            bool isLoading,
            bool isRefferalChecking,
            int? timestamp,
            String? errorCode)
        validateStatus,
  }) {
    return validateStatus(
        isValid,
        qrValidateResponse,
        refferalAppliedSuccess,
        refferalAlreadyApplied,
        refferalErrorCode,
        isLoading,
        isRefferalChecking,
        timestamp,
        errorCode);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(
            bool? isValid,
            QrValidateResponse? qrValidateResponse,
            bool refferalAppliedSuccess,
            bool refferalAlreadyApplied,
            String? refferalErrorCode,
            bool isLoading,
            bool isRefferalChecking,
            int? timestamp,
            String? errorCode)?
        validateStatus,
  }) {
    return validateStatus?.call(
        isValid,
        qrValidateResponse,
        refferalAppliedSuccess,
        refferalAlreadyApplied,
        refferalErrorCode,
        isLoading,
        isRefferalChecking,
        timestamp,
        errorCode);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(
            bool? isValid,
            QrValidateResponse? qrValidateResponse,
            bool refferalAppliedSuccess,
            bool refferalAlreadyApplied,
            String? refferalErrorCode,
            bool isLoading,
            bool isRefferalChecking,
            int? timestamp,
            String? errorCode)?
        validateStatus,
    required TResult orElse(),
  }) {
    if (validateStatus != null) {
      return validateStatus(
          isValid,
          qrValidateResponse,
          refferalAppliedSuccess,
          refferalAlreadyApplied,
          refferalErrorCode,
          isLoading,
          isRefferalChecking,
          timestamp,
          errorCode);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_ValidateStatus value) validateStatus,
  }) {
    return validateStatus(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_ValidateStatus value)? validateStatus,
  }) {
    return validateStatus?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_ValidateStatus value)? validateStatus,
    required TResult orElse(),
  }) {
    if (validateStatus != null) {
      return validateStatus(this);
    }
    return orElse();
  }
}

abstract class _ValidateStatus implements QrState {
  const factory _ValidateStatus(
      {final bool? isValid,
      final QrValidateResponse? qrValidateResponse,
      final bool refferalAppliedSuccess,
      final bool refferalAlreadyApplied,
      final String? refferalErrorCode,
      final bool isLoading,
      final bool isRefferalChecking,
      final int? timestamp,
      final String? errorCode}) = _$ValidateStatusImpl;

  @override
  bool? get isValid;
  @override
  QrValidateResponse? get qrValidateResponse;
  @override
  bool get refferalAppliedSuccess;
  @override
  bool get refferalAlreadyApplied;
  @override
  String? get refferalErrorCode;
  @override
  bool get isLoading;
  @override
  bool get isRefferalChecking;
  @override
  int? get timestamp;
  @override
  String? get errorCode;

  /// Create a copy of QrState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ValidateStatusImplCopyWith<_$ValidateStatusImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
