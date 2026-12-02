// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'home_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$HomeEvent {
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(bool preserveData) initialize,
    required TResult Function(MarkerId markerId) updateMarker,
    required TResult Function(MarkerId markerId) dismissMarker,
    required TResult Function(
            LatLng userLatLng, bool hideLoader, bool forceRefresh)
        fetchHomeData,
    required TResult Function(Device? device) updateBatteryInfo,
    required TResult Function(bool forceUpdate, bool showLoader)
        getCurrentLocation,
    required TResult Function(Location location) updateUserCurrentLocaton,
    required TResult Function(String address) updateAddress,
    required TResult Function() timeoutError,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(bool preserveData)? initialize,
    TResult? Function(MarkerId markerId)? updateMarker,
    TResult? Function(MarkerId markerId)? dismissMarker,
    TResult? Function(LatLng userLatLng, bool hideLoader, bool forceRefresh)?
        fetchHomeData,
    TResult? Function(Device? device)? updateBatteryInfo,
    TResult? Function(bool forceUpdate, bool showLoader)? getCurrentLocation,
    TResult? Function(Location location)? updateUserCurrentLocaton,
    TResult? Function(String address)? updateAddress,
    TResult? Function()? timeoutError,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(bool preserveData)? initialize,
    TResult Function(MarkerId markerId)? updateMarker,
    TResult Function(MarkerId markerId)? dismissMarker,
    TResult Function(LatLng userLatLng, bool hideLoader, bool forceRefresh)?
        fetchHomeData,
    TResult Function(Device? device)? updateBatteryInfo,
    TResult Function(bool forceUpdate, bool showLoader)? getCurrentLocation,
    TResult Function(Location location)? updateUserCurrentLocaton,
    TResult Function(String address)? updateAddress,
    TResult Function()? timeoutError,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Initialize value) initialize,
    required TResult Function(_UpdateMarker value) updateMarker,
    required TResult Function(_DismissMarker value) dismissMarker,
    required TResult Function(_FetchHomeData value) fetchHomeData,
    required TResult Function(_UpdateBatteryInfo value) updateBatteryInfo,
    required TResult Function(_GetCurrentLocation value) getCurrentLocation,
    required TResult Function(_UpdateUserCurrentLocaton value)
        updateUserCurrentLocaton,
    required TResult Function(_UpdateAddress value) updateAddress,
    required TResult Function(_TimeoutError value) timeoutError,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Initialize value)? initialize,
    TResult? Function(_UpdateMarker value)? updateMarker,
    TResult? Function(_DismissMarker value)? dismissMarker,
    TResult? Function(_FetchHomeData value)? fetchHomeData,
    TResult? Function(_UpdateBatteryInfo value)? updateBatteryInfo,
    TResult? Function(_GetCurrentLocation value)? getCurrentLocation,
    TResult? Function(_UpdateUserCurrentLocaton value)?
        updateUserCurrentLocaton,
    TResult? Function(_UpdateAddress value)? updateAddress,
    TResult? Function(_TimeoutError value)? timeoutError,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Initialize value)? initialize,
    TResult Function(_UpdateMarker value)? updateMarker,
    TResult Function(_DismissMarker value)? dismissMarker,
    TResult Function(_FetchHomeData value)? fetchHomeData,
    TResult Function(_UpdateBatteryInfo value)? updateBatteryInfo,
    TResult Function(_GetCurrentLocation value)? getCurrentLocation,
    TResult Function(_UpdateUserCurrentLocaton value)? updateUserCurrentLocaton,
    TResult Function(_UpdateAddress value)? updateAddress,
    TResult Function(_TimeoutError value)? timeoutError,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $HomeEventCopyWith<$Res> {
  factory $HomeEventCopyWith(HomeEvent value, $Res Function(HomeEvent) then) =
      _$HomeEventCopyWithImpl<$Res, HomeEvent>;
}

/// @nodoc
class _$HomeEventCopyWithImpl<$Res, $Val extends HomeEvent>
    implements $HomeEventCopyWith<$Res> {
  _$HomeEventCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of HomeEvent
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc
abstract class _$$InitializeImplCopyWith<$Res> {
  factory _$$InitializeImplCopyWith(
          _$InitializeImpl value, $Res Function(_$InitializeImpl) then) =
      __$$InitializeImplCopyWithImpl<$Res>;
  @useResult
  $Res call({bool preserveData});
}

/// @nodoc
class __$$InitializeImplCopyWithImpl<$Res>
    extends _$HomeEventCopyWithImpl<$Res, _$InitializeImpl>
    implements _$$InitializeImplCopyWith<$Res> {
  __$$InitializeImplCopyWithImpl(
      _$InitializeImpl _value, $Res Function(_$InitializeImpl) _then)
      : super(_value, _then);

  /// Create a copy of HomeEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? preserveData = null,
  }) {
    return _then(_$InitializeImpl(
      preserveData: null == preserveData
          ? _value.preserveData
          : preserveData // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

/// @nodoc

class _$InitializeImpl implements _Initialize {
  const _$InitializeImpl({this.preserveData = false});

  @override
  @JsonKey()
  final bool preserveData;

  @override
  String toString() {
    return 'HomeEvent.initialize(preserveData: $preserveData)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$InitializeImpl &&
            (identical(other.preserveData, preserveData) ||
                other.preserveData == preserveData));
  }

  @override
  int get hashCode => Object.hash(runtimeType, preserveData);

  /// Create a copy of HomeEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$InitializeImplCopyWith<_$InitializeImpl> get copyWith =>
      __$$InitializeImplCopyWithImpl<_$InitializeImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(bool preserveData) initialize,
    required TResult Function(MarkerId markerId) updateMarker,
    required TResult Function(MarkerId markerId) dismissMarker,
    required TResult Function(
            LatLng userLatLng, bool hideLoader, bool forceRefresh)
        fetchHomeData,
    required TResult Function(Device? device) updateBatteryInfo,
    required TResult Function(bool forceUpdate, bool showLoader)
        getCurrentLocation,
    required TResult Function(Location location) updateUserCurrentLocaton,
    required TResult Function(String address) updateAddress,
    required TResult Function() timeoutError,
  }) {
    return initialize(preserveData);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(bool preserveData)? initialize,
    TResult? Function(MarkerId markerId)? updateMarker,
    TResult? Function(MarkerId markerId)? dismissMarker,
    TResult? Function(LatLng userLatLng, bool hideLoader, bool forceRefresh)?
        fetchHomeData,
    TResult? Function(Device? device)? updateBatteryInfo,
    TResult? Function(bool forceUpdate, bool showLoader)? getCurrentLocation,
    TResult? Function(Location location)? updateUserCurrentLocaton,
    TResult? Function(String address)? updateAddress,
    TResult? Function()? timeoutError,
  }) {
    return initialize?.call(preserveData);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(bool preserveData)? initialize,
    TResult Function(MarkerId markerId)? updateMarker,
    TResult Function(MarkerId markerId)? dismissMarker,
    TResult Function(LatLng userLatLng, bool hideLoader, bool forceRefresh)?
        fetchHomeData,
    TResult Function(Device? device)? updateBatteryInfo,
    TResult Function(bool forceUpdate, bool showLoader)? getCurrentLocation,
    TResult Function(Location location)? updateUserCurrentLocaton,
    TResult Function(String address)? updateAddress,
    TResult Function()? timeoutError,
    required TResult orElse(),
  }) {
    if (initialize != null) {
      return initialize(preserveData);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Initialize value) initialize,
    required TResult Function(_UpdateMarker value) updateMarker,
    required TResult Function(_DismissMarker value) dismissMarker,
    required TResult Function(_FetchHomeData value) fetchHomeData,
    required TResult Function(_UpdateBatteryInfo value) updateBatteryInfo,
    required TResult Function(_GetCurrentLocation value) getCurrentLocation,
    required TResult Function(_UpdateUserCurrentLocaton value)
        updateUserCurrentLocaton,
    required TResult Function(_UpdateAddress value) updateAddress,
    required TResult Function(_TimeoutError value) timeoutError,
  }) {
    return initialize(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Initialize value)? initialize,
    TResult? Function(_UpdateMarker value)? updateMarker,
    TResult? Function(_DismissMarker value)? dismissMarker,
    TResult? Function(_FetchHomeData value)? fetchHomeData,
    TResult? Function(_UpdateBatteryInfo value)? updateBatteryInfo,
    TResult? Function(_GetCurrentLocation value)? getCurrentLocation,
    TResult? Function(_UpdateUserCurrentLocaton value)?
        updateUserCurrentLocaton,
    TResult? Function(_UpdateAddress value)? updateAddress,
    TResult? Function(_TimeoutError value)? timeoutError,
  }) {
    return initialize?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Initialize value)? initialize,
    TResult Function(_UpdateMarker value)? updateMarker,
    TResult Function(_DismissMarker value)? dismissMarker,
    TResult Function(_FetchHomeData value)? fetchHomeData,
    TResult Function(_UpdateBatteryInfo value)? updateBatteryInfo,
    TResult Function(_GetCurrentLocation value)? getCurrentLocation,
    TResult Function(_UpdateUserCurrentLocaton value)? updateUserCurrentLocaton,
    TResult Function(_UpdateAddress value)? updateAddress,
    TResult Function(_TimeoutError value)? timeoutError,
    required TResult orElse(),
  }) {
    if (initialize != null) {
      return initialize(this);
    }
    return orElse();
  }
}

abstract class _Initialize implements HomeEvent {
  const factory _Initialize({final bool preserveData}) = _$InitializeImpl;

  bool get preserveData;

  /// Create a copy of HomeEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$InitializeImplCopyWith<_$InitializeImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$UpdateMarkerImplCopyWith<$Res> {
  factory _$$UpdateMarkerImplCopyWith(
          _$UpdateMarkerImpl value, $Res Function(_$UpdateMarkerImpl) then) =
      __$$UpdateMarkerImplCopyWithImpl<$Res>;
  @useResult
  $Res call({MarkerId markerId});
}

/// @nodoc
class __$$UpdateMarkerImplCopyWithImpl<$Res>
    extends _$HomeEventCopyWithImpl<$Res, _$UpdateMarkerImpl>
    implements _$$UpdateMarkerImplCopyWith<$Res> {
  __$$UpdateMarkerImplCopyWithImpl(
      _$UpdateMarkerImpl _value, $Res Function(_$UpdateMarkerImpl) _then)
      : super(_value, _then);

  /// Create a copy of HomeEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? markerId = null,
  }) {
    return _then(_$UpdateMarkerImpl(
      null == markerId
          ? _value.markerId
          : markerId // ignore: cast_nullable_to_non_nullable
              as MarkerId,
    ));
  }
}

/// @nodoc

class _$UpdateMarkerImpl implements _UpdateMarker {
  const _$UpdateMarkerImpl(this.markerId);

  @override
  final MarkerId markerId;

  @override
  String toString() {
    return 'HomeEvent.updateMarker(markerId: $markerId)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$UpdateMarkerImpl &&
            (identical(other.markerId, markerId) ||
                other.markerId == markerId));
  }

  @override
  int get hashCode => Object.hash(runtimeType, markerId);

  /// Create a copy of HomeEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$UpdateMarkerImplCopyWith<_$UpdateMarkerImpl> get copyWith =>
      __$$UpdateMarkerImplCopyWithImpl<_$UpdateMarkerImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(bool preserveData) initialize,
    required TResult Function(MarkerId markerId) updateMarker,
    required TResult Function(MarkerId markerId) dismissMarker,
    required TResult Function(
            LatLng userLatLng, bool hideLoader, bool forceRefresh)
        fetchHomeData,
    required TResult Function(Device? device) updateBatteryInfo,
    required TResult Function(bool forceUpdate, bool showLoader)
        getCurrentLocation,
    required TResult Function(Location location) updateUserCurrentLocaton,
    required TResult Function(String address) updateAddress,
    required TResult Function() timeoutError,
  }) {
    return updateMarker(markerId);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(bool preserveData)? initialize,
    TResult? Function(MarkerId markerId)? updateMarker,
    TResult? Function(MarkerId markerId)? dismissMarker,
    TResult? Function(LatLng userLatLng, bool hideLoader, bool forceRefresh)?
        fetchHomeData,
    TResult? Function(Device? device)? updateBatteryInfo,
    TResult? Function(bool forceUpdate, bool showLoader)? getCurrentLocation,
    TResult? Function(Location location)? updateUserCurrentLocaton,
    TResult? Function(String address)? updateAddress,
    TResult? Function()? timeoutError,
  }) {
    return updateMarker?.call(markerId);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(bool preserveData)? initialize,
    TResult Function(MarkerId markerId)? updateMarker,
    TResult Function(MarkerId markerId)? dismissMarker,
    TResult Function(LatLng userLatLng, bool hideLoader, bool forceRefresh)?
        fetchHomeData,
    TResult Function(Device? device)? updateBatteryInfo,
    TResult Function(bool forceUpdate, bool showLoader)? getCurrentLocation,
    TResult Function(Location location)? updateUserCurrentLocaton,
    TResult Function(String address)? updateAddress,
    TResult Function()? timeoutError,
    required TResult orElse(),
  }) {
    if (updateMarker != null) {
      return updateMarker(markerId);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Initialize value) initialize,
    required TResult Function(_UpdateMarker value) updateMarker,
    required TResult Function(_DismissMarker value) dismissMarker,
    required TResult Function(_FetchHomeData value) fetchHomeData,
    required TResult Function(_UpdateBatteryInfo value) updateBatteryInfo,
    required TResult Function(_GetCurrentLocation value) getCurrentLocation,
    required TResult Function(_UpdateUserCurrentLocaton value)
        updateUserCurrentLocaton,
    required TResult Function(_UpdateAddress value) updateAddress,
    required TResult Function(_TimeoutError value) timeoutError,
  }) {
    return updateMarker(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Initialize value)? initialize,
    TResult? Function(_UpdateMarker value)? updateMarker,
    TResult? Function(_DismissMarker value)? dismissMarker,
    TResult? Function(_FetchHomeData value)? fetchHomeData,
    TResult? Function(_UpdateBatteryInfo value)? updateBatteryInfo,
    TResult? Function(_GetCurrentLocation value)? getCurrentLocation,
    TResult? Function(_UpdateUserCurrentLocaton value)?
        updateUserCurrentLocaton,
    TResult? Function(_UpdateAddress value)? updateAddress,
    TResult? Function(_TimeoutError value)? timeoutError,
  }) {
    return updateMarker?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Initialize value)? initialize,
    TResult Function(_UpdateMarker value)? updateMarker,
    TResult Function(_DismissMarker value)? dismissMarker,
    TResult Function(_FetchHomeData value)? fetchHomeData,
    TResult Function(_UpdateBatteryInfo value)? updateBatteryInfo,
    TResult Function(_GetCurrentLocation value)? getCurrentLocation,
    TResult Function(_UpdateUserCurrentLocaton value)? updateUserCurrentLocaton,
    TResult Function(_UpdateAddress value)? updateAddress,
    TResult Function(_TimeoutError value)? timeoutError,
    required TResult orElse(),
  }) {
    if (updateMarker != null) {
      return updateMarker(this);
    }
    return orElse();
  }
}

abstract class _UpdateMarker implements HomeEvent {
  const factory _UpdateMarker(final MarkerId markerId) = _$UpdateMarkerImpl;

  MarkerId get markerId;

  /// Create a copy of HomeEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$UpdateMarkerImplCopyWith<_$UpdateMarkerImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$DismissMarkerImplCopyWith<$Res> {
  factory _$$DismissMarkerImplCopyWith(
          _$DismissMarkerImpl value, $Res Function(_$DismissMarkerImpl) then) =
      __$$DismissMarkerImplCopyWithImpl<$Res>;
  @useResult
  $Res call({MarkerId markerId});
}

/// @nodoc
class __$$DismissMarkerImplCopyWithImpl<$Res>
    extends _$HomeEventCopyWithImpl<$Res, _$DismissMarkerImpl>
    implements _$$DismissMarkerImplCopyWith<$Res> {
  __$$DismissMarkerImplCopyWithImpl(
      _$DismissMarkerImpl _value, $Res Function(_$DismissMarkerImpl) _then)
      : super(_value, _then);

  /// Create a copy of HomeEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? markerId = null,
  }) {
    return _then(_$DismissMarkerImpl(
      null == markerId
          ? _value.markerId
          : markerId // ignore: cast_nullable_to_non_nullable
              as MarkerId,
    ));
  }
}

/// @nodoc

class _$DismissMarkerImpl implements _DismissMarker {
  const _$DismissMarkerImpl(this.markerId);

  @override
  final MarkerId markerId;

  @override
  String toString() {
    return 'HomeEvent.dismissMarker(markerId: $markerId)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$DismissMarkerImpl &&
            (identical(other.markerId, markerId) ||
                other.markerId == markerId));
  }

  @override
  int get hashCode => Object.hash(runtimeType, markerId);

  /// Create a copy of HomeEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$DismissMarkerImplCopyWith<_$DismissMarkerImpl> get copyWith =>
      __$$DismissMarkerImplCopyWithImpl<_$DismissMarkerImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(bool preserveData) initialize,
    required TResult Function(MarkerId markerId) updateMarker,
    required TResult Function(MarkerId markerId) dismissMarker,
    required TResult Function(
            LatLng userLatLng, bool hideLoader, bool forceRefresh)
        fetchHomeData,
    required TResult Function(Device? device) updateBatteryInfo,
    required TResult Function(bool forceUpdate, bool showLoader)
        getCurrentLocation,
    required TResult Function(Location location) updateUserCurrentLocaton,
    required TResult Function(String address) updateAddress,
    required TResult Function() timeoutError,
  }) {
    return dismissMarker(markerId);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(bool preserveData)? initialize,
    TResult? Function(MarkerId markerId)? updateMarker,
    TResult? Function(MarkerId markerId)? dismissMarker,
    TResult? Function(LatLng userLatLng, bool hideLoader, bool forceRefresh)?
        fetchHomeData,
    TResult? Function(Device? device)? updateBatteryInfo,
    TResult? Function(bool forceUpdate, bool showLoader)? getCurrentLocation,
    TResult? Function(Location location)? updateUserCurrentLocaton,
    TResult? Function(String address)? updateAddress,
    TResult? Function()? timeoutError,
  }) {
    return dismissMarker?.call(markerId);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(bool preserveData)? initialize,
    TResult Function(MarkerId markerId)? updateMarker,
    TResult Function(MarkerId markerId)? dismissMarker,
    TResult Function(LatLng userLatLng, bool hideLoader, bool forceRefresh)?
        fetchHomeData,
    TResult Function(Device? device)? updateBatteryInfo,
    TResult Function(bool forceUpdate, bool showLoader)? getCurrentLocation,
    TResult Function(Location location)? updateUserCurrentLocaton,
    TResult Function(String address)? updateAddress,
    TResult Function()? timeoutError,
    required TResult orElse(),
  }) {
    if (dismissMarker != null) {
      return dismissMarker(markerId);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Initialize value) initialize,
    required TResult Function(_UpdateMarker value) updateMarker,
    required TResult Function(_DismissMarker value) dismissMarker,
    required TResult Function(_FetchHomeData value) fetchHomeData,
    required TResult Function(_UpdateBatteryInfo value) updateBatteryInfo,
    required TResult Function(_GetCurrentLocation value) getCurrentLocation,
    required TResult Function(_UpdateUserCurrentLocaton value)
        updateUserCurrentLocaton,
    required TResult Function(_UpdateAddress value) updateAddress,
    required TResult Function(_TimeoutError value) timeoutError,
  }) {
    return dismissMarker(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Initialize value)? initialize,
    TResult? Function(_UpdateMarker value)? updateMarker,
    TResult? Function(_DismissMarker value)? dismissMarker,
    TResult? Function(_FetchHomeData value)? fetchHomeData,
    TResult? Function(_UpdateBatteryInfo value)? updateBatteryInfo,
    TResult? Function(_GetCurrentLocation value)? getCurrentLocation,
    TResult? Function(_UpdateUserCurrentLocaton value)?
        updateUserCurrentLocaton,
    TResult? Function(_UpdateAddress value)? updateAddress,
    TResult? Function(_TimeoutError value)? timeoutError,
  }) {
    return dismissMarker?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Initialize value)? initialize,
    TResult Function(_UpdateMarker value)? updateMarker,
    TResult Function(_DismissMarker value)? dismissMarker,
    TResult Function(_FetchHomeData value)? fetchHomeData,
    TResult Function(_UpdateBatteryInfo value)? updateBatteryInfo,
    TResult Function(_GetCurrentLocation value)? getCurrentLocation,
    TResult Function(_UpdateUserCurrentLocaton value)? updateUserCurrentLocaton,
    TResult Function(_UpdateAddress value)? updateAddress,
    TResult Function(_TimeoutError value)? timeoutError,
    required TResult orElse(),
  }) {
    if (dismissMarker != null) {
      return dismissMarker(this);
    }
    return orElse();
  }
}

abstract class _DismissMarker implements HomeEvent {
  const factory _DismissMarker(final MarkerId markerId) = _$DismissMarkerImpl;

  MarkerId get markerId;

  /// Create a copy of HomeEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$DismissMarkerImplCopyWith<_$DismissMarkerImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$FetchHomeDataImplCopyWith<$Res> {
  factory _$$FetchHomeDataImplCopyWith(
          _$FetchHomeDataImpl value, $Res Function(_$FetchHomeDataImpl) then) =
      __$$FetchHomeDataImplCopyWithImpl<$Res>;
  @useResult
  $Res call({LatLng userLatLng, bool hideLoader, bool forceRefresh});
}

/// @nodoc
class __$$FetchHomeDataImplCopyWithImpl<$Res>
    extends _$HomeEventCopyWithImpl<$Res, _$FetchHomeDataImpl>
    implements _$$FetchHomeDataImplCopyWith<$Res> {
  __$$FetchHomeDataImplCopyWithImpl(
      _$FetchHomeDataImpl _value, $Res Function(_$FetchHomeDataImpl) _then)
      : super(_value, _then);

  /// Create a copy of HomeEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? userLatLng = null,
    Object? hideLoader = null,
    Object? forceRefresh = null,
  }) {
    return _then(_$FetchHomeDataImpl(
      null == userLatLng
          ? _value.userLatLng
          : userLatLng // ignore: cast_nullable_to_non_nullable
              as LatLng,
      hideLoader: null == hideLoader
          ? _value.hideLoader
          : hideLoader // ignore: cast_nullable_to_non_nullable
              as bool,
      forceRefresh: null == forceRefresh
          ? _value.forceRefresh
          : forceRefresh // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

/// @nodoc

class _$FetchHomeDataImpl implements _FetchHomeData {
  const _$FetchHomeDataImpl(this.userLatLng,
      {this.hideLoader = false, this.forceRefresh = false});

  @override
  final LatLng userLatLng;
  @override
  @JsonKey()
  final bool hideLoader;
  @override
  @JsonKey()
  final bool forceRefresh;

  @override
  String toString() {
    return 'HomeEvent.fetchHomeData(userLatLng: $userLatLng, hideLoader: $hideLoader, forceRefresh: $forceRefresh)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$FetchHomeDataImpl &&
            (identical(other.userLatLng, userLatLng) ||
                other.userLatLng == userLatLng) &&
            (identical(other.hideLoader, hideLoader) ||
                other.hideLoader == hideLoader) &&
            (identical(other.forceRefresh, forceRefresh) ||
                other.forceRefresh == forceRefresh));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, userLatLng, hideLoader, forceRefresh);

  /// Create a copy of HomeEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$FetchHomeDataImplCopyWith<_$FetchHomeDataImpl> get copyWith =>
      __$$FetchHomeDataImplCopyWithImpl<_$FetchHomeDataImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(bool preserveData) initialize,
    required TResult Function(MarkerId markerId) updateMarker,
    required TResult Function(MarkerId markerId) dismissMarker,
    required TResult Function(
            LatLng userLatLng, bool hideLoader, bool forceRefresh)
        fetchHomeData,
    required TResult Function(Device? device) updateBatteryInfo,
    required TResult Function(bool forceUpdate, bool showLoader)
        getCurrentLocation,
    required TResult Function(Location location) updateUserCurrentLocaton,
    required TResult Function(String address) updateAddress,
    required TResult Function() timeoutError,
  }) {
    return fetchHomeData(userLatLng, hideLoader, forceRefresh);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(bool preserveData)? initialize,
    TResult? Function(MarkerId markerId)? updateMarker,
    TResult? Function(MarkerId markerId)? dismissMarker,
    TResult? Function(LatLng userLatLng, bool hideLoader, bool forceRefresh)?
        fetchHomeData,
    TResult? Function(Device? device)? updateBatteryInfo,
    TResult? Function(bool forceUpdate, bool showLoader)? getCurrentLocation,
    TResult? Function(Location location)? updateUserCurrentLocaton,
    TResult? Function(String address)? updateAddress,
    TResult? Function()? timeoutError,
  }) {
    return fetchHomeData?.call(userLatLng, hideLoader, forceRefresh);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(bool preserveData)? initialize,
    TResult Function(MarkerId markerId)? updateMarker,
    TResult Function(MarkerId markerId)? dismissMarker,
    TResult Function(LatLng userLatLng, bool hideLoader, bool forceRefresh)?
        fetchHomeData,
    TResult Function(Device? device)? updateBatteryInfo,
    TResult Function(bool forceUpdate, bool showLoader)? getCurrentLocation,
    TResult Function(Location location)? updateUserCurrentLocaton,
    TResult Function(String address)? updateAddress,
    TResult Function()? timeoutError,
    required TResult orElse(),
  }) {
    if (fetchHomeData != null) {
      return fetchHomeData(userLatLng, hideLoader, forceRefresh);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Initialize value) initialize,
    required TResult Function(_UpdateMarker value) updateMarker,
    required TResult Function(_DismissMarker value) dismissMarker,
    required TResult Function(_FetchHomeData value) fetchHomeData,
    required TResult Function(_UpdateBatteryInfo value) updateBatteryInfo,
    required TResult Function(_GetCurrentLocation value) getCurrentLocation,
    required TResult Function(_UpdateUserCurrentLocaton value)
        updateUserCurrentLocaton,
    required TResult Function(_UpdateAddress value) updateAddress,
    required TResult Function(_TimeoutError value) timeoutError,
  }) {
    return fetchHomeData(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Initialize value)? initialize,
    TResult? Function(_UpdateMarker value)? updateMarker,
    TResult? Function(_DismissMarker value)? dismissMarker,
    TResult? Function(_FetchHomeData value)? fetchHomeData,
    TResult? Function(_UpdateBatteryInfo value)? updateBatteryInfo,
    TResult? Function(_GetCurrentLocation value)? getCurrentLocation,
    TResult? Function(_UpdateUserCurrentLocaton value)?
        updateUserCurrentLocaton,
    TResult? Function(_UpdateAddress value)? updateAddress,
    TResult? Function(_TimeoutError value)? timeoutError,
  }) {
    return fetchHomeData?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Initialize value)? initialize,
    TResult Function(_UpdateMarker value)? updateMarker,
    TResult Function(_DismissMarker value)? dismissMarker,
    TResult Function(_FetchHomeData value)? fetchHomeData,
    TResult Function(_UpdateBatteryInfo value)? updateBatteryInfo,
    TResult Function(_GetCurrentLocation value)? getCurrentLocation,
    TResult Function(_UpdateUserCurrentLocaton value)? updateUserCurrentLocaton,
    TResult Function(_UpdateAddress value)? updateAddress,
    TResult Function(_TimeoutError value)? timeoutError,
    required TResult orElse(),
  }) {
    if (fetchHomeData != null) {
      return fetchHomeData(this);
    }
    return orElse();
  }
}

abstract class _FetchHomeData implements HomeEvent {
  const factory _FetchHomeData(final LatLng userLatLng,
      {final bool hideLoader, final bool forceRefresh}) = _$FetchHomeDataImpl;

  LatLng get userLatLng;
  bool get hideLoader;
  bool get forceRefresh;

  /// Create a copy of HomeEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$FetchHomeDataImplCopyWith<_$FetchHomeDataImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$UpdateBatteryInfoImplCopyWith<$Res> {
  factory _$$UpdateBatteryInfoImplCopyWith(_$UpdateBatteryInfoImpl value,
          $Res Function(_$UpdateBatteryInfoImpl) then) =
      __$$UpdateBatteryInfoImplCopyWithImpl<$Res>;
  @useResult
  $Res call({Device? device});
}

/// @nodoc
class __$$UpdateBatteryInfoImplCopyWithImpl<$Res>
    extends _$HomeEventCopyWithImpl<$Res, _$UpdateBatteryInfoImpl>
    implements _$$UpdateBatteryInfoImplCopyWith<$Res> {
  __$$UpdateBatteryInfoImplCopyWithImpl(_$UpdateBatteryInfoImpl _value,
      $Res Function(_$UpdateBatteryInfoImpl) _then)
      : super(_value, _then);

  /// Create a copy of HomeEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? device = freezed,
  }) {
    return _then(_$UpdateBatteryInfoImpl(
      freezed == device
          ? _value.device
          : device // ignore: cast_nullable_to_non_nullable
              as Device?,
    ));
  }
}

/// @nodoc

class _$UpdateBatteryInfoImpl implements _UpdateBatteryInfo {
  const _$UpdateBatteryInfoImpl(this.device);

  @override
  final Device? device;

  @override
  String toString() {
    return 'HomeEvent.updateBatteryInfo(device: $device)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$UpdateBatteryInfoImpl &&
            (identical(other.device, device) || other.device == device));
  }

  @override
  int get hashCode => Object.hash(runtimeType, device);

  /// Create a copy of HomeEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$UpdateBatteryInfoImplCopyWith<_$UpdateBatteryInfoImpl> get copyWith =>
      __$$UpdateBatteryInfoImplCopyWithImpl<_$UpdateBatteryInfoImpl>(
          this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(bool preserveData) initialize,
    required TResult Function(MarkerId markerId) updateMarker,
    required TResult Function(MarkerId markerId) dismissMarker,
    required TResult Function(
            LatLng userLatLng, bool hideLoader, bool forceRefresh)
        fetchHomeData,
    required TResult Function(Device? device) updateBatteryInfo,
    required TResult Function(bool forceUpdate, bool showLoader)
        getCurrentLocation,
    required TResult Function(Location location) updateUserCurrentLocaton,
    required TResult Function(String address) updateAddress,
    required TResult Function() timeoutError,
  }) {
    return updateBatteryInfo(device);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(bool preserveData)? initialize,
    TResult? Function(MarkerId markerId)? updateMarker,
    TResult? Function(MarkerId markerId)? dismissMarker,
    TResult? Function(LatLng userLatLng, bool hideLoader, bool forceRefresh)?
        fetchHomeData,
    TResult? Function(Device? device)? updateBatteryInfo,
    TResult? Function(bool forceUpdate, bool showLoader)? getCurrentLocation,
    TResult? Function(Location location)? updateUserCurrentLocaton,
    TResult? Function(String address)? updateAddress,
    TResult? Function()? timeoutError,
  }) {
    return updateBatteryInfo?.call(device);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(bool preserveData)? initialize,
    TResult Function(MarkerId markerId)? updateMarker,
    TResult Function(MarkerId markerId)? dismissMarker,
    TResult Function(LatLng userLatLng, bool hideLoader, bool forceRefresh)?
        fetchHomeData,
    TResult Function(Device? device)? updateBatteryInfo,
    TResult Function(bool forceUpdate, bool showLoader)? getCurrentLocation,
    TResult Function(Location location)? updateUserCurrentLocaton,
    TResult Function(String address)? updateAddress,
    TResult Function()? timeoutError,
    required TResult orElse(),
  }) {
    if (updateBatteryInfo != null) {
      return updateBatteryInfo(device);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Initialize value) initialize,
    required TResult Function(_UpdateMarker value) updateMarker,
    required TResult Function(_DismissMarker value) dismissMarker,
    required TResult Function(_FetchHomeData value) fetchHomeData,
    required TResult Function(_UpdateBatteryInfo value) updateBatteryInfo,
    required TResult Function(_GetCurrentLocation value) getCurrentLocation,
    required TResult Function(_UpdateUserCurrentLocaton value)
        updateUserCurrentLocaton,
    required TResult Function(_UpdateAddress value) updateAddress,
    required TResult Function(_TimeoutError value) timeoutError,
  }) {
    return updateBatteryInfo(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Initialize value)? initialize,
    TResult? Function(_UpdateMarker value)? updateMarker,
    TResult? Function(_DismissMarker value)? dismissMarker,
    TResult? Function(_FetchHomeData value)? fetchHomeData,
    TResult? Function(_UpdateBatteryInfo value)? updateBatteryInfo,
    TResult? Function(_GetCurrentLocation value)? getCurrentLocation,
    TResult? Function(_UpdateUserCurrentLocaton value)?
        updateUserCurrentLocaton,
    TResult? Function(_UpdateAddress value)? updateAddress,
    TResult? Function(_TimeoutError value)? timeoutError,
  }) {
    return updateBatteryInfo?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Initialize value)? initialize,
    TResult Function(_UpdateMarker value)? updateMarker,
    TResult Function(_DismissMarker value)? dismissMarker,
    TResult Function(_FetchHomeData value)? fetchHomeData,
    TResult Function(_UpdateBatteryInfo value)? updateBatteryInfo,
    TResult Function(_GetCurrentLocation value)? getCurrentLocation,
    TResult Function(_UpdateUserCurrentLocaton value)? updateUserCurrentLocaton,
    TResult Function(_UpdateAddress value)? updateAddress,
    TResult Function(_TimeoutError value)? timeoutError,
    required TResult orElse(),
  }) {
    if (updateBatteryInfo != null) {
      return updateBatteryInfo(this);
    }
    return orElse();
  }
}

abstract class _UpdateBatteryInfo implements HomeEvent {
  const factory _UpdateBatteryInfo(final Device? device) =
      _$UpdateBatteryInfoImpl;

  Device? get device;

  /// Create a copy of HomeEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$UpdateBatteryInfoImplCopyWith<_$UpdateBatteryInfoImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$GetCurrentLocationImplCopyWith<$Res> {
  factory _$$GetCurrentLocationImplCopyWith(_$GetCurrentLocationImpl value,
          $Res Function(_$GetCurrentLocationImpl) then) =
      __$$GetCurrentLocationImplCopyWithImpl<$Res>;
  @useResult
  $Res call({bool forceUpdate, bool showLoader});
}

/// @nodoc
class __$$GetCurrentLocationImplCopyWithImpl<$Res>
    extends _$HomeEventCopyWithImpl<$Res, _$GetCurrentLocationImpl>
    implements _$$GetCurrentLocationImplCopyWith<$Res> {
  __$$GetCurrentLocationImplCopyWithImpl(_$GetCurrentLocationImpl _value,
      $Res Function(_$GetCurrentLocationImpl) _then)
      : super(_value, _then);

  /// Create a copy of HomeEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? forceUpdate = null,
    Object? showLoader = null,
  }) {
    return _then(_$GetCurrentLocationImpl(
      forceUpdate: null == forceUpdate
          ? _value.forceUpdate
          : forceUpdate // ignore: cast_nullable_to_non_nullable
              as bool,
      showLoader: null == showLoader
          ? _value.showLoader
          : showLoader // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

/// @nodoc

class _$GetCurrentLocationImpl implements _GetCurrentLocation {
  const _$GetCurrentLocationImpl(
      {this.forceUpdate = false, this.showLoader = true});

  @override
  @JsonKey()
  final bool forceUpdate;
  @override
  @JsonKey()
  final bool showLoader;

  @override
  String toString() {
    return 'HomeEvent.getCurrentLocation(forceUpdate: $forceUpdate, showLoader: $showLoader)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$GetCurrentLocationImpl &&
            (identical(other.forceUpdate, forceUpdate) ||
                other.forceUpdate == forceUpdate) &&
            (identical(other.showLoader, showLoader) ||
                other.showLoader == showLoader));
  }

  @override
  int get hashCode => Object.hash(runtimeType, forceUpdate, showLoader);

  /// Create a copy of HomeEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$GetCurrentLocationImplCopyWith<_$GetCurrentLocationImpl> get copyWith =>
      __$$GetCurrentLocationImplCopyWithImpl<_$GetCurrentLocationImpl>(
          this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(bool preserveData) initialize,
    required TResult Function(MarkerId markerId) updateMarker,
    required TResult Function(MarkerId markerId) dismissMarker,
    required TResult Function(
            LatLng userLatLng, bool hideLoader, bool forceRefresh)
        fetchHomeData,
    required TResult Function(Device? device) updateBatteryInfo,
    required TResult Function(bool forceUpdate, bool showLoader)
        getCurrentLocation,
    required TResult Function(Location location) updateUserCurrentLocaton,
    required TResult Function(String address) updateAddress,
    required TResult Function() timeoutError,
  }) {
    return getCurrentLocation(forceUpdate, showLoader);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(bool preserveData)? initialize,
    TResult? Function(MarkerId markerId)? updateMarker,
    TResult? Function(MarkerId markerId)? dismissMarker,
    TResult? Function(LatLng userLatLng, bool hideLoader, bool forceRefresh)?
        fetchHomeData,
    TResult? Function(Device? device)? updateBatteryInfo,
    TResult? Function(bool forceUpdate, bool showLoader)? getCurrentLocation,
    TResult? Function(Location location)? updateUserCurrentLocaton,
    TResult? Function(String address)? updateAddress,
    TResult? Function()? timeoutError,
  }) {
    return getCurrentLocation?.call(forceUpdate, showLoader);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(bool preserveData)? initialize,
    TResult Function(MarkerId markerId)? updateMarker,
    TResult Function(MarkerId markerId)? dismissMarker,
    TResult Function(LatLng userLatLng, bool hideLoader, bool forceRefresh)?
        fetchHomeData,
    TResult Function(Device? device)? updateBatteryInfo,
    TResult Function(bool forceUpdate, bool showLoader)? getCurrentLocation,
    TResult Function(Location location)? updateUserCurrentLocaton,
    TResult Function(String address)? updateAddress,
    TResult Function()? timeoutError,
    required TResult orElse(),
  }) {
    if (getCurrentLocation != null) {
      return getCurrentLocation(forceUpdate, showLoader);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Initialize value) initialize,
    required TResult Function(_UpdateMarker value) updateMarker,
    required TResult Function(_DismissMarker value) dismissMarker,
    required TResult Function(_FetchHomeData value) fetchHomeData,
    required TResult Function(_UpdateBatteryInfo value) updateBatteryInfo,
    required TResult Function(_GetCurrentLocation value) getCurrentLocation,
    required TResult Function(_UpdateUserCurrentLocaton value)
        updateUserCurrentLocaton,
    required TResult Function(_UpdateAddress value) updateAddress,
    required TResult Function(_TimeoutError value) timeoutError,
  }) {
    return getCurrentLocation(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Initialize value)? initialize,
    TResult? Function(_UpdateMarker value)? updateMarker,
    TResult? Function(_DismissMarker value)? dismissMarker,
    TResult? Function(_FetchHomeData value)? fetchHomeData,
    TResult? Function(_UpdateBatteryInfo value)? updateBatteryInfo,
    TResult? Function(_GetCurrentLocation value)? getCurrentLocation,
    TResult? Function(_UpdateUserCurrentLocaton value)?
        updateUserCurrentLocaton,
    TResult? Function(_UpdateAddress value)? updateAddress,
    TResult? Function(_TimeoutError value)? timeoutError,
  }) {
    return getCurrentLocation?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Initialize value)? initialize,
    TResult Function(_UpdateMarker value)? updateMarker,
    TResult Function(_DismissMarker value)? dismissMarker,
    TResult Function(_FetchHomeData value)? fetchHomeData,
    TResult Function(_UpdateBatteryInfo value)? updateBatteryInfo,
    TResult Function(_GetCurrentLocation value)? getCurrentLocation,
    TResult Function(_UpdateUserCurrentLocaton value)? updateUserCurrentLocaton,
    TResult Function(_UpdateAddress value)? updateAddress,
    TResult Function(_TimeoutError value)? timeoutError,
    required TResult orElse(),
  }) {
    if (getCurrentLocation != null) {
      return getCurrentLocation(this);
    }
    return orElse();
  }
}

abstract class _GetCurrentLocation implements HomeEvent {
  const factory _GetCurrentLocation(
      {final bool forceUpdate,
      final bool showLoader}) = _$GetCurrentLocationImpl;

  bool get forceUpdate;
  bool get showLoader;

  /// Create a copy of HomeEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$GetCurrentLocationImplCopyWith<_$GetCurrentLocationImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$UpdateUserCurrentLocatonImplCopyWith<$Res> {
  factory _$$UpdateUserCurrentLocatonImplCopyWith(
          _$UpdateUserCurrentLocatonImpl value,
          $Res Function(_$UpdateUserCurrentLocatonImpl) then) =
      __$$UpdateUserCurrentLocatonImplCopyWithImpl<$Res>;
  @useResult
  $Res call({Location location});

  $LocationCopyWith<$Res> get location;
}

/// @nodoc
class __$$UpdateUserCurrentLocatonImplCopyWithImpl<$Res>
    extends _$HomeEventCopyWithImpl<$Res, _$UpdateUserCurrentLocatonImpl>
    implements _$$UpdateUserCurrentLocatonImplCopyWith<$Res> {
  __$$UpdateUserCurrentLocatonImplCopyWithImpl(
      _$UpdateUserCurrentLocatonImpl _value,
      $Res Function(_$UpdateUserCurrentLocatonImpl) _then)
      : super(_value, _then);

  /// Create a copy of HomeEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? location = null,
  }) {
    return _then(_$UpdateUserCurrentLocatonImpl(
      null == location
          ? _value.location
          : location // ignore: cast_nullable_to_non_nullable
              as Location,
    ));
  }

  /// Create a copy of HomeEvent
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $LocationCopyWith<$Res> get location {
    return $LocationCopyWith<$Res>(_value.location, (value) {
      return _then(_value.copyWith(location: value));
    });
  }
}

/// @nodoc

class _$UpdateUserCurrentLocatonImpl implements _UpdateUserCurrentLocaton {
  const _$UpdateUserCurrentLocatonImpl(this.location);

  @override
  final Location location;

  @override
  String toString() {
    return 'HomeEvent.updateUserCurrentLocaton(location: $location)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$UpdateUserCurrentLocatonImpl &&
            (identical(other.location, location) ||
                other.location == location));
  }

  @override
  int get hashCode => Object.hash(runtimeType, location);

  /// Create a copy of HomeEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$UpdateUserCurrentLocatonImplCopyWith<_$UpdateUserCurrentLocatonImpl>
      get copyWith => __$$UpdateUserCurrentLocatonImplCopyWithImpl<
          _$UpdateUserCurrentLocatonImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(bool preserveData) initialize,
    required TResult Function(MarkerId markerId) updateMarker,
    required TResult Function(MarkerId markerId) dismissMarker,
    required TResult Function(
            LatLng userLatLng, bool hideLoader, bool forceRefresh)
        fetchHomeData,
    required TResult Function(Device? device) updateBatteryInfo,
    required TResult Function(bool forceUpdate, bool showLoader)
        getCurrentLocation,
    required TResult Function(Location location) updateUserCurrentLocaton,
    required TResult Function(String address) updateAddress,
    required TResult Function() timeoutError,
  }) {
    return updateUserCurrentLocaton(location);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(bool preserveData)? initialize,
    TResult? Function(MarkerId markerId)? updateMarker,
    TResult? Function(MarkerId markerId)? dismissMarker,
    TResult? Function(LatLng userLatLng, bool hideLoader, bool forceRefresh)?
        fetchHomeData,
    TResult? Function(Device? device)? updateBatteryInfo,
    TResult? Function(bool forceUpdate, bool showLoader)? getCurrentLocation,
    TResult? Function(Location location)? updateUserCurrentLocaton,
    TResult? Function(String address)? updateAddress,
    TResult? Function()? timeoutError,
  }) {
    return updateUserCurrentLocaton?.call(location);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(bool preserveData)? initialize,
    TResult Function(MarkerId markerId)? updateMarker,
    TResult Function(MarkerId markerId)? dismissMarker,
    TResult Function(LatLng userLatLng, bool hideLoader, bool forceRefresh)?
        fetchHomeData,
    TResult Function(Device? device)? updateBatteryInfo,
    TResult Function(bool forceUpdate, bool showLoader)? getCurrentLocation,
    TResult Function(Location location)? updateUserCurrentLocaton,
    TResult Function(String address)? updateAddress,
    TResult Function()? timeoutError,
    required TResult orElse(),
  }) {
    if (updateUserCurrentLocaton != null) {
      return updateUserCurrentLocaton(location);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Initialize value) initialize,
    required TResult Function(_UpdateMarker value) updateMarker,
    required TResult Function(_DismissMarker value) dismissMarker,
    required TResult Function(_FetchHomeData value) fetchHomeData,
    required TResult Function(_UpdateBatteryInfo value) updateBatteryInfo,
    required TResult Function(_GetCurrentLocation value) getCurrentLocation,
    required TResult Function(_UpdateUserCurrentLocaton value)
        updateUserCurrentLocaton,
    required TResult Function(_UpdateAddress value) updateAddress,
    required TResult Function(_TimeoutError value) timeoutError,
  }) {
    return updateUserCurrentLocaton(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Initialize value)? initialize,
    TResult? Function(_UpdateMarker value)? updateMarker,
    TResult? Function(_DismissMarker value)? dismissMarker,
    TResult? Function(_FetchHomeData value)? fetchHomeData,
    TResult? Function(_UpdateBatteryInfo value)? updateBatteryInfo,
    TResult? Function(_GetCurrentLocation value)? getCurrentLocation,
    TResult? Function(_UpdateUserCurrentLocaton value)?
        updateUserCurrentLocaton,
    TResult? Function(_UpdateAddress value)? updateAddress,
    TResult? Function(_TimeoutError value)? timeoutError,
  }) {
    return updateUserCurrentLocaton?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Initialize value)? initialize,
    TResult Function(_UpdateMarker value)? updateMarker,
    TResult Function(_DismissMarker value)? dismissMarker,
    TResult Function(_FetchHomeData value)? fetchHomeData,
    TResult Function(_UpdateBatteryInfo value)? updateBatteryInfo,
    TResult Function(_GetCurrentLocation value)? getCurrentLocation,
    TResult Function(_UpdateUserCurrentLocaton value)? updateUserCurrentLocaton,
    TResult Function(_UpdateAddress value)? updateAddress,
    TResult Function(_TimeoutError value)? timeoutError,
    required TResult orElse(),
  }) {
    if (updateUserCurrentLocaton != null) {
      return updateUserCurrentLocaton(this);
    }
    return orElse();
  }
}

abstract class _UpdateUserCurrentLocaton implements HomeEvent {
  const factory _UpdateUserCurrentLocaton(final Location location) =
      _$UpdateUserCurrentLocatonImpl;

  Location get location;

  /// Create a copy of HomeEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$UpdateUserCurrentLocatonImplCopyWith<_$UpdateUserCurrentLocatonImpl>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$UpdateAddressImplCopyWith<$Res> {
  factory _$$UpdateAddressImplCopyWith(
          _$UpdateAddressImpl value, $Res Function(_$UpdateAddressImpl) then) =
      __$$UpdateAddressImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String address});
}

/// @nodoc
class __$$UpdateAddressImplCopyWithImpl<$Res>
    extends _$HomeEventCopyWithImpl<$Res, _$UpdateAddressImpl>
    implements _$$UpdateAddressImplCopyWith<$Res> {
  __$$UpdateAddressImplCopyWithImpl(
      _$UpdateAddressImpl _value, $Res Function(_$UpdateAddressImpl) _then)
      : super(_value, _then);

  /// Create a copy of HomeEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? address = null,
  }) {
    return _then(_$UpdateAddressImpl(
      null == address
          ? _value.address
          : address // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class _$UpdateAddressImpl implements _UpdateAddress {
  const _$UpdateAddressImpl(this.address);

  @override
  final String address;

  @override
  String toString() {
    return 'HomeEvent.updateAddress(address: $address)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$UpdateAddressImpl &&
            (identical(other.address, address) || other.address == address));
  }

  @override
  int get hashCode => Object.hash(runtimeType, address);

  /// Create a copy of HomeEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$UpdateAddressImplCopyWith<_$UpdateAddressImpl> get copyWith =>
      __$$UpdateAddressImplCopyWithImpl<_$UpdateAddressImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(bool preserveData) initialize,
    required TResult Function(MarkerId markerId) updateMarker,
    required TResult Function(MarkerId markerId) dismissMarker,
    required TResult Function(
            LatLng userLatLng, bool hideLoader, bool forceRefresh)
        fetchHomeData,
    required TResult Function(Device? device) updateBatteryInfo,
    required TResult Function(bool forceUpdate, bool showLoader)
        getCurrentLocation,
    required TResult Function(Location location) updateUserCurrentLocaton,
    required TResult Function(String address) updateAddress,
    required TResult Function() timeoutError,
  }) {
    return updateAddress(address);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(bool preserveData)? initialize,
    TResult? Function(MarkerId markerId)? updateMarker,
    TResult? Function(MarkerId markerId)? dismissMarker,
    TResult? Function(LatLng userLatLng, bool hideLoader, bool forceRefresh)?
        fetchHomeData,
    TResult? Function(Device? device)? updateBatteryInfo,
    TResult? Function(bool forceUpdate, bool showLoader)? getCurrentLocation,
    TResult? Function(Location location)? updateUserCurrentLocaton,
    TResult? Function(String address)? updateAddress,
    TResult? Function()? timeoutError,
  }) {
    return updateAddress?.call(address);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(bool preserveData)? initialize,
    TResult Function(MarkerId markerId)? updateMarker,
    TResult Function(MarkerId markerId)? dismissMarker,
    TResult Function(LatLng userLatLng, bool hideLoader, bool forceRefresh)?
        fetchHomeData,
    TResult Function(Device? device)? updateBatteryInfo,
    TResult Function(bool forceUpdate, bool showLoader)? getCurrentLocation,
    TResult Function(Location location)? updateUserCurrentLocaton,
    TResult Function(String address)? updateAddress,
    TResult Function()? timeoutError,
    required TResult orElse(),
  }) {
    if (updateAddress != null) {
      return updateAddress(address);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Initialize value) initialize,
    required TResult Function(_UpdateMarker value) updateMarker,
    required TResult Function(_DismissMarker value) dismissMarker,
    required TResult Function(_FetchHomeData value) fetchHomeData,
    required TResult Function(_UpdateBatteryInfo value) updateBatteryInfo,
    required TResult Function(_GetCurrentLocation value) getCurrentLocation,
    required TResult Function(_UpdateUserCurrentLocaton value)
        updateUserCurrentLocaton,
    required TResult Function(_UpdateAddress value) updateAddress,
    required TResult Function(_TimeoutError value) timeoutError,
  }) {
    return updateAddress(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Initialize value)? initialize,
    TResult? Function(_UpdateMarker value)? updateMarker,
    TResult? Function(_DismissMarker value)? dismissMarker,
    TResult? Function(_FetchHomeData value)? fetchHomeData,
    TResult? Function(_UpdateBatteryInfo value)? updateBatteryInfo,
    TResult? Function(_GetCurrentLocation value)? getCurrentLocation,
    TResult? Function(_UpdateUserCurrentLocaton value)?
        updateUserCurrentLocaton,
    TResult? Function(_UpdateAddress value)? updateAddress,
    TResult? Function(_TimeoutError value)? timeoutError,
  }) {
    return updateAddress?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Initialize value)? initialize,
    TResult Function(_UpdateMarker value)? updateMarker,
    TResult Function(_DismissMarker value)? dismissMarker,
    TResult Function(_FetchHomeData value)? fetchHomeData,
    TResult Function(_UpdateBatteryInfo value)? updateBatteryInfo,
    TResult Function(_GetCurrentLocation value)? getCurrentLocation,
    TResult Function(_UpdateUserCurrentLocaton value)? updateUserCurrentLocaton,
    TResult Function(_UpdateAddress value)? updateAddress,
    TResult Function(_TimeoutError value)? timeoutError,
    required TResult orElse(),
  }) {
    if (updateAddress != null) {
      return updateAddress(this);
    }
    return orElse();
  }
}

abstract class _UpdateAddress implements HomeEvent {
  const factory _UpdateAddress(final String address) = _$UpdateAddressImpl;

  String get address;

  /// Create a copy of HomeEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$UpdateAddressImplCopyWith<_$UpdateAddressImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$TimeoutErrorImplCopyWith<$Res> {
  factory _$$TimeoutErrorImplCopyWith(
          _$TimeoutErrorImpl value, $Res Function(_$TimeoutErrorImpl) then) =
      __$$TimeoutErrorImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$TimeoutErrorImplCopyWithImpl<$Res>
    extends _$HomeEventCopyWithImpl<$Res, _$TimeoutErrorImpl>
    implements _$$TimeoutErrorImplCopyWith<$Res> {
  __$$TimeoutErrorImplCopyWithImpl(
      _$TimeoutErrorImpl _value, $Res Function(_$TimeoutErrorImpl) _then)
      : super(_value, _then);

  /// Create a copy of HomeEvent
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$TimeoutErrorImpl implements _TimeoutError {
  const _$TimeoutErrorImpl();

  @override
  String toString() {
    return 'HomeEvent.timeoutError()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$TimeoutErrorImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(bool preserveData) initialize,
    required TResult Function(MarkerId markerId) updateMarker,
    required TResult Function(MarkerId markerId) dismissMarker,
    required TResult Function(
            LatLng userLatLng, bool hideLoader, bool forceRefresh)
        fetchHomeData,
    required TResult Function(Device? device) updateBatteryInfo,
    required TResult Function(bool forceUpdate, bool showLoader)
        getCurrentLocation,
    required TResult Function(Location location) updateUserCurrentLocaton,
    required TResult Function(String address) updateAddress,
    required TResult Function() timeoutError,
  }) {
    return timeoutError();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(bool preserveData)? initialize,
    TResult? Function(MarkerId markerId)? updateMarker,
    TResult? Function(MarkerId markerId)? dismissMarker,
    TResult? Function(LatLng userLatLng, bool hideLoader, bool forceRefresh)?
        fetchHomeData,
    TResult? Function(Device? device)? updateBatteryInfo,
    TResult? Function(bool forceUpdate, bool showLoader)? getCurrentLocation,
    TResult? Function(Location location)? updateUserCurrentLocaton,
    TResult? Function(String address)? updateAddress,
    TResult? Function()? timeoutError,
  }) {
    return timeoutError?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(bool preserveData)? initialize,
    TResult Function(MarkerId markerId)? updateMarker,
    TResult Function(MarkerId markerId)? dismissMarker,
    TResult Function(LatLng userLatLng, bool hideLoader, bool forceRefresh)?
        fetchHomeData,
    TResult Function(Device? device)? updateBatteryInfo,
    TResult Function(bool forceUpdate, bool showLoader)? getCurrentLocation,
    TResult Function(Location location)? updateUserCurrentLocaton,
    TResult Function(String address)? updateAddress,
    TResult Function()? timeoutError,
    required TResult orElse(),
  }) {
    if (timeoutError != null) {
      return timeoutError();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Initialize value) initialize,
    required TResult Function(_UpdateMarker value) updateMarker,
    required TResult Function(_DismissMarker value) dismissMarker,
    required TResult Function(_FetchHomeData value) fetchHomeData,
    required TResult Function(_UpdateBatteryInfo value) updateBatteryInfo,
    required TResult Function(_GetCurrentLocation value) getCurrentLocation,
    required TResult Function(_UpdateUserCurrentLocaton value)
        updateUserCurrentLocaton,
    required TResult Function(_UpdateAddress value) updateAddress,
    required TResult Function(_TimeoutError value) timeoutError,
  }) {
    return timeoutError(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Initialize value)? initialize,
    TResult? Function(_UpdateMarker value)? updateMarker,
    TResult? Function(_DismissMarker value)? dismissMarker,
    TResult? Function(_FetchHomeData value)? fetchHomeData,
    TResult? Function(_UpdateBatteryInfo value)? updateBatteryInfo,
    TResult? Function(_GetCurrentLocation value)? getCurrentLocation,
    TResult? Function(_UpdateUserCurrentLocaton value)?
        updateUserCurrentLocaton,
    TResult? Function(_UpdateAddress value)? updateAddress,
    TResult? Function(_TimeoutError value)? timeoutError,
  }) {
    return timeoutError?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Initialize value)? initialize,
    TResult Function(_UpdateMarker value)? updateMarker,
    TResult Function(_DismissMarker value)? dismissMarker,
    TResult Function(_FetchHomeData value)? fetchHomeData,
    TResult Function(_UpdateBatteryInfo value)? updateBatteryInfo,
    TResult Function(_GetCurrentLocation value)? getCurrentLocation,
    TResult Function(_UpdateUserCurrentLocaton value)? updateUserCurrentLocaton,
    TResult Function(_UpdateAddress value)? updateAddress,
    TResult Function(_TimeoutError value)? timeoutError,
    required TResult orElse(),
  }) {
    if (timeoutError != null) {
      return timeoutError(this);
    }
    return orElse();
  }
}

abstract class _TimeoutError implements HomeEvent {
  const factory _TimeoutError() = _$TimeoutErrorImpl;
}

/// @nodoc
mixin _$HomeState {
  bool get isLoading => throw _privateConstructorUsedError;
  bool get isQrLoading => throw _privateConstructorUsedError;
  bool? get isLocationDenied => throw _privateConstructorUsedError;
  CameraPosition? get initialCameraPosition =>
      throw _privateConstructorUsedError;
  Set<Marker> get markers => throw _privateConstructorUsedError;
  Set<Marker> get userLocationMarker => throw _privateConstructorUsedError;
  MarkerId? get selectedMarkerId => throw _privateConstructorUsedError;
  String get mapStyle => throw _privateConstructorUsedError;
  BitmapDescriptor get defaultIcon => throw _privateConstructorUsedError;
  BitmapDescriptor get highlightedIcon => throw _privateConstructorUsedError;
  HomeData? get homeData => throw _privateConstructorUsedError;
  Device? get deviceInfo => throw _privateConstructorUsedError;
  LatLngBounds? get mapBound => throw _privateConstructorUsedError;
  String? get error => throw _privateConstructorUsedError;
  String? get userLocation => throw _privateConstructorUsedError;
  bool get isProcessingLocation => throw _privateConstructorUsedError;
  bool get isUpdatingHomeData => throw _privateConstructorUsedError;
  bool get isManualLocation => throw _privateConstructorUsedError;

  /// Create a copy of HomeState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $HomeStateCopyWith<HomeState> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $HomeStateCopyWith<$Res> {
  factory $HomeStateCopyWith(HomeState value, $Res Function(HomeState) then) =
      _$HomeStateCopyWithImpl<$Res, HomeState>;
  @useResult
  $Res call(
      {bool isLoading,
      bool isQrLoading,
      bool? isLocationDenied,
      CameraPosition? initialCameraPosition,
      Set<Marker> markers,
      Set<Marker> userLocationMarker,
      MarkerId? selectedMarkerId,
      String mapStyle,
      BitmapDescriptor defaultIcon,
      BitmapDescriptor highlightedIcon,
      HomeData? homeData,
      Device? deviceInfo,
      LatLngBounds? mapBound,
      String? error,
      String? userLocation,
      bool isProcessingLocation,
      bool isUpdatingHomeData,
      bool isManualLocation});
}

/// @nodoc
class _$HomeStateCopyWithImpl<$Res, $Val extends HomeState>
    implements $HomeStateCopyWith<$Res> {
  _$HomeStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of HomeState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? isLoading = null,
    Object? isQrLoading = null,
    Object? isLocationDenied = freezed,
    Object? initialCameraPosition = freezed,
    Object? markers = null,
    Object? userLocationMarker = null,
    Object? selectedMarkerId = freezed,
    Object? mapStyle = null,
    Object? defaultIcon = null,
    Object? highlightedIcon = null,
    Object? homeData = freezed,
    Object? deviceInfo = freezed,
    Object? mapBound = freezed,
    Object? error = freezed,
    Object? userLocation = freezed,
    Object? isProcessingLocation = null,
    Object? isUpdatingHomeData = null,
    Object? isManualLocation = null,
  }) {
    return _then(_value.copyWith(
      isLoading: null == isLoading
          ? _value.isLoading
          : isLoading // ignore: cast_nullable_to_non_nullable
              as bool,
      isQrLoading: null == isQrLoading
          ? _value.isQrLoading
          : isQrLoading // ignore: cast_nullable_to_non_nullable
              as bool,
      isLocationDenied: freezed == isLocationDenied
          ? _value.isLocationDenied
          : isLocationDenied // ignore: cast_nullable_to_non_nullable
              as bool?,
      initialCameraPosition: freezed == initialCameraPosition
          ? _value.initialCameraPosition
          : initialCameraPosition // ignore: cast_nullable_to_non_nullable
              as CameraPosition?,
      markers: null == markers
          ? _value.markers
          : markers // ignore: cast_nullable_to_non_nullable
              as Set<Marker>,
      userLocationMarker: null == userLocationMarker
          ? _value.userLocationMarker
          : userLocationMarker // ignore: cast_nullable_to_non_nullable
              as Set<Marker>,
      selectedMarkerId: freezed == selectedMarkerId
          ? _value.selectedMarkerId
          : selectedMarkerId // ignore: cast_nullable_to_non_nullable
              as MarkerId?,
      mapStyle: null == mapStyle
          ? _value.mapStyle
          : mapStyle // ignore: cast_nullable_to_non_nullable
              as String,
      defaultIcon: null == defaultIcon
          ? _value.defaultIcon
          : defaultIcon // ignore: cast_nullable_to_non_nullable
              as BitmapDescriptor,
      highlightedIcon: null == highlightedIcon
          ? _value.highlightedIcon
          : highlightedIcon // ignore: cast_nullable_to_non_nullable
              as BitmapDescriptor,
      homeData: freezed == homeData
          ? _value.homeData
          : homeData // ignore: cast_nullable_to_non_nullable
              as HomeData?,
      deviceInfo: freezed == deviceInfo
          ? _value.deviceInfo
          : deviceInfo // ignore: cast_nullable_to_non_nullable
              as Device?,
      mapBound: freezed == mapBound
          ? _value.mapBound
          : mapBound // ignore: cast_nullable_to_non_nullable
              as LatLngBounds?,
      error: freezed == error
          ? _value.error
          : error // ignore: cast_nullable_to_non_nullable
              as String?,
      userLocation: freezed == userLocation
          ? _value.userLocation
          : userLocation // ignore: cast_nullable_to_non_nullable
              as String?,
      isProcessingLocation: null == isProcessingLocation
          ? _value.isProcessingLocation
          : isProcessingLocation // ignore: cast_nullable_to_non_nullable
              as bool,
      isUpdatingHomeData: null == isUpdatingHomeData
          ? _value.isUpdatingHomeData
          : isUpdatingHomeData // ignore: cast_nullable_to_non_nullable
              as bool,
      isManualLocation: null == isManualLocation
          ? _value.isManualLocation
          : isManualLocation // ignore: cast_nullable_to_non_nullable
              as bool,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$HomeStateImplCopyWith<$Res>
    implements $HomeStateCopyWith<$Res> {
  factory _$$HomeStateImplCopyWith(
          _$HomeStateImpl value, $Res Function(_$HomeStateImpl) then) =
      __$$HomeStateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {bool isLoading,
      bool isQrLoading,
      bool? isLocationDenied,
      CameraPosition? initialCameraPosition,
      Set<Marker> markers,
      Set<Marker> userLocationMarker,
      MarkerId? selectedMarkerId,
      String mapStyle,
      BitmapDescriptor defaultIcon,
      BitmapDescriptor highlightedIcon,
      HomeData? homeData,
      Device? deviceInfo,
      LatLngBounds? mapBound,
      String? error,
      String? userLocation,
      bool isProcessingLocation,
      bool isUpdatingHomeData,
      bool isManualLocation});
}

/// @nodoc
class __$$HomeStateImplCopyWithImpl<$Res>
    extends _$HomeStateCopyWithImpl<$Res, _$HomeStateImpl>
    implements _$$HomeStateImplCopyWith<$Res> {
  __$$HomeStateImplCopyWithImpl(
      _$HomeStateImpl _value, $Res Function(_$HomeStateImpl) _then)
      : super(_value, _then);

  /// Create a copy of HomeState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? isLoading = null,
    Object? isQrLoading = null,
    Object? isLocationDenied = freezed,
    Object? initialCameraPosition = freezed,
    Object? markers = null,
    Object? userLocationMarker = null,
    Object? selectedMarkerId = freezed,
    Object? mapStyle = null,
    Object? defaultIcon = null,
    Object? highlightedIcon = null,
    Object? homeData = freezed,
    Object? deviceInfo = freezed,
    Object? mapBound = freezed,
    Object? error = freezed,
    Object? userLocation = freezed,
    Object? isProcessingLocation = null,
    Object? isUpdatingHomeData = null,
    Object? isManualLocation = null,
  }) {
    return _then(_$HomeStateImpl(
      isLoading: null == isLoading
          ? _value.isLoading
          : isLoading // ignore: cast_nullable_to_non_nullable
              as bool,
      isQrLoading: null == isQrLoading
          ? _value.isQrLoading
          : isQrLoading // ignore: cast_nullable_to_non_nullable
              as bool,
      isLocationDenied: freezed == isLocationDenied
          ? _value.isLocationDenied
          : isLocationDenied // ignore: cast_nullable_to_non_nullable
              as bool?,
      initialCameraPosition: freezed == initialCameraPosition
          ? _value.initialCameraPosition
          : initialCameraPosition // ignore: cast_nullable_to_non_nullable
              as CameraPosition?,
      markers: null == markers
          ? _value._markers
          : markers // ignore: cast_nullable_to_non_nullable
              as Set<Marker>,
      userLocationMarker: null == userLocationMarker
          ? _value._userLocationMarker
          : userLocationMarker // ignore: cast_nullable_to_non_nullable
              as Set<Marker>,
      selectedMarkerId: freezed == selectedMarkerId
          ? _value.selectedMarkerId
          : selectedMarkerId // ignore: cast_nullable_to_non_nullable
              as MarkerId?,
      mapStyle: null == mapStyle
          ? _value.mapStyle
          : mapStyle // ignore: cast_nullable_to_non_nullable
              as String,
      defaultIcon: null == defaultIcon
          ? _value.defaultIcon
          : defaultIcon // ignore: cast_nullable_to_non_nullable
              as BitmapDescriptor,
      highlightedIcon: null == highlightedIcon
          ? _value.highlightedIcon
          : highlightedIcon // ignore: cast_nullable_to_non_nullable
              as BitmapDescriptor,
      homeData: freezed == homeData
          ? _value.homeData
          : homeData // ignore: cast_nullable_to_non_nullable
              as HomeData?,
      deviceInfo: freezed == deviceInfo
          ? _value.deviceInfo
          : deviceInfo // ignore: cast_nullable_to_non_nullable
              as Device?,
      mapBound: freezed == mapBound
          ? _value.mapBound
          : mapBound // ignore: cast_nullable_to_non_nullable
              as LatLngBounds?,
      error: freezed == error
          ? _value.error
          : error // ignore: cast_nullable_to_non_nullable
              as String?,
      userLocation: freezed == userLocation
          ? _value.userLocation
          : userLocation // ignore: cast_nullable_to_non_nullable
              as String?,
      isProcessingLocation: null == isProcessingLocation
          ? _value.isProcessingLocation
          : isProcessingLocation // ignore: cast_nullable_to_non_nullable
              as bool,
      isUpdatingHomeData: null == isUpdatingHomeData
          ? _value.isUpdatingHomeData
          : isUpdatingHomeData // ignore: cast_nullable_to_non_nullable
              as bool,
      isManualLocation: null == isManualLocation
          ? _value.isManualLocation
          : isManualLocation // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

/// @nodoc

class _$HomeStateImpl implements _HomeState {
  const _$HomeStateImpl(
      {this.isLoading = true,
      this.isQrLoading = false,
      this.isLocationDenied,
      required this.initialCameraPosition,
      required final Set<Marker> markers,
      required final Set<Marker> userLocationMarker,
      required this.selectedMarkerId,
      required this.mapStyle,
      required this.defaultIcon,
      required this.highlightedIcon,
      this.homeData,
      this.deviceInfo,
      this.mapBound,
      this.error,
      this.userLocation,
      this.isProcessingLocation = false,
      this.isUpdatingHomeData = false,
      this.isManualLocation = false})
      : _markers = markers,
        _userLocationMarker = userLocationMarker;

  @override
  @JsonKey()
  final bool isLoading;
  @override
  @JsonKey()
  final bool isQrLoading;
  @override
  final bool? isLocationDenied;
  @override
  final CameraPosition? initialCameraPosition;
  final Set<Marker> _markers;
  @override
  Set<Marker> get markers {
    if (_markers is EqualUnmodifiableSetView) return _markers;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableSetView(_markers);
  }

  final Set<Marker> _userLocationMarker;
  @override
  Set<Marker> get userLocationMarker {
    if (_userLocationMarker is EqualUnmodifiableSetView)
      return _userLocationMarker;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableSetView(_userLocationMarker);
  }

  @override
  final MarkerId? selectedMarkerId;
  @override
  final String mapStyle;
  @override
  final BitmapDescriptor defaultIcon;
  @override
  final BitmapDescriptor highlightedIcon;
  @override
  final HomeData? homeData;
  @override
  final Device? deviceInfo;
  @override
  final LatLngBounds? mapBound;
  @override
  final String? error;
  @override
  final String? userLocation;
  @override
  @JsonKey()
  final bool isProcessingLocation;
  @override
  @JsonKey()
  final bool isUpdatingHomeData;
  @override
  @JsonKey()
  final bool isManualLocation;

  @override
  String toString() {
    return 'HomeState(isLoading: $isLoading, isQrLoading: $isQrLoading, isLocationDenied: $isLocationDenied, initialCameraPosition: $initialCameraPosition, markers: $markers, userLocationMarker: $userLocationMarker, selectedMarkerId: $selectedMarkerId, mapStyle: $mapStyle, defaultIcon: $defaultIcon, highlightedIcon: $highlightedIcon, homeData: $homeData, deviceInfo: $deviceInfo, mapBound: $mapBound, error: $error, userLocation: $userLocation, isProcessingLocation: $isProcessingLocation, isUpdatingHomeData: $isUpdatingHomeData, isManualLocation: $isManualLocation)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$HomeStateImpl &&
            (identical(other.isLoading, isLoading) ||
                other.isLoading == isLoading) &&
            (identical(other.isQrLoading, isQrLoading) ||
                other.isQrLoading == isQrLoading) &&
            (identical(other.isLocationDenied, isLocationDenied) ||
                other.isLocationDenied == isLocationDenied) &&
            (identical(other.initialCameraPosition, initialCameraPosition) ||
                other.initialCameraPosition == initialCameraPosition) &&
            const DeepCollectionEquality().equals(other._markers, _markers) &&
            const DeepCollectionEquality()
                .equals(other._userLocationMarker, _userLocationMarker) &&
            (identical(other.selectedMarkerId, selectedMarkerId) ||
                other.selectedMarkerId == selectedMarkerId) &&
            (identical(other.mapStyle, mapStyle) ||
                other.mapStyle == mapStyle) &&
            (identical(other.defaultIcon, defaultIcon) ||
                other.defaultIcon == defaultIcon) &&
            (identical(other.highlightedIcon, highlightedIcon) ||
                other.highlightedIcon == highlightedIcon) &&
            (identical(other.homeData, homeData) ||
                other.homeData == homeData) &&
            (identical(other.deviceInfo, deviceInfo) ||
                other.deviceInfo == deviceInfo) &&
            (identical(other.mapBound, mapBound) ||
                other.mapBound == mapBound) &&
            (identical(other.error, error) || other.error == error) &&
            (identical(other.userLocation, userLocation) ||
                other.userLocation == userLocation) &&
            (identical(other.isProcessingLocation, isProcessingLocation) ||
                other.isProcessingLocation == isProcessingLocation) &&
            (identical(other.isUpdatingHomeData, isUpdatingHomeData) ||
                other.isUpdatingHomeData == isUpdatingHomeData) &&
            (identical(other.isManualLocation, isManualLocation) ||
                other.isManualLocation == isManualLocation));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      isLoading,
      isQrLoading,
      isLocationDenied,
      initialCameraPosition,
      const DeepCollectionEquality().hash(_markers),
      const DeepCollectionEquality().hash(_userLocationMarker),
      selectedMarkerId,
      mapStyle,
      defaultIcon,
      highlightedIcon,
      homeData,
      deviceInfo,
      mapBound,
      error,
      userLocation,
      isProcessingLocation,
      isUpdatingHomeData,
      isManualLocation);

  /// Create a copy of HomeState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$HomeStateImplCopyWith<_$HomeStateImpl> get copyWith =>
      __$$HomeStateImplCopyWithImpl<_$HomeStateImpl>(this, _$identity);
}

abstract class _HomeState implements HomeState {
  const factory _HomeState(
      {final bool isLoading,
      final bool isQrLoading,
      final bool? isLocationDenied,
      required final CameraPosition? initialCameraPosition,
      required final Set<Marker> markers,
      required final Set<Marker> userLocationMarker,
      required final MarkerId? selectedMarkerId,
      required final String mapStyle,
      required final BitmapDescriptor defaultIcon,
      required final BitmapDescriptor highlightedIcon,
      final HomeData? homeData,
      final Device? deviceInfo,
      final LatLngBounds? mapBound,
      final String? error,
      final String? userLocation,
      final bool isProcessingLocation,
      final bool isUpdatingHomeData,
      final bool isManualLocation}) = _$HomeStateImpl;

  @override
  bool get isLoading;
  @override
  bool get isQrLoading;
  @override
  bool? get isLocationDenied;
  @override
  CameraPosition? get initialCameraPosition;
  @override
  Set<Marker> get markers;
  @override
  Set<Marker> get userLocationMarker;
  @override
  MarkerId? get selectedMarkerId;
  @override
  String get mapStyle;
  @override
  BitmapDescriptor get defaultIcon;
  @override
  BitmapDescriptor get highlightedIcon;
  @override
  HomeData? get homeData;
  @override
  Device? get deviceInfo;
  @override
  LatLngBounds? get mapBound;
  @override
  String? get error;
  @override
  String? get userLocation;
  @override
  bool get isProcessingLocation;
  @override
  bool get isUpdatingHomeData;
  @override
  bool get isManualLocation;

  /// Create a copy of HomeState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$HomeStateImplCopyWith<_$HomeStateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
