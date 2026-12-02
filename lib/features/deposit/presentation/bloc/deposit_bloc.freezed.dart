// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'deposit_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$DepositEvent {
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() started,
    required TResult Function() fetchDepositHistory,
    required TResult Function(double withdrawAmount) withdrawDeposit,
    required TResult Function(double amount) addDeposit,
    required TResult Function(double amount, VoidCallback? onSuccessCallback)
        createDepositOrder,
    required TResult Function(PaymentSuccessResponse data,
            VoidCallback? onSuccessCallback, double amount)
        verifyDepositOrder,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? started,
    TResult? Function()? fetchDepositHistory,
    TResult? Function(double withdrawAmount)? withdrawDeposit,
    TResult? Function(double amount)? addDeposit,
    TResult? Function(double amount, VoidCallback? onSuccessCallback)?
        createDepositOrder,
    TResult? Function(PaymentSuccessResponse data,
            VoidCallback? onSuccessCallback, double amount)?
        verifyDepositOrder,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? started,
    TResult Function()? fetchDepositHistory,
    TResult Function(double withdrawAmount)? withdrawDeposit,
    TResult Function(double amount)? addDeposit,
    TResult Function(double amount, VoidCallback? onSuccessCallback)?
        createDepositOrder,
    TResult Function(PaymentSuccessResponse data,
            VoidCallback? onSuccessCallback, double amount)?
        verifyDepositOrder,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Started value) started,
    required TResult Function(_FetchDepositHistory value) fetchDepositHistory,
    required TResult Function(_WithdrawDeposit value) withdrawDeposit,
    required TResult Function(_AddDeposit value) addDeposit,
    required TResult Function(_CreateDepositOrder value) createDepositOrder,
    required TResult Function(_VerifyDeposirOrder value) verifyDepositOrder,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Started value)? started,
    TResult? Function(_FetchDepositHistory value)? fetchDepositHistory,
    TResult? Function(_WithdrawDeposit value)? withdrawDeposit,
    TResult? Function(_AddDeposit value)? addDeposit,
    TResult? Function(_CreateDepositOrder value)? createDepositOrder,
    TResult? Function(_VerifyDeposirOrder value)? verifyDepositOrder,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Started value)? started,
    TResult Function(_FetchDepositHistory value)? fetchDepositHistory,
    TResult Function(_WithdrawDeposit value)? withdrawDeposit,
    TResult Function(_AddDeposit value)? addDeposit,
    TResult Function(_CreateDepositOrder value)? createDepositOrder,
    TResult Function(_VerifyDeposirOrder value)? verifyDepositOrder,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $DepositEventCopyWith<$Res> {
  factory $DepositEventCopyWith(
          DepositEvent value, $Res Function(DepositEvent) then) =
      _$DepositEventCopyWithImpl<$Res, DepositEvent>;
}

/// @nodoc
class _$DepositEventCopyWithImpl<$Res, $Val extends DepositEvent>
    implements $DepositEventCopyWith<$Res> {
  _$DepositEventCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of DepositEvent
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc
abstract class _$$StartedImplCopyWith<$Res> {
  factory _$$StartedImplCopyWith(
          _$StartedImpl value, $Res Function(_$StartedImpl) then) =
      __$$StartedImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$StartedImplCopyWithImpl<$Res>
    extends _$DepositEventCopyWithImpl<$Res, _$StartedImpl>
    implements _$$StartedImplCopyWith<$Res> {
  __$$StartedImplCopyWithImpl(
      _$StartedImpl _value, $Res Function(_$StartedImpl) _then)
      : super(_value, _then);

  /// Create a copy of DepositEvent
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$StartedImpl implements _Started {
  const _$StartedImpl();

  @override
  String toString() {
    return 'DepositEvent.started()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$StartedImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() started,
    required TResult Function() fetchDepositHistory,
    required TResult Function(double withdrawAmount) withdrawDeposit,
    required TResult Function(double amount) addDeposit,
    required TResult Function(double amount, VoidCallback? onSuccessCallback)
        createDepositOrder,
    required TResult Function(PaymentSuccessResponse data,
            VoidCallback? onSuccessCallback, double amount)
        verifyDepositOrder,
  }) {
    return started();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? started,
    TResult? Function()? fetchDepositHistory,
    TResult? Function(double withdrawAmount)? withdrawDeposit,
    TResult? Function(double amount)? addDeposit,
    TResult? Function(double amount, VoidCallback? onSuccessCallback)?
        createDepositOrder,
    TResult? Function(PaymentSuccessResponse data,
            VoidCallback? onSuccessCallback, double amount)?
        verifyDepositOrder,
  }) {
    return started?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? started,
    TResult Function()? fetchDepositHistory,
    TResult Function(double withdrawAmount)? withdrawDeposit,
    TResult Function(double amount)? addDeposit,
    TResult Function(double amount, VoidCallback? onSuccessCallback)?
        createDepositOrder,
    TResult Function(PaymentSuccessResponse data,
            VoidCallback? onSuccessCallback, double amount)?
        verifyDepositOrder,
    required TResult orElse(),
  }) {
    if (started != null) {
      return started();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Started value) started,
    required TResult Function(_FetchDepositHistory value) fetchDepositHistory,
    required TResult Function(_WithdrawDeposit value) withdrawDeposit,
    required TResult Function(_AddDeposit value) addDeposit,
    required TResult Function(_CreateDepositOrder value) createDepositOrder,
    required TResult Function(_VerifyDeposirOrder value) verifyDepositOrder,
  }) {
    return started(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Started value)? started,
    TResult? Function(_FetchDepositHistory value)? fetchDepositHistory,
    TResult? Function(_WithdrawDeposit value)? withdrawDeposit,
    TResult? Function(_AddDeposit value)? addDeposit,
    TResult? Function(_CreateDepositOrder value)? createDepositOrder,
    TResult? Function(_VerifyDeposirOrder value)? verifyDepositOrder,
  }) {
    return started?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Started value)? started,
    TResult Function(_FetchDepositHistory value)? fetchDepositHistory,
    TResult Function(_WithdrawDeposit value)? withdrawDeposit,
    TResult Function(_AddDeposit value)? addDeposit,
    TResult Function(_CreateDepositOrder value)? createDepositOrder,
    TResult Function(_VerifyDeposirOrder value)? verifyDepositOrder,
    required TResult orElse(),
  }) {
    if (started != null) {
      return started(this);
    }
    return orElse();
  }
}

abstract class _Started implements DepositEvent {
  const factory _Started() = _$StartedImpl;
}

/// @nodoc
abstract class _$$FetchDepositHistoryImplCopyWith<$Res> {
  factory _$$FetchDepositHistoryImplCopyWith(_$FetchDepositHistoryImpl value,
          $Res Function(_$FetchDepositHistoryImpl) then) =
      __$$FetchDepositHistoryImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$FetchDepositHistoryImplCopyWithImpl<$Res>
    extends _$DepositEventCopyWithImpl<$Res, _$FetchDepositHistoryImpl>
    implements _$$FetchDepositHistoryImplCopyWith<$Res> {
  __$$FetchDepositHistoryImplCopyWithImpl(_$FetchDepositHistoryImpl _value,
      $Res Function(_$FetchDepositHistoryImpl) _then)
      : super(_value, _then);

  /// Create a copy of DepositEvent
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$FetchDepositHistoryImpl implements _FetchDepositHistory {
  const _$FetchDepositHistoryImpl();

  @override
  String toString() {
    return 'DepositEvent.fetchDepositHistory()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$FetchDepositHistoryImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() started,
    required TResult Function() fetchDepositHistory,
    required TResult Function(double withdrawAmount) withdrawDeposit,
    required TResult Function(double amount) addDeposit,
    required TResult Function(double amount, VoidCallback? onSuccessCallback)
        createDepositOrder,
    required TResult Function(PaymentSuccessResponse data,
            VoidCallback? onSuccessCallback, double amount)
        verifyDepositOrder,
  }) {
    return fetchDepositHistory();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? started,
    TResult? Function()? fetchDepositHistory,
    TResult? Function(double withdrawAmount)? withdrawDeposit,
    TResult? Function(double amount)? addDeposit,
    TResult? Function(double amount, VoidCallback? onSuccessCallback)?
        createDepositOrder,
    TResult? Function(PaymentSuccessResponse data,
            VoidCallback? onSuccessCallback, double amount)?
        verifyDepositOrder,
  }) {
    return fetchDepositHistory?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? started,
    TResult Function()? fetchDepositHistory,
    TResult Function(double withdrawAmount)? withdrawDeposit,
    TResult Function(double amount)? addDeposit,
    TResult Function(double amount, VoidCallback? onSuccessCallback)?
        createDepositOrder,
    TResult Function(PaymentSuccessResponse data,
            VoidCallback? onSuccessCallback, double amount)?
        verifyDepositOrder,
    required TResult orElse(),
  }) {
    if (fetchDepositHistory != null) {
      return fetchDepositHistory();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Started value) started,
    required TResult Function(_FetchDepositHistory value) fetchDepositHistory,
    required TResult Function(_WithdrawDeposit value) withdrawDeposit,
    required TResult Function(_AddDeposit value) addDeposit,
    required TResult Function(_CreateDepositOrder value) createDepositOrder,
    required TResult Function(_VerifyDeposirOrder value) verifyDepositOrder,
  }) {
    return fetchDepositHistory(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Started value)? started,
    TResult? Function(_FetchDepositHistory value)? fetchDepositHistory,
    TResult? Function(_WithdrawDeposit value)? withdrawDeposit,
    TResult? Function(_AddDeposit value)? addDeposit,
    TResult? Function(_CreateDepositOrder value)? createDepositOrder,
    TResult? Function(_VerifyDeposirOrder value)? verifyDepositOrder,
  }) {
    return fetchDepositHistory?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Started value)? started,
    TResult Function(_FetchDepositHistory value)? fetchDepositHistory,
    TResult Function(_WithdrawDeposit value)? withdrawDeposit,
    TResult Function(_AddDeposit value)? addDeposit,
    TResult Function(_CreateDepositOrder value)? createDepositOrder,
    TResult Function(_VerifyDeposirOrder value)? verifyDepositOrder,
    required TResult orElse(),
  }) {
    if (fetchDepositHistory != null) {
      return fetchDepositHistory(this);
    }
    return orElse();
  }
}

abstract class _FetchDepositHistory implements DepositEvent {
  const factory _FetchDepositHistory() = _$FetchDepositHistoryImpl;
}

/// @nodoc
abstract class _$$WithdrawDepositImplCopyWith<$Res> {
  factory _$$WithdrawDepositImplCopyWith(_$WithdrawDepositImpl value,
          $Res Function(_$WithdrawDepositImpl) then) =
      __$$WithdrawDepositImplCopyWithImpl<$Res>;
  @useResult
  $Res call({double withdrawAmount});
}

/// @nodoc
class __$$WithdrawDepositImplCopyWithImpl<$Res>
    extends _$DepositEventCopyWithImpl<$Res, _$WithdrawDepositImpl>
    implements _$$WithdrawDepositImplCopyWith<$Res> {
  __$$WithdrawDepositImplCopyWithImpl(
      _$WithdrawDepositImpl _value, $Res Function(_$WithdrawDepositImpl) _then)
      : super(_value, _then);

  /// Create a copy of DepositEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? withdrawAmount = null,
  }) {
    return _then(_$WithdrawDepositImpl(
      withdrawAmount: null == withdrawAmount
          ? _value.withdrawAmount
          : withdrawAmount // ignore: cast_nullable_to_non_nullable
              as double,
    ));
  }
}

/// @nodoc

class _$WithdrawDepositImpl implements _WithdrawDeposit {
  const _$WithdrawDepositImpl({required this.withdrawAmount});

  @override
  final double withdrawAmount;

  @override
  String toString() {
    return 'DepositEvent.withdrawDeposit(withdrawAmount: $withdrawAmount)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WithdrawDepositImpl &&
            (identical(other.withdrawAmount, withdrawAmount) ||
                other.withdrawAmount == withdrawAmount));
  }

  @override
  int get hashCode => Object.hash(runtimeType, withdrawAmount);

  /// Create a copy of DepositEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$WithdrawDepositImplCopyWith<_$WithdrawDepositImpl> get copyWith =>
      __$$WithdrawDepositImplCopyWithImpl<_$WithdrawDepositImpl>(
          this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() started,
    required TResult Function() fetchDepositHistory,
    required TResult Function(double withdrawAmount) withdrawDeposit,
    required TResult Function(double amount) addDeposit,
    required TResult Function(double amount, VoidCallback? onSuccessCallback)
        createDepositOrder,
    required TResult Function(PaymentSuccessResponse data,
            VoidCallback? onSuccessCallback, double amount)
        verifyDepositOrder,
  }) {
    return withdrawDeposit(withdrawAmount);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? started,
    TResult? Function()? fetchDepositHistory,
    TResult? Function(double withdrawAmount)? withdrawDeposit,
    TResult? Function(double amount)? addDeposit,
    TResult? Function(double amount, VoidCallback? onSuccessCallback)?
        createDepositOrder,
    TResult? Function(PaymentSuccessResponse data,
            VoidCallback? onSuccessCallback, double amount)?
        verifyDepositOrder,
  }) {
    return withdrawDeposit?.call(withdrawAmount);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? started,
    TResult Function()? fetchDepositHistory,
    TResult Function(double withdrawAmount)? withdrawDeposit,
    TResult Function(double amount)? addDeposit,
    TResult Function(double amount, VoidCallback? onSuccessCallback)?
        createDepositOrder,
    TResult Function(PaymentSuccessResponse data,
            VoidCallback? onSuccessCallback, double amount)?
        verifyDepositOrder,
    required TResult orElse(),
  }) {
    if (withdrawDeposit != null) {
      return withdrawDeposit(withdrawAmount);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Started value) started,
    required TResult Function(_FetchDepositHistory value) fetchDepositHistory,
    required TResult Function(_WithdrawDeposit value) withdrawDeposit,
    required TResult Function(_AddDeposit value) addDeposit,
    required TResult Function(_CreateDepositOrder value) createDepositOrder,
    required TResult Function(_VerifyDeposirOrder value) verifyDepositOrder,
  }) {
    return withdrawDeposit(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Started value)? started,
    TResult? Function(_FetchDepositHistory value)? fetchDepositHistory,
    TResult? Function(_WithdrawDeposit value)? withdrawDeposit,
    TResult? Function(_AddDeposit value)? addDeposit,
    TResult? Function(_CreateDepositOrder value)? createDepositOrder,
    TResult? Function(_VerifyDeposirOrder value)? verifyDepositOrder,
  }) {
    return withdrawDeposit?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Started value)? started,
    TResult Function(_FetchDepositHistory value)? fetchDepositHistory,
    TResult Function(_WithdrawDeposit value)? withdrawDeposit,
    TResult Function(_AddDeposit value)? addDeposit,
    TResult Function(_CreateDepositOrder value)? createDepositOrder,
    TResult Function(_VerifyDeposirOrder value)? verifyDepositOrder,
    required TResult orElse(),
  }) {
    if (withdrawDeposit != null) {
      return withdrawDeposit(this);
    }
    return orElse();
  }
}

abstract class _WithdrawDeposit implements DepositEvent {
  const factory _WithdrawDeposit({required final double withdrawAmount}) =
      _$WithdrawDepositImpl;

  double get withdrawAmount;

  /// Create a copy of DepositEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$WithdrawDepositImplCopyWith<_$WithdrawDepositImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$AddDepositImplCopyWith<$Res> {
  factory _$$AddDepositImplCopyWith(
          _$AddDepositImpl value, $Res Function(_$AddDepositImpl) then) =
      __$$AddDepositImplCopyWithImpl<$Res>;
  @useResult
  $Res call({double amount});
}

/// @nodoc
class __$$AddDepositImplCopyWithImpl<$Res>
    extends _$DepositEventCopyWithImpl<$Res, _$AddDepositImpl>
    implements _$$AddDepositImplCopyWith<$Res> {
  __$$AddDepositImplCopyWithImpl(
      _$AddDepositImpl _value, $Res Function(_$AddDepositImpl) _then)
      : super(_value, _then);

  /// Create a copy of DepositEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? amount = null,
  }) {
    return _then(_$AddDepositImpl(
      amount: null == amount
          ? _value.amount
          : amount // ignore: cast_nullable_to_non_nullable
              as double,
    ));
  }
}

/// @nodoc

class _$AddDepositImpl implements _AddDeposit {
  const _$AddDepositImpl({required this.amount});

  @override
  final double amount;

  @override
  String toString() {
    return 'DepositEvent.addDeposit(amount: $amount)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AddDepositImpl &&
            (identical(other.amount, amount) || other.amount == amount));
  }

  @override
  int get hashCode => Object.hash(runtimeType, amount);

  /// Create a copy of DepositEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$AddDepositImplCopyWith<_$AddDepositImpl> get copyWith =>
      __$$AddDepositImplCopyWithImpl<_$AddDepositImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() started,
    required TResult Function() fetchDepositHistory,
    required TResult Function(double withdrawAmount) withdrawDeposit,
    required TResult Function(double amount) addDeposit,
    required TResult Function(double amount, VoidCallback? onSuccessCallback)
        createDepositOrder,
    required TResult Function(PaymentSuccessResponse data,
            VoidCallback? onSuccessCallback, double amount)
        verifyDepositOrder,
  }) {
    return addDeposit(amount);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? started,
    TResult? Function()? fetchDepositHistory,
    TResult? Function(double withdrawAmount)? withdrawDeposit,
    TResult? Function(double amount)? addDeposit,
    TResult? Function(double amount, VoidCallback? onSuccessCallback)?
        createDepositOrder,
    TResult? Function(PaymentSuccessResponse data,
            VoidCallback? onSuccessCallback, double amount)?
        verifyDepositOrder,
  }) {
    return addDeposit?.call(amount);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? started,
    TResult Function()? fetchDepositHistory,
    TResult Function(double withdrawAmount)? withdrawDeposit,
    TResult Function(double amount)? addDeposit,
    TResult Function(double amount, VoidCallback? onSuccessCallback)?
        createDepositOrder,
    TResult Function(PaymentSuccessResponse data,
            VoidCallback? onSuccessCallback, double amount)?
        verifyDepositOrder,
    required TResult orElse(),
  }) {
    if (addDeposit != null) {
      return addDeposit(amount);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Started value) started,
    required TResult Function(_FetchDepositHistory value) fetchDepositHistory,
    required TResult Function(_WithdrawDeposit value) withdrawDeposit,
    required TResult Function(_AddDeposit value) addDeposit,
    required TResult Function(_CreateDepositOrder value) createDepositOrder,
    required TResult Function(_VerifyDeposirOrder value) verifyDepositOrder,
  }) {
    return addDeposit(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Started value)? started,
    TResult? Function(_FetchDepositHistory value)? fetchDepositHistory,
    TResult? Function(_WithdrawDeposit value)? withdrawDeposit,
    TResult? Function(_AddDeposit value)? addDeposit,
    TResult? Function(_CreateDepositOrder value)? createDepositOrder,
    TResult? Function(_VerifyDeposirOrder value)? verifyDepositOrder,
  }) {
    return addDeposit?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Started value)? started,
    TResult Function(_FetchDepositHistory value)? fetchDepositHistory,
    TResult Function(_WithdrawDeposit value)? withdrawDeposit,
    TResult Function(_AddDeposit value)? addDeposit,
    TResult Function(_CreateDepositOrder value)? createDepositOrder,
    TResult Function(_VerifyDeposirOrder value)? verifyDepositOrder,
    required TResult orElse(),
  }) {
    if (addDeposit != null) {
      return addDeposit(this);
    }
    return orElse();
  }
}

abstract class _AddDeposit implements DepositEvent {
  const factory _AddDeposit({required final double amount}) = _$AddDepositImpl;

  double get amount;

  /// Create a copy of DepositEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$AddDepositImplCopyWith<_$AddDepositImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$CreateDepositOrderImplCopyWith<$Res> {
  factory _$$CreateDepositOrderImplCopyWith(_$CreateDepositOrderImpl value,
          $Res Function(_$CreateDepositOrderImpl) then) =
      __$$CreateDepositOrderImplCopyWithImpl<$Res>;
  @useResult
  $Res call({double amount, VoidCallback? onSuccessCallback});
}

/// @nodoc
class __$$CreateDepositOrderImplCopyWithImpl<$Res>
    extends _$DepositEventCopyWithImpl<$Res, _$CreateDepositOrderImpl>
    implements _$$CreateDepositOrderImplCopyWith<$Res> {
  __$$CreateDepositOrderImplCopyWithImpl(_$CreateDepositOrderImpl _value,
      $Res Function(_$CreateDepositOrderImpl) _then)
      : super(_value, _then);

  /// Create a copy of DepositEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? amount = null,
    Object? onSuccessCallback = freezed,
  }) {
    return _then(_$CreateDepositOrderImpl(
      amount: null == amount
          ? _value.amount
          : amount // ignore: cast_nullable_to_non_nullable
              as double,
      onSuccessCallback: freezed == onSuccessCallback
          ? _value.onSuccessCallback
          : onSuccessCallback // ignore: cast_nullable_to_non_nullable
              as VoidCallback?,
    ));
  }
}

/// @nodoc

class _$CreateDepositOrderImpl implements _CreateDepositOrder {
  const _$CreateDepositOrderImpl(
      {required this.amount, this.onSuccessCallback});

  @override
  final double amount;
  @override
  final VoidCallback? onSuccessCallback;

  @override
  String toString() {
    return 'DepositEvent.createDepositOrder(amount: $amount, onSuccessCallback: $onSuccessCallback)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CreateDepositOrderImpl &&
            (identical(other.amount, amount) || other.amount == amount) &&
            (identical(other.onSuccessCallback, onSuccessCallback) ||
                other.onSuccessCallback == onSuccessCallback));
  }

  @override
  int get hashCode => Object.hash(runtimeType, amount, onSuccessCallback);

  /// Create a copy of DepositEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$CreateDepositOrderImplCopyWith<_$CreateDepositOrderImpl> get copyWith =>
      __$$CreateDepositOrderImplCopyWithImpl<_$CreateDepositOrderImpl>(
          this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() started,
    required TResult Function() fetchDepositHistory,
    required TResult Function(double withdrawAmount) withdrawDeposit,
    required TResult Function(double amount) addDeposit,
    required TResult Function(double amount, VoidCallback? onSuccessCallback)
        createDepositOrder,
    required TResult Function(PaymentSuccessResponse data,
            VoidCallback? onSuccessCallback, double amount)
        verifyDepositOrder,
  }) {
    return createDepositOrder(amount, onSuccessCallback);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? started,
    TResult? Function()? fetchDepositHistory,
    TResult? Function(double withdrawAmount)? withdrawDeposit,
    TResult? Function(double amount)? addDeposit,
    TResult? Function(double amount, VoidCallback? onSuccessCallback)?
        createDepositOrder,
    TResult? Function(PaymentSuccessResponse data,
            VoidCallback? onSuccessCallback, double amount)?
        verifyDepositOrder,
  }) {
    return createDepositOrder?.call(amount, onSuccessCallback);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? started,
    TResult Function()? fetchDepositHistory,
    TResult Function(double withdrawAmount)? withdrawDeposit,
    TResult Function(double amount)? addDeposit,
    TResult Function(double amount, VoidCallback? onSuccessCallback)?
        createDepositOrder,
    TResult Function(PaymentSuccessResponse data,
            VoidCallback? onSuccessCallback, double amount)?
        verifyDepositOrder,
    required TResult orElse(),
  }) {
    if (createDepositOrder != null) {
      return createDepositOrder(amount, onSuccessCallback);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Started value) started,
    required TResult Function(_FetchDepositHistory value) fetchDepositHistory,
    required TResult Function(_WithdrawDeposit value) withdrawDeposit,
    required TResult Function(_AddDeposit value) addDeposit,
    required TResult Function(_CreateDepositOrder value) createDepositOrder,
    required TResult Function(_VerifyDeposirOrder value) verifyDepositOrder,
  }) {
    return createDepositOrder(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Started value)? started,
    TResult? Function(_FetchDepositHistory value)? fetchDepositHistory,
    TResult? Function(_WithdrawDeposit value)? withdrawDeposit,
    TResult? Function(_AddDeposit value)? addDeposit,
    TResult? Function(_CreateDepositOrder value)? createDepositOrder,
    TResult? Function(_VerifyDeposirOrder value)? verifyDepositOrder,
  }) {
    return createDepositOrder?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Started value)? started,
    TResult Function(_FetchDepositHistory value)? fetchDepositHistory,
    TResult Function(_WithdrawDeposit value)? withdrawDeposit,
    TResult Function(_AddDeposit value)? addDeposit,
    TResult Function(_CreateDepositOrder value)? createDepositOrder,
    TResult Function(_VerifyDeposirOrder value)? verifyDepositOrder,
    required TResult orElse(),
  }) {
    if (createDepositOrder != null) {
      return createDepositOrder(this);
    }
    return orElse();
  }
}

abstract class _CreateDepositOrder implements DepositEvent {
  const factory _CreateDepositOrder(
      {required final double amount,
      final VoidCallback? onSuccessCallback}) = _$CreateDepositOrderImpl;

  double get amount;
  VoidCallback? get onSuccessCallback;

  /// Create a copy of DepositEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$CreateDepositOrderImplCopyWith<_$CreateDepositOrderImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$VerifyDeposirOrderImplCopyWith<$Res> {
  factory _$$VerifyDeposirOrderImplCopyWith(_$VerifyDeposirOrderImpl value,
          $Res Function(_$VerifyDeposirOrderImpl) then) =
      __$$VerifyDeposirOrderImplCopyWithImpl<$Res>;
  @useResult
  $Res call(
      {PaymentSuccessResponse data,
      VoidCallback? onSuccessCallback,
      double amount});
}

/// @nodoc
class __$$VerifyDeposirOrderImplCopyWithImpl<$Res>
    extends _$DepositEventCopyWithImpl<$Res, _$VerifyDeposirOrderImpl>
    implements _$$VerifyDeposirOrderImplCopyWith<$Res> {
  __$$VerifyDeposirOrderImplCopyWithImpl(_$VerifyDeposirOrderImpl _value,
      $Res Function(_$VerifyDeposirOrderImpl) _then)
      : super(_value, _then);

  /// Create a copy of DepositEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? data = null,
    Object? onSuccessCallback = freezed,
    Object? amount = null,
  }) {
    return _then(_$VerifyDeposirOrderImpl(
      data: null == data
          ? _value.data
          : data // ignore: cast_nullable_to_non_nullable
              as PaymentSuccessResponse,
      onSuccessCallback: freezed == onSuccessCallback
          ? _value.onSuccessCallback
          : onSuccessCallback // ignore: cast_nullable_to_non_nullable
              as VoidCallback?,
      amount: null == amount
          ? _value.amount
          : amount // ignore: cast_nullable_to_non_nullable
              as double,
    ));
  }
}

/// @nodoc

class _$VerifyDeposirOrderImpl implements _VerifyDeposirOrder {
  const _$VerifyDeposirOrderImpl(
      {required this.data, this.onSuccessCallback, required this.amount});

  @override
  final PaymentSuccessResponse data;
  @override
  final VoidCallback? onSuccessCallback;
  @override
  final double amount;

  @override
  String toString() {
    return 'DepositEvent.verifyDepositOrder(data: $data, onSuccessCallback: $onSuccessCallback, amount: $amount)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$VerifyDeposirOrderImpl &&
            (identical(other.data, data) || other.data == data) &&
            (identical(other.onSuccessCallback, onSuccessCallback) ||
                other.onSuccessCallback == onSuccessCallback) &&
            (identical(other.amount, amount) || other.amount == amount));
  }

  @override
  int get hashCode => Object.hash(runtimeType, data, onSuccessCallback, amount);

  /// Create a copy of DepositEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$VerifyDeposirOrderImplCopyWith<_$VerifyDeposirOrderImpl> get copyWith =>
      __$$VerifyDeposirOrderImplCopyWithImpl<_$VerifyDeposirOrderImpl>(
          this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() started,
    required TResult Function() fetchDepositHistory,
    required TResult Function(double withdrawAmount) withdrawDeposit,
    required TResult Function(double amount) addDeposit,
    required TResult Function(double amount, VoidCallback? onSuccessCallback)
        createDepositOrder,
    required TResult Function(PaymentSuccessResponse data,
            VoidCallback? onSuccessCallback, double amount)
        verifyDepositOrder,
  }) {
    return verifyDepositOrder(data, onSuccessCallback, amount);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? started,
    TResult? Function()? fetchDepositHistory,
    TResult? Function(double withdrawAmount)? withdrawDeposit,
    TResult? Function(double amount)? addDeposit,
    TResult? Function(double amount, VoidCallback? onSuccessCallback)?
        createDepositOrder,
    TResult? Function(PaymentSuccessResponse data,
            VoidCallback? onSuccessCallback, double amount)?
        verifyDepositOrder,
  }) {
    return verifyDepositOrder?.call(data, onSuccessCallback, amount);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? started,
    TResult Function()? fetchDepositHistory,
    TResult Function(double withdrawAmount)? withdrawDeposit,
    TResult Function(double amount)? addDeposit,
    TResult Function(double amount, VoidCallback? onSuccessCallback)?
        createDepositOrder,
    TResult Function(PaymentSuccessResponse data,
            VoidCallback? onSuccessCallback, double amount)?
        verifyDepositOrder,
    required TResult orElse(),
  }) {
    if (verifyDepositOrder != null) {
      return verifyDepositOrder(data, onSuccessCallback, amount);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Started value) started,
    required TResult Function(_FetchDepositHistory value) fetchDepositHistory,
    required TResult Function(_WithdrawDeposit value) withdrawDeposit,
    required TResult Function(_AddDeposit value) addDeposit,
    required TResult Function(_CreateDepositOrder value) createDepositOrder,
    required TResult Function(_VerifyDeposirOrder value) verifyDepositOrder,
  }) {
    return verifyDepositOrder(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Started value)? started,
    TResult? Function(_FetchDepositHistory value)? fetchDepositHistory,
    TResult? Function(_WithdrawDeposit value)? withdrawDeposit,
    TResult? Function(_AddDeposit value)? addDeposit,
    TResult? Function(_CreateDepositOrder value)? createDepositOrder,
    TResult? Function(_VerifyDeposirOrder value)? verifyDepositOrder,
  }) {
    return verifyDepositOrder?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Started value)? started,
    TResult Function(_FetchDepositHistory value)? fetchDepositHistory,
    TResult Function(_WithdrawDeposit value)? withdrawDeposit,
    TResult Function(_AddDeposit value)? addDeposit,
    TResult Function(_CreateDepositOrder value)? createDepositOrder,
    TResult Function(_VerifyDeposirOrder value)? verifyDepositOrder,
    required TResult orElse(),
  }) {
    if (verifyDepositOrder != null) {
      return verifyDepositOrder(this);
    }
    return orElse();
  }
}

abstract class _VerifyDeposirOrder implements DepositEvent {
  const factory _VerifyDeposirOrder(
      {required final PaymentSuccessResponse data,
      final VoidCallback? onSuccessCallback,
      required final double amount}) = _$VerifyDeposirOrderImpl;

  PaymentSuccessResponse get data;
  VoidCallback? get onSuccessCallback;
  double get amount;

  /// Create a copy of DepositEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$VerifyDeposirOrderImplCopyWith<_$VerifyDeposirOrderImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
mixin _$DepositState {
  bool get isLoading => throw _privateConstructorUsedError;
  DepositHistory? get data => throw _privateConstructorUsedError;
  String? get error => throw _privateConstructorUsedError;
  String? get depositOrderId => throw _privateConstructorUsedError;

  /// Create a copy of DepositState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $DepositStateCopyWith<DepositState> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $DepositStateCopyWith<$Res> {
  factory $DepositStateCopyWith(
          DepositState value, $Res Function(DepositState) then) =
      _$DepositStateCopyWithImpl<$Res, DepositState>;
  @useResult
  $Res call(
      {bool isLoading,
      DepositHistory? data,
      String? error,
      String? depositOrderId});
}

/// @nodoc
class _$DepositStateCopyWithImpl<$Res, $Val extends DepositState>
    implements $DepositStateCopyWith<$Res> {
  _$DepositStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of DepositState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? isLoading = null,
    Object? data = freezed,
    Object? error = freezed,
    Object? depositOrderId = freezed,
  }) {
    return _then(_value.copyWith(
      isLoading: null == isLoading
          ? _value.isLoading
          : isLoading // ignore: cast_nullable_to_non_nullable
              as bool,
      data: freezed == data
          ? _value.data
          : data // ignore: cast_nullable_to_non_nullable
              as DepositHistory?,
      error: freezed == error
          ? _value.error
          : error // ignore: cast_nullable_to_non_nullable
              as String?,
      depositOrderId: freezed == depositOrderId
          ? _value.depositOrderId
          : depositOrderId // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$DepositStateImplCopyWith<$Res>
    implements $DepositStateCopyWith<$Res> {
  factory _$$DepositStateImplCopyWith(
          _$DepositStateImpl value, $Res Function(_$DepositStateImpl) then) =
      __$$DepositStateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {bool isLoading,
      DepositHistory? data,
      String? error,
      String? depositOrderId});
}

/// @nodoc
class __$$DepositStateImplCopyWithImpl<$Res>
    extends _$DepositStateCopyWithImpl<$Res, _$DepositStateImpl>
    implements _$$DepositStateImplCopyWith<$Res> {
  __$$DepositStateImplCopyWithImpl(
      _$DepositStateImpl _value, $Res Function(_$DepositStateImpl) _then)
      : super(_value, _then);

  /// Create a copy of DepositState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? isLoading = null,
    Object? data = freezed,
    Object? error = freezed,
    Object? depositOrderId = freezed,
  }) {
    return _then(_$DepositStateImpl(
      isLoading: null == isLoading
          ? _value.isLoading
          : isLoading // ignore: cast_nullable_to_non_nullable
              as bool,
      data: freezed == data
          ? _value.data
          : data // ignore: cast_nullable_to_non_nullable
              as DepositHistory?,
      error: freezed == error
          ? _value.error
          : error // ignore: cast_nullable_to_non_nullable
              as String?,
      depositOrderId: freezed == depositOrderId
          ? _value.depositOrderId
          : depositOrderId // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc

class _$DepositStateImpl implements _DepositState {
  const _$DepositStateImpl(
      {this.isLoading = true, this.data, this.error, this.depositOrderId});

  @override
  @JsonKey()
  final bool isLoading;
  @override
  final DepositHistory? data;
  @override
  final String? error;
  @override
  final String? depositOrderId;

  @override
  String toString() {
    return 'DepositState(isLoading: $isLoading, data: $data, error: $error, depositOrderId: $depositOrderId)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$DepositStateImpl &&
            (identical(other.isLoading, isLoading) ||
                other.isLoading == isLoading) &&
            (identical(other.data, data) || other.data == data) &&
            (identical(other.error, error) || other.error == error) &&
            (identical(other.depositOrderId, depositOrderId) ||
                other.depositOrderId == depositOrderId));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, isLoading, data, error, depositOrderId);

  /// Create a copy of DepositState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$DepositStateImplCopyWith<_$DepositStateImpl> get copyWith =>
      __$$DepositStateImplCopyWithImpl<_$DepositStateImpl>(this, _$identity);
}

abstract class _DepositState implements DepositState {
  const factory _DepositState(
      {final bool isLoading,
      final DepositHistory? data,
      final String? error,
      final String? depositOrderId}) = _$DepositStateImpl;

  @override
  bool get isLoading;
  @override
  DepositHistory? get data;
  @override
  String? get error;
  @override
  String? get depositOrderId;

  /// Create a copy of DepositState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$DepositStateImplCopyWith<_$DepositStateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
