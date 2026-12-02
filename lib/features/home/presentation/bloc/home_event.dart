part of 'home_bloc.dart';

@freezed
class HomeEvent with _$HomeEvent {
  const factory HomeEvent.initialize({
    @Default(false) bool preserveData,
  }) = _Initialize;
  const factory HomeEvent.updateMarker(MarkerId markerId) = _UpdateMarker;
  const factory HomeEvent.dismissMarker(MarkerId markerId) = _DismissMarker;
  const factory HomeEvent.fetchHomeData(
    LatLng userLatLng, {
    @Default(false) bool hideLoader,
    @Default(false) bool forceRefresh,
  }) = _FetchHomeData;
  const factory HomeEvent.updateBatteryInfo(Device? device) =
      _UpdateBatteryInfo;
  const factory HomeEvent.getCurrentLocation({
    @Default(false) bool forceUpdate,
    @Default(true) bool showLoader,
  }) = _GetCurrentLocation;
  const factory HomeEvent.updateUserCurrentLocaton(Location location) =
      _UpdateUserCurrentLocaton;
  const factory HomeEvent.updateAddress(String address) = _UpdateAddress;
  const factory HomeEvent.timeoutError() = _TimeoutError;
}

