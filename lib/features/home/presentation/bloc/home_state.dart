part of 'home_bloc.dart';

@freezed
class HomeState with _$HomeState {
  const factory HomeState({
    @Default(true) bool isLoading,
    @Default(false) bool isQrLoading,
    bool? isLocationDenied,
    required CameraPosition? initialCameraPosition,
    required Set<Marker> markers,
    required Set<Marker> userLocationMarker,
    required MarkerId? selectedMarkerId,
    required String mapStyle,
    required BitmapDescriptor defaultIcon,
    required BitmapDescriptor highlightedIcon,
    HomeData? homeData,
    Device? deviceInfo,
    LatLngBounds? mapBound,
    String? error,
    String? userLocation,
    @Default(false) bool isProcessingLocation,
    @Default(false) bool isUpdatingHomeData,
    @Default(false) bool isManualLocation,
  }) = _HomeState;
}
