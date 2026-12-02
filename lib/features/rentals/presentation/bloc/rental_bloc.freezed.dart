// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'rental_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$RentalEvent {
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() started,
    required TResult Function() loadRentalHistory,
    required TResult Function(String rentalId, String reason) addRentalDispute,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? started,
    TResult? Function()? loadRentalHistory,
    TResult? Function(String rentalId, String reason)? addRentalDispute,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? started,
    TResult Function()? loadRentalHistory,
    TResult Function(String rentalId, String reason)? addRentalDispute,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Started value) started,
    required TResult Function(_LoadRentalHistory value) loadRentalHistory,
    required TResult Function(_addRentalHistory value) addRentalDispute,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Started value)? started,
    TResult? Function(_LoadRentalHistory value)? loadRentalHistory,
    TResult? Function(_addRentalHistory value)? addRentalDispute,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Started value)? started,
    TResult Function(_LoadRentalHistory value)? loadRentalHistory,
    TResult Function(_addRentalHistory value)? addRentalDispute,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $RentalEventCopyWith<$Res> {
  factory $RentalEventCopyWith(
          RentalEvent value, $Res Function(RentalEvent) then) =
      _$RentalEventCopyWithImpl<$Res, RentalEvent>;
}

/// @nodoc
class _$RentalEventCopyWithImpl<$Res, $Val extends RentalEvent>
    implements $RentalEventCopyWith<$Res> {
  _$RentalEventCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of RentalEvent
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
    extends _$RentalEventCopyWithImpl<$Res, _$StartedImpl>
    implements _$$StartedImplCopyWith<$Res> {
  __$$StartedImplCopyWithImpl(
      _$StartedImpl _value, $Res Function(_$StartedImpl) _then)
      : super(_value, _then);

  /// Create a copy of RentalEvent
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$StartedImpl implements _Started {
  const _$StartedImpl();

  @override
  String toString() {
    return 'RentalEvent.started()';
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
    required TResult Function() loadRentalHistory,
    required TResult Function(String rentalId, String reason) addRentalDispute,
  }) {
    return started();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? started,
    TResult? Function()? loadRentalHistory,
    TResult? Function(String rentalId, String reason)? addRentalDispute,
  }) {
    return started?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? started,
    TResult Function()? loadRentalHistory,
    TResult Function(String rentalId, String reason)? addRentalDispute,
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
    required TResult Function(_LoadRentalHistory value) loadRentalHistory,
    required TResult Function(_addRentalHistory value) addRentalDispute,
  }) {
    return started(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Started value)? started,
    TResult? Function(_LoadRentalHistory value)? loadRentalHistory,
    TResult? Function(_addRentalHistory value)? addRentalDispute,
  }) {
    return started?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Started value)? started,
    TResult Function(_LoadRentalHistory value)? loadRentalHistory,
    TResult Function(_addRentalHistory value)? addRentalDispute,
    required TResult orElse(),
  }) {
    if (started != null) {
      return started(this);
    }
    return orElse();
  }
}

abstract class _Started implements RentalEvent {
  const factory _Started() = _$StartedImpl;
}

/// @nodoc
abstract class _$$LoadRentalHistoryImplCopyWith<$Res> {
  factory _$$LoadRentalHistoryImplCopyWith(_$LoadRentalHistoryImpl value,
          $Res Function(_$LoadRentalHistoryImpl) then) =
      __$$LoadRentalHistoryImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$LoadRentalHistoryImplCopyWithImpl<$Res>
    extends _$RentalEventCopyWithImpl<$Res, _$LoadRentalHistoryImpl>
    implements _$$LoadRentalHistoryImplCopyWith<$Res> {
  __$$LoadRentalHistoryImplCopyWithImpl(_$LoadRentalHistoryImpl _value,
      $Res Function(_$LoadRentalHistoryImpl) _then)
      : super(_value, _then);

  /// Create a copy of RentalEvent
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$LoadRentalHistoryImpl implements _LoadRentalHistory {
  const _$LoadRentalHistoryImpl();

  @override
  String toString() {
    return 'RentalEvent.loadRentalHistory()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$LoadRentalHistoryImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() started,
    required TResult Function() loadRentalHistory,
    required TResult Function(String rentalId, String reason) addRentalDispute,
  }) {
    return loadRentalHistory();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? started,
    TResult? Function()? loadRentalHistory,
    TResult? Function(String rentalId, String reason)? addRentalDispute,
  }) {
    return loadRentalHistory?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? started,
    TResult Function()? loadRentalHistory,
    TResult Function(String rentalId, String reason)? addRentalDispute,
    required TResult orElse(),
  }) {
    if (loadRentalHistory != null) {
      return loadRentalHistory();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Started value) started,
    required TResult Function(_LoadRentalHistory value) loadRentalHistory,
    required TResult Function(_addRentalHistory value) addRentalDispute,
  }) {
    return loadRentalHistory(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Started value)? started,
    TResult? Function(_LoadRentalHistory value)? loadRentalHistory,
    TResult? Function(_addRentalHistory value)? addRentalDispute,
  }) {
    return loadRentalHistory?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Started value)? started,
    TResult Function(_LoadRentalHistory value)? loadRentalHistory,
    TResult Function(_addRentalHistory value)? addRentalDispute,
    required TResult orElse(),
  }) {
    if (loadRentalHistory != null) {
      return loadRentalHistory(this);
    }
    return orElse();
  }
}

abstract class _LoadRentalHistory implements RentalEvent {
  const factory _LoadRentalHistory() = _$LoadRentalHistoryImpl;
}

/// @nodoc
abstract class _$$addRentalHistoryImplCopyWith<$Res> {
  factory _$$addRentalHistoryImplCopyWith(_$addRentalHistoryImpl value,
          $Res Function(_$addRentalHistoryImpl) then) =
      __$$addRentalHistoryImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String rentalId, String reason});
}

/// @nodoc
class __$$addRentalHistoryImplCopyWithImpl<$Res>
    extends _$RentalEventCopyWithImpl<$Res, _$addRentalHistoryImpl>
    implements _$$addRentalHistoryImplCopyWith<$Res> {
  __$$addRentalHistoryImplCopyWithImpl(_$addRentalHistoryImpl _value,
      $Res Function(_$addRentalHistoryImpl) _then)
      : super(_value, _then);

  /// Create a copy of RentalEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? rentalId = null,
    Object? reason = null,
  }) {
    return _then(_$addRentalHistoryImpl(
      rentalId: null == rentalId
          ? _value.rentalId
          : rentalId // ignore: cast_nullable_to_non_nullable
              as String,
      reason: null == reason
          ? _value.reason
          : reason // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class _$addRentalHistoryImpl implements _addRentalHistory {
  const _$addRentalHistoryImpl({required this.rentalId, required this.reason});

  @override
  final String rentalId;
  @override
  final String reason;

  @override
  String toString() {
    return 'RentalEvent.addRentalDispute(rentalId: $rentalId, reason: $reason)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$addRentalHistoryImpl &&
            (identical(other.rentalId, rentalId) ||
                other.rentalId == rentalId) &&
            (identical(other.reason, reason) || other.reason == reason));
  }

  @override
  int get hashCode => Object.hash(runtimeType, rentalId, reason);

  /// Create a copy of RentalEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$addRentalHistoryImplCopyWith<_$addRentalHistoryImpl> get copyWith =>
      __$$addRentalHistoryImplCopyWithImpl<_$addRentalHistoryImpl>(
          this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() started,
    required TResult Function() loadRentalHistory,
    required TResult Function(String rentalId, String reason) addRentalDispute,
  }) {
    return addRentalDispute(rentalId, reason);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? started,
    TResult? Function()? loadRentalHistory,
    TResult? Function(String rentalId, String reason)? addRentalDispute,
  }) {
    return addRentalDispute?.call(rentalId, reason);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? started,
    TResult Function()? loadRentalHistory,
    TResult Function(String rentalId, String reason)? addRentalDispute,
    required TResult orElse(),
  }) {
    if (addRentalDispute != null) {
      return addRentalDispute(rentalId, reason);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Started value) started,
    required TResult Function(_LoadRentalHistory value) loadRentalHistory,
    required TResult Function(_addRentalHistory value) addRentalDispute,
  }) {
    return addRentalDispute(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Started value)? started,
    TResult? Function(_LoadRentalHistory value)? loadRentalHistory,
    TResult? Function(_addRentalHistory value)? addRentalDispute,
  }) {
    return addRentalDispute?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Started value)? started,
    TResult Function(_LoadRentalHistory value)? loadRentalHistory,
    TResult Function(_addRentalHistory value)? addRentalDispute,
    required TResult orElse(),
  }) {
    if (addRentalDispute != null) {
      return addRentalDispute(this);
    }
    return orElse();
  }
}

abstract class _addRentalHistory implements RentalEvent {
  const factory _addRentalHistory(
      {required final String rentalId,
      required final String reason}) = _$addRentalHistoryImpl;

  String get rentalId;
  String get reason;

  /// Create a copy of RentalEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$addRentalHistoryImplCopyWith<_$addRentalHistoryImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
mixin _$RentalState {
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() loading,
    required TResult Function(List<RentalModel> rentalList) rentalDataLoaded,
    required TResult Function(String? error) error,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? loading,
    TResult? Function(List<RentalModel> rentalList)? rentalDataLoaded,
    TResult? Function(String? error)? error,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? loading,
    TResult Function(List<RentalModel> rentalList)? rentalDataLoaded,
    TResult Function(String? error)? error,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Initial value) initial,
    required TResult Function(_Loading value) loading,
    required TResult Function(_RentalDataLoaded value) rentalDataLoaded,
    required TResult Function(_Error value) error,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Initial value)? initial,
    TResult? Function(_Loading value)? loading,
    TResult? Function(_RentalDataLoaded value)? rentalDataLoaded,
    TResult? Function(_Error value)? error,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Initial value)? initial,
    TResult Function(_Loading value)? loading,
    TResult Function(_RentalDataLoaded value)? rentalDataLoaded,
    TResult Function(_Error value)? error,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $RentalStateCopyWith<$Res> {
  factory $RentalStateCopyWith(
          RentalState value, $Res Function(RentalState) then) =
      _$RentalStateCopyWithImpl<$Res, RentalState>;
}

/// @nodoc
class _$RentalStateCopyWithImpl<$Res, $Val extends RentalState>
    implements $RentalStateCopyWith<$Res> {
  _$RentalStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of RentalState
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc
abstract class _$$InitialImplCopyWith<$Res> {
  factory _$$InitialImplCopyWith(
          _$InitialImpl value, $Res Function(_$InitialImpl) then) =
      __$$InitialImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$InitialImplCopyWithImpl<$Res>
    extends _$RentalStateCopyWithImpl<$Res, _$InitialImpl>
    implements _$$InitialImplCopyWith<$Res> {
  __$$InitialImplCopyWithImpl(
      _$InitialImpl _value, $Res Function(_$InitialImpl) _then)
      : super(_value, _then);

  /// Create a copy of RentalState
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$InitialImpl implements _Initial {
  const _$InitialImpl();

  @override
  String toString() {
    return 'RentalState.initial()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$InitialImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() loading,
    required TResult Function(List<RentalModel> rentalList) rentalDataLoaded,
    required TResult Function(String? error) error,
  }) {
    return initial();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? loading,
    TResult? Function(List<RentalModel> rentalList)? rentalDataLoaded,
    TResult? Function(String? error)? error,
  }) {
    return initial?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? loading,
    TResult Function(List<RentalModel> rentalList)? rentalDataLoaded,
    TResult Function(String? error)? error,
    required TResult orElse(),
  }) {
    if (initial != null) {
      return initial();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Initial value) initial,
    required TResult Function(_Loading value) loading,
    required TResult Function(_RentalDataLoaded value) rentalDataLoaded,
    required TResult Function(_Error value) error,
  }) {
    return initial(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Initial value)? initial,
    TResult? Function(_Loading value)? loading,
    TResult? Function(_RentalDataLoaded value)? rentalDataLoaded,
    TResult? Function(_Error value)? error,
  }) {
    return initial?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Initial value)? initial,
    TResult Function(_Loading value)? loading,
    TResult Function(_RentalDataLoaded value)? rentalDataLoaded,
    TResult Function(_Error value)? error,
    required TResult orElse(),
  }) {
    if (initial != null) {
      return initial(this);
    }
    return orElse();
  }
}

abstract class _Initial implements RentalState {
  const factory _Initial() = _$InitialImpl;
}

/// @nodoc
abstract class _$$LoadingImplCopyWith<$Res> {
  factory _$$LoadingImplCopyWith(
          _$LoadingImpl value, $Res Function(_$LoadingImpl) then) =
      __$$LoadingImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$LoadingImplCopyWithImpl<$Res>
    extends _$RentalStateCopyWithImpl<$Res, _$LoadingImpl>
    implements _$$LoadingImplCopyWith<$Res> {
  __$$LoadingImplCopyWithImpl(
      _$LoadingImpl _value, $Res Function(_$LoadingImpl) _then)
      : super(_value, _then);

  /// Create a copy of RentalState
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$LoadingImpl implements _Loading {
  const _$LoadingImpl();

  @override
  String toString() {
    return 'RentalState.loading()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$LoadingImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() loading,
    required TResult Function(List<RentalModel> rentalList) rentalDataLoaded,
    required TResult Function(String? error) error,
  }) {
    return loading();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? loading,
    TResult? Function(List<RentalModel> rentalList)? rentalDataLoaded,
    TResult? Function(String? error)? error,
  }) {
    return loading?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? loading,
    TResult Function(List<RentalModel> rentalList)? rentalDataLoaded,
    TResult Function(String? error)? error,
    required TResult orElse(),
  }) {
    if (loading != null) {
      return loading();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Initial value) initial,
    required TResult Function(_Loading value) loading,
    required TResult Function(_RentalDataLoaded value) rentalDataLoaded,
    required TResult Function(_Error value) error,
  }) {
    return loading(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Initial value)? initial,
    TResult? Function(_Loading value)? loading,
    TResult? Function(_RentalDataLoaded value)? rentalDataLoaded,
    TResult? Function(_Error value)? error,
  }) {
    return loading?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Initial value)? initial,
    TResult Function(_Loading value)? loading,
    TResult Function(_RentalDataLoaded value)? rentalDataLoaded,
    TResult Function(_Error value)? error,
    required TResult orElse(),
  }) {
    if (loading != null) {
      return loading(this);
    }
    return orElse();
  }
}

abstract class _Loading implements RentalState {
  const factory _Loading() = _$LoadingImpl;
}

/// @nodoc
abstract class _$$RentalDataLoadedImplCopyWith<$Res> {
  factory _$$RentalDataLoadedImplCopyWith(_$RentalDataLoadedImpl value,
          $Res Function(_$RentalDataLoadedImpl) then) =
      __$$RentalDataLoadedImplCopyWithImpl<$Res>;
  @useResult
  $Res call({List<RentalModel> rentalList});
}

/// @nodoc
class __$$RentalDataLoadedImplCopyWithImpl<$Res>
    extends _$RentalStateCopyWithImpl<$Res, _$RentalDataLoadedImpl>
    implements _$$RentalDataLoadedImplCopyWith<$Res> {
  __$$RentalDataLoadedImplCopyWithImpl(_$RentalDataLoadedImpl _value,
      $Res Function(_$RentalDataLoadedImpl) _then)
      : super(_value, _then);

  /// Create a copy of RentalState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? rentalList = null,
  }) {
    return _then(_$RentalDataLoadedImpl(
      rentalList: null == rentalList
          ? _value._rentalList
          : rentalList // ignore: cast_nullable_to_non_nullable
              as List<RentalModel>,
    ));
  }
}

/// @nodoc

class _$RentalDataLoadedImpl implements _RentalDataLoaded {
  const _$RentalDataLoadedImpl({required final List<RentalModel> rentalList})
      : _rentalList = rentalList;

  final List<RentalModel> _rentalList;
  @override
  List<RentalModel> get rentalList {
    if (_rentalList is EqualUnmodifiableListView) return _rentalList;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_rentalList);
  }

  @override
  String toString() {
    return 'RentalState.rentalDataLoaded(rentalList: $rentalList)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$RentalDataLoadedImpl &&
            const DeepCollectionEquality()
                .equals(other._rentalList, _rentalList));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType, const DeepCollectionEquality().hash(_rentalList));

  /// Create a copy of RentalState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$RentalDataLoadedImplCopyWith<_$RentalDataLoadedImpl> get copyWith =>
      __$$RentalDataLoadedImplCopyWithImpl<_$RentalDataLoadedImpl>(
          this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() loading,
    required TResult Function(List<RentalModel> rentalList) rentalDataLoaded,
    required TResult Function(String? error) error,
  }) {
    return rentalDataLoaded(rentalList);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? loading,
    TResult? Function(List<RentalModel> rentalList)? rentalDataLoaded,
    TResult? Function(String? error)? error,
  }) {
    return rentalDataLoaded?.call(rentalList);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? loading,
    TResult Function(List<RentalModel> rentalList)? rentalDataLoaded,
    TResult Function(String? error)? error,
    required TResult orElse(),
  }) {
    if (rentalDataLoaded != null) {
      return rentalDataLoaded(rentalList);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Initial value) initial,
    required TResult Function(_Loading value) loading,
    required TResult Function(_RentalDataLoaded value) rentalDataLoaded,
    required TResult Function(_Error value) error,
  }) {
    return rentalDataLoaded(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Initial value)? initial,
    TResult? Function(_Loading value)? loading,
    TResult? Function(_RentalDataLoaded value)? rentalDataLoaded,
    TResult? Function(_Error value)? error,
  }) {
    return rentalDataLoaded?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Initial value)? initial,
    TResult Function(_Loading value)? loading,
    TResult Function(_RentalDataLoaded value)? rentalDataLoaded,
    TResult Function(_Error value)? error,
    required TResult orElse(),
  }) {
    if (rentalDataLoaded != null) {
      return rentalDataLoaded(this);
    }
    return orElse();
  }
}

abstract class _RentalDataLoaded implements RentalState {
  const factory _RentalDataLoaded(
      {required final List<RentalModel> rentalList}) = _$RentalDataLoadedImpl;

  List<RentalModel> get rentalList;

  /// Create a copy of RentalState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$RentalDataLoadedImplCopyWith<_$RentalDataLoadedImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$ErrorImplCopyWith<$Res> {
  factory _$$ErrorImplCopyWith(
          _$ErrorImpl value, $Res Function(_$ErrorImpl) then) =
      __$$ErrorImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String? error});
}

/// @nodoc
class __$$ErrorImplCopyWithImpl<$Res>
    extends _$RentalStateCopyWithImpl<$Res, _$ErrorImpl>
    implements _$$ErrorImplCopyWith<$Res> {
  __$$ErrorImplCopyWithImpl(
      _$ErrorImpl _value, $Res Function(_$ErrorImpl) _then)
      : super(_value, _then);

  /// Create a copy of RentalState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? error = freezed,
  }) {
    return _then(_$ErrorImpl(
      freezed == error
          ? _value.error
          : error // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc

class _$ErrorImpl implements _Error {
  const _$ErrorImpl(this.error);

  @override
  final String? error;

  @override
  String toString() {
    return 'RentalState.error(error: $error)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ErrorImpl &&
            (identical(other.error, error) || other.error == error));
  }

  @override
  int get hashCode => Object.hash(runtimeType, error);

  /// Create a copy of RentalState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ErrorImplCopyWith<_$ErrorImpl> get copyWith =>
      __$$ErrorImplCopyWithImpl<_$ErrorImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() loading,
    required TResult Function(List<RentalModel> rentalList) rentalDataLoaded,
    required TResult Function(String? error) error,
  }) {
    return error(this.error);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? loading,
    TResult? Function(List<RentalModel> rentalList)? rentalDataLoaded,
    TResult? Function(String? error)? error,
  }) {
    return error?.call(this.error);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? loading,
    TResult Function(List<RentalModel> rentalList)? rentalDataLoaded,
    TResult Function(String? error)? error,
    required TResult orElse(),
  }) {
    if (error != null) {
      return error(this.error);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Initial value) initial,
    required TResult Function(_Loading value) loading,
    required TResult Function(_RentalDataLoaded value) rentalDataLoaded,
    required TResult Function(_Error value) error,
  }) {
    return error(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Initial value)? initial,
    TResult? Function(_Loading value)? loading,
    TResult? Function(_RentalDataLoaded value)? rentalDataLoaded,
    TResult? Function(_Error value)? error,
  }) {
    return error?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Initial value)? initial,
    TResult Function(_Loading value)? loading,
    TResult Function(_RentalDataLoaded value)? rentalDataLoaded,
    TResult Function(_Error value)? error,
    required TResult orElse(),
  }) {
    if (error != null) {
      return error(this);
    }
    return orElse();
  }
}

abstract class _Error implements RentalState {
  const factory _Error(final String? error) = _$ErrorImpl;

  String? get error;

  /// Create a copy of RentalState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ErrorImplCopyWith<_$ErrorImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
