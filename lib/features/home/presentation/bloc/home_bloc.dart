// lib/features/home/presentation/bloc/home_bloc.dart
import 'dart:async';
import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:geolocator/geolocator.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:ichargeon/core/constant/api_config.dart';
import 'package:ichargeon/core/constant/app_assets.dart';
import 'package:ichargeon/core/theme/app_colors.dart';

import 'package:ichargeon/features/home/domain/repositories/home_repository.dart';
import 'package:ichargeon/features/home/data/models/home/home_model.dart';
import 'package:ichargeon/core/utils/services/location_services.dart';
import 'package:ichargeon/core/utils/local_storage/global_local_storage.dart';
import 'package:ichargeon/core/utils/local_storage/keys.dart';
import 'package:ichargeon/core/utils/app_utils/app_logger.dart';
import 'package:ichargeon/core/utils/services/payment_services.dart';
import 'package:ichargeon/core/domain/services/user_role_manager.dart';
import 'package:ichargeon/core/domain/entities/user_role.dart';
import 'package:ichargeon/features/authentication/data/model/user/user_model.dart';
import 'package:ichargeon/features/home/presentation/widgets/bitmap_descriptor.dart';
import 'package:ichargeon/features/search/data/models/place_model.dart';

part 'home_event.dart';
part 'home_state.dart';
part 'home_bloc.freezed.dart';

class HomeBloc extends Bloc<HomeEvent, HomeState> {
  final HomeRepository homeRepository;

  // internal
  final String userLocationKey = 'user_location';
  Set<Marker> markers = {};
  LatLng? userLatLong;
  bool _isGettingLocation = false;
  // Set by HomeScreen once it is actually on screen (IndexedStack builds it
  // even while another tab is showing).
  bool homeVisible = false;
  bool appResumed = true;
  bool get isHomeActive =>
      homeVisible && appResumed && !AppPaymentServices.isPaymentInProgress;
  static const int _maxRetries = 2;
  int _currentRetryAttempt = 0;

  BitmapDescriptor? _cachedUserIcon;
  String? _cachedAvatarUrl;
  Future<BitmapDescriptor>? _userIconFuture;
  LatLng? _inFlightLatLng;
  LatLng? _lastFetchedLatLng;
  DateTime? _lastFetchedAt;
  // True when the last successful fetch used the quick last-known position.
  bool _lastFetchWasQuick = false;

  HomeBloc({required this.homeRepository})
      : super(HomeState(
          isLoading: true,
          initialCameraPosition: null,
          markers: {},
          userLocationMarker: {},
          selectedMarkerId: null,
          deviceInfo: null,
          mapStyle: "",
          defaultIcon: BitmapDescriptor.defaultMarker,
          highlightedIcon: BitmapDescriptor.defaultMarker,
        )) {
    // Run events concurrently: a slow GPS fix must not block the home API
    // fetch (events are otherwise processed strictly one at a time).
    on<HomeEvent>(_handleEvent, transformer: _concurrent());
  }

  static EventTransformer<E> _concurrent<E>() {
    return (events, mapper) {
      return Stream<E>.multi((out) {
        var active = 0;
        var inputDone = false;
        void maybeClose() {
          if (inputDone && active == 0) out.closeSync();
        }

        final inSub = events.listen((e) {
          active++;
          mapper(e).listen(
            out.addSync,
            onError: out.addErrorSync,
            onDone: () {
              active--;
              maybeClose();
            },
          );
        }, onDone: () {
          inputDone = true;
          maybeClose();
        });
        out.onCancel = () {
          inSub.cancel();
        };
      });
    };
  }

  Future<void> _handleEvent(HomeEvent event, Emitter<HomeState> emit) async {
    {
      await event.when(
        initialize: (preserveData) async =>
            await _handleInitialize(emit, preserveData: preserveData),
        updateMarker: (markerId) async => _handleUpdateMarker(markerId, emit),
        dismissMarker: (markerId) async => _handleDismissMarker(markerId, emit),
        fetchHomeData: (userLatLng, hideLoader, forceRefresh) async =>
            await _handleFetchHomeData(
                userLatLng, hideLoader, forceRefresh, emit),
        updateBatteryInfo: (device) async =>
            _handleUpdateBatteryInfo(device, emit),
        getCurrentLocation: (forceUpdate, showLoader) async =>
            await _handleGetCurrentLocation(forceUpdate, showLoader, emit),
        updateUserCurrentLocaton: (location) async =>
            await _handleUpdateUserCurrentLocation(location, emit),
        updateAddress: (address) async => _handleUpdateAddress(address, emit),
        timeoutError: () async => _handleTimeoutError(emit),
      );
    }
  }

  Future<void> _handleInitialize(
    Emitter<HomeState> emit, {
    bool preserveData = false,
  }) async {
    try {
      if (preserveData) {
        emit(state.copyWith(
          isLoading: state.homeData == null,
          error: null,
        ));
      } else {
        emit(state.copyWith(
          isLoading: true,
          error: null,
          homeData: null,
          initialCameraPosition: null,
          markers: {},
          userLocationMarker: {},
          mapStyle: "",
        ));
      }

      final futures = <Future<dynamic>>[
        rootBundle.loadString("assets/style/map_style.json"),
        _getCustomMarker(AppSvgs.mapMarker, size: 20),
        _getCustomMarker(AppSvgs.markerEnbled, size: 50),
        _getUserMarkerIcon().catchError((_) =>
            BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueAzure)),
      ];

      final results = await Future.wait(futures, eagerError: true);

      final mapStyle = results[0] as String;
      final defaultIcon = results[1] as BitmapDescriptor;
      final highlightedIcon = results[2] as BitmapDescriptor;

      emit(state.copyWith(
        mapStyle: mapStyle,
        defaultIcon: defaultIcon,
        highlightedIcon: highlightedIcon,
        isLoading: true,
        error: null,
      ));
      _currentRetryAttempt = 0;
    } catch (e, st) {
      AppLogger.logError("Error in initialize: $e\n$st");
      if (!emit.isDone) {
        emit(state.copyWith(
          isLoading: false,
          error: "Failed to initialize. Please restart the app.",
        ));
      }
    }
  }

  void _handleUpdateMarker(MarkerId markerId, Emitter<HomeState> emit) {
    LatLng? markerPosition;
    final updatedMarkers = state.markers.map((marker) {
      if (marker.markerId == markerId) {
        markerPosition = marker.position;
        return marker.copyWith(iconParam: state.highlightedIcon);
      }
      return marker.copyWith(iconParam: state.defaultIcon);
    }).toSet();

    markers = updatedMarkers;
    emit(state.copyWith(
      markers: updatedMarkers,
      selectedMarkerId: markerId,
      initialCameraPosition: markerPosition != null
          ? CameraPosition(target: markerPosition!, zoom: 17)
          : state.initialCameraPosition,
    ));
  }

  void _handleDismissMarker(MarkerId markerId, Emitter<HomeState> emit) {
    final updatedMarkers = state.markers.map((marker) {
      return marker.markerId == markerId
          ? marker.copyWith(iconParam: state.defaultIcon)
          : marker;
    }).toSet();
    markers = updatedMarkers;
    emit(state.copyWith(
      markers: updatedMarkers,
      selectedMarkerId: null,
      deviceInfo: null,
    ));
  }

  Future<void> _handleFetchHomeData(
    LatLng userLatLng,
    bool hideLoader,
    bool forceRefresh,
    Emitter<HomeState> emit,
  ) async {
    if (!isHomeActive) {
      AppLogger.logInfo("Home not active. Skipping fetchHomeData.");
      return;
    }
    try {
      final inFlight = _inFlightLatLng;
      if (inFlight != null &&
          Geolocator.distanceBetween(inFlight.latitude, inFlight.longitude,
                  userLatLng.latitude, userLatLng.longitude) <
              100) {
        AppLogger.logInfo("fetchHomeData already in flight. Skipping.");
        return;
      }

      // Skip a repeat fetch for (almost) the same spot right after a success,
      // e.g. last-known position followed by the precise GPS fix.
      final lastAt = _lastFetchedAt;
      final lastLatLng = _lastFetchedLatLng;
      // Explicit refreshes (forceRefresh) are only skipped when the previous
      // fetch was the quick last-known one, so they never return stale data.
      if ((!forceRefresh || _lastFetchWasQuick) &&
          state.homeData != null &&
          lastAt != null &&
          lastLatLng != null &&
          DateTime.now().difference(lastAt) < const Duration(seconds: 5) &&
          Geolocator.distanceBetween(lastLatLng.latitude, lastLatLng.longitude,
                  userLatLng.latitude, userLatLng.longitude) <
              100) {
        AppLogger.logInfo("fetchHomeData fetched moments ago. Skipping.");
        return;
      }
      _inFlightLatLng = userLatLng;

      final showLoader = state.homeData == null;
      if (!emit.isDone) {
        emit(state.copyWith(isLoading: showLoader, error: null));
      }

      final apiFuture = homeRepository.fetchHomeData(userLatLng);
      final updateLocFuture = _updateUserLocation(userLatLng, emit);

      final result = await apiFuture;
      _inFlightLatLng = null;

      await result.fold((error) async {
        final isAuthError =
            error.contains("Error: 401") || error.contains("Error: 403");
        if (!isAuthError &&
            _currentRetryAttempt < _maxRetries &&
            isHomeActive) {
          _currentRetryAttempt++;
          AppLogger.logInfo(
              "Retrying fetchHomeData... Attempt $_currentRetryAttempt");
          if (!emit.isDone) {
            emit(state.copyWith(isLoading: true, error: null));
          }
          await Future.delayed(
              Duration(seconds: _getRetryDelay(_currentRetryAttempt)));
          if (isHomeActive) {
            add(HomeEvent.fetchHomeData(userLatLng,
                hideLoader: hideLoader, forceRefresh: forceRefresh));
          }
        } else {
          _currentRetryAttempt = 0;
          if (!emit.isDone) {
            emit(state.copyWith(
              isLoading: false,
              error: isAuthError ? null : error,
            ));
          }
        }
      }, (homeData) async {
        if (emit.isDone) return;
        _currentRetryAttempt = 0;
        _lastFetchedLatLng = userLatLng;
        _lastFetchedAt = DateTime.now();
        _lastFetchWasQuick = !forceRefresh;

        UserRoleManager.instance.updateUserRole(
            homeData.userStatus?.isCorporate == true
                ? UserRole.corporate
                : UserRole.individual);

        // build markers
        final deviceMarkers = homeData.devices.map((device) {
          final id = MarkerId('battery_${device.id}');
          final isSelected = id == state.selectedMarkerId;
          return Marker(
            markerId: id,
            position: LatLng(
              double.tryParse(device.location?.latitude ?? "0") ?? 0,
              double.tryParse(device.location?.longitude ?? "0") ?? 0,
            ),
            icon: isSelected ? state.highlightedIcon : state.defaultIcon,
            onTap: () {
              add(HomeEvent.updateMarker(id));
              add(HomeEvent.updateBatteryInfo(device));
            },
          );
        }).toSet();

        // Update deviceInfo if it's currently selected to keep it fresh
        Device? currentSelectedDevice;
        if (state.selectedMarkerId != null) {
          for (var device in homeData.devices) {
            if (MarkerId('battery_${device.id}') == state.selectedMarkerId) {
              currentSelectedDevice = device;
              break;
            }
          }
        }

        markers = deviceMarkers;

        if (!emit.isDone) {
          emit(state.copyWith(
            markers: markers,
            homeData: homeData,
            isLoading: false,
            isQrLoading: false,
            error: null,
            mapBound: null,
            deviceInfo: currentSelectedDevice,
            selectedMarkerId:
                currentSelectedDevice != null ? state.selectedMarkerId : null,
          ));
        }
      });
      await updateLocFuture;
    } catch (e, st) {
      _inFlightLatLng = null;
      AppLogger.logError("Error in fetchHomeData: $e\n$st");
      if (!emit.isDone) {
        emit(state.copyWith(
            isLoading: false,
            error:
                "Oops! We couldn't load the charging stations. Please check your connection and try again."));
      }
    }
  }

  void _handleUpdateBatteryInfo(dynamic device, Emitter<HomeState> emit) {
    emit(state.copyWith(deviceInfo: device));
    if (device == null) {
      final updatedMarkers = state.markers
          .map((marker) => marker.copyWith(iconParam: state.defaultIcon))
          .toSet();
      emit(state.copyWith(markers: updatedMarkers, selectedMarkerId: null));
    }
  }

  Future<void> _handleGetCurrentLocation(
      bool forceUpdate, bool showLoader, Emitter<HomeState> emit) async {
    if (_isGettingLocation) {
      AppLogger.logInfo("Location request already in progress. Skipping...");
      return;
    }

    // Only skip passive refreshes while Home is hidden (it refetches itself
    // when shown again). Explicit/forced requests must still update location.
    if (!forceUpdate && !homeVisible) {
      AppLogger.logInfo("Home hidden. Skipping passive getCurrentLocation.");
      return;
    }

    if (state.isManualLocation && !forceUpdate) {
      AppLogger.logInfo("Manual location active. Skipping auto-refresh.");
      return;
    }

    _isGettingLocation = true;

    emit(state.copyWith(
      error: null,
      isLoading: state.homeData == null,
    ));
    if (state.homeData == null) {
      try {
        final lastKnown = await Geolocator.getLastKnownPosition();
        if (lastKnown != null) {
          final quickLatLng = LatLng(lastKnown.latitude, lastKnown.longitude);
          userLatLong = quickLatLng;
          _updateUserLocation(quickLatLng, emit);
          add(HomeEvent.fetchHomeData(quickLatLng,
              hideLoader: state.homeData != null, forceRefresh: false));
        }
      } catch (e) {
        AppLogger.logWarning("Fast last-known location fetch failed: $e");
      }
    }

    try {
      final position = await LocationService.fetchLocation();
      if (position != null) {
        final latLng = LatLng(position.latitude, position.longitude);
        userLatLong = latLng;

        _updateUserLocation(latLng, emit);
        updateHomeApi(latLng,
            forceRefresh: forceUpdate, showLoader: showLoader);
      } else {
        AppLogger.logWarning("Location fetch returned null");
        final servicesOff = !await Geolocator.isLocationServiceEnabled();
        if (state.homeData != null) {
          // Home already loaded (e.g. user turned location off afterwards):
          // keep showing it, no loader/error/retry loop.
          if (!emit.isDone) emit(state.copyWith(isLoading: false));
        } else if (!servicesOff && _currentRetryAttempt < _maxRetries) {
          _currentRetryAttempt++;
          AppLogger.logInfo(
              "Retrying getCurrentLocation... Attempt $_currentRetryAttempt");
          if (!emit.isDone) {
            emit(state.copyWith(isLoading: true, error: null));
          }
          await Future.delayed(
              Duration(seconds: _getRetryDelay(_currentRetryAttempt)));
          add(HomeEvent.getCurrentLocation(
              forceUpdate: true, showLoader: showLoader));
        } else {
          _currentRetryAttempt = 0;
          if (LocationService.instance.hasNavigatedToLocationSettings) {
            AppLogger.logInfo(
                "User navigated to settings - keeping loading state");
          } else if (!emit.isDone) {
            emit(state.copyWith(
              isLoading: false,
              error:
                  "We couldn't find your location. Please make sure location services are enabled and try again.",
            ));
          }
        }
      }
    } catch (e, st) {
      AppLogger.logError("Error fetching location: $e\n$st");
      if (state.homeData != null) {
        if (!emit.isDone) emit(state.copyWith(isLoading: false));
      } else if (_currentRetryAttempt < _maxRetries) {
        _currentRetryAttempt++;
        AppLogger.logInfo(
            "Retrying getCurrentLocation due to error... Attempt $_currentRetryAttempt");
        if (!emit.isDone) {
          emit(state.copyWith(isLoading: true, error: null));
        }
        await Future.delayed(
            Duration(seconds: _getRetryDelay(_currentRetryAttempt)));
        add(HomeEvent.getCurrentLocation(
            forceUpdate: true, showLoader: showLoader));
      } else {
        _currentRetryAttempt = 0;
        if (!emit.isDone) {
          emit(state.copyWith(
            isLoading: false,
            error:
                "We need your location to show nearby charging stations. Please allow location access in settings.",
          ));
        }
      }
    } finally {
      _isGettingLocation = false;
    }
  }

  Future<void> _handleUpdateUserCurrentLocation(
      dynamic location, Emitter<HomeState> emit) async {
    try {
      final latLng = LatLng(location.latitude, location.longitude);
      userLatLong = latLng;
      emit(state.copyWith(isManualLocation: true));
      await Future.wait([
        _updateUserLocation(latLng, emit),
        updateHomeApi(latLng),
      ]);
    } catch (e) {
      AppLogger.logError(e.toString());
    }
  }

  void _handleTimeoutError(Emitter<HomeState> emit) {
    _currentRetryAttempt = 0;
    if (!emit.isDone) {
      emit(state.copyWith(
        isLoading: false,
        error:
            "Loading is taking longer than expected. Please check your connection and try again.",
      ));
    }
  }

  int _getRetryDelay(int attempt) {
    return [1, 2, 4, 8, 16][_currentRetryAttempt - 1];
  }

  Future<void> homeApiFetch(LatLng userLatLng, Emitter<HomeState> emit) async {
    await _handleFetchHomeData(userLatLng, false, true, emit);
  }

  Future<void> _updateUserLocation(
      LatLng latLng, Emitter<HomeState> emit) async {
    try {
      if (emit.isDone) return;
      final userMarkerIcon = await _getUserMarkerIcon().catchError((e) {
        AppLogger.logError("Error getting user marker icon: $e");
        return Container(
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: AppColors.primary,
          ),
          width: 20,
          height: 20,
          alignment: Alignment.center,
          child: Icon(Icons.person, color: AppColors.secondary, size: 12),
        ).toBitmapDescriptor(
          logicalSize: const Size(20, 20),
          imageSize: const Size(46, 46),
          waitToRender: const Duration(milliseconds: 500),
        );
      });

      if (emit.isDone) return;

      final userMarker = Marker(
        markerId: MarkerId(userLocationKey),
        position: latLng,
        icon: userMarkerIcon,
        consumeTapEvents: false,
        zIndexInt: 100,
      );
      final cameraPosition = CameraPosition(target: latLng, zoom: 16);

      if (!emit.isDone) {
        emit(state.copyWith(
            userLocationMarker: {userMarker},
            initialCameraPosition: cameraPosition));
      }
    } catch (e, st) {
      AppLogger.logError("Error in _updateUserLocation: $e\n$st");
    }
  }

  Future<void> updateHomeApi(LatLng latLng,
      {bool forceRefresh = true, bool showLoader = true}) async {
    add(HomeEvent.fetchHomeData(latLng,
        hideLoader: !showLoader || state.homeData != null,
        forceRefresh: forceRefresh));
    final userLocation = await LocationService.getLocationDetails(
      latitude: latLng.latitude,
      longitude: latLng.longitude,
    );

    if (userLocation.isNotEmpty) {
      GlobalLocalStorage()
          .setString(GlobalLocalStorageKeys.USER_LAST_LOCATION, userLocation);
      add(HomeEvent.updateAddress(userLocation));
    }
  }

  void _handleUpdateAddress(String address, Emitter<HomeState> emit) {
    emit(state.copyWith(userLocation: address));
  }

  Future<UserModel?> _getUserData() async {
    final userJson =
        GlobalLocalStorage().getString(GlobalLocalStorageKeys.AUTH_USER);
    return userJson != null ? UserModel.fromJson(jsonDecode(userJson)) : null;
  }

  Future<BitmapDescriptor> _getCustomMarker(String assetPath,
      {double size = 15}) async {
    final widget = SvgPicture.asset(
      assetPath,
      width: size,
      height: size,
      fit: BoxFit.cover,
    );
    return await widget.toBitmapDescriptor(
      waitToRender: const Duration(milliseconds: 100),
    );
  }

  Future<BitmapDescriptor> _getUserMarkerIcon() {
    return _userIconFuture ??= _buildUserMarkerIcon()
        .timeout(const Duration(seconds: 3))
        .whenComplete(() => _userIconFuture = null);
  }

  Future<BitmapDescriptor> _buildUserMarkerIcon() async {
    Widget customWidget;
    UserModel? userData;
    try {
      userData = await _getUserData();
      final avatarUrl = userData?.avatar != null
          ? ApiConfig.IMAGE_URL + userData!.avatar!
          : null;
      if (_cachedUserIcon != null && _cachedAvatarUrl == avatarUrl) {
        return _cachedUserIcon!;
      }

      if (avatarUrl != null) {
        customWidget = CachedNetworkImage(
          imageUrl: avatarUrl,
          errorWidget: (_, __, ___) {
            return Container(
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: AppColors.primary,
              ),
              width: 20,
              height: 20,
              alignment: Alignment.center,
              child: Icon(Icons.person, color: AppColors.secondary, size: 12),
            );
          },
          imageBuilder: (_, provider) {
            return Container(
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: AppColors.primary, width: 1),
                color: AppColors.primary,
                image: DecorationImage(
                  image: provider,
                  fit: BoxFit.cover,
                ),
              ),
              width: 20,
              height: 20,
            );
          },
        );
      } else {
        customWidget = Container(
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: AppColors.primary,
          ),
          width: 20,
          height: 20,
          alignment: Alignment.center,
          child: Icon(Icons.person, color: AppColors.secondary, size: 12),
        );
      }
    } catch (e) {
      AppLogger.logError("Error creating user marker: $e");
      customWidget = Container(
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: AppColors.primary,
        ),
        width: 20,
        height: 20,
        alignment: Alignment.center,
        child: Icon(Icons.person, color: AppColors.secondary, size: 12),
      );
    }

    final descriptor = await customWidget.toBitmapDescriptor(
      logicalSize: const Size(20, 20),
      imageSize: const Size(46, 46),
      waitToRender: const Duration(milliseconds: 300),
    );

    _cachedUserIcon = descriptor;
    _cachedAvatarUrl = userData?.avatar != null
        ? ApiConfig.IMAGE_URL + userData!.avatar!
        : null;

    return descriptor;
  }
}
