import 'dart:async';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';
import 'package:get_storage/get_storage.dart';
import 'package:go_router/go_router.dart';
import 'package:permission_handler/permission_handler.dart' hide ServiceStatus;

import 'package:ichargeon/core/constant/app_strings.dart';
import 'package:ichargeon/core/router/go_route.dart';
import 'package:ichargeon/core/theme/app_colors.dart';
import 'package:ichargeon/core/utils/app_utils/app_logger.dart';
import 'package:ichargeon/core/utils/common_widgets.dart/normal_text.dart';
import 'package:ichargeon/features/home/presentation/bloc/home_bloc.dart';

class LocationService {
  static final LocationService instance = LocationService._internal();
  LocationService._internal();
  factory LocationService() => instance;
  static const Color _backgroundColorDark = Color(0xFF121212);
  static const _textColorLight = Color(0xFFE0E0E0);

  static bool _permissionChecked = false;
  static Completer<bool>? _permissionRequestCompleter;
  bool get hasNavigatedToLocationSettings => _hasNavigatedToLocationSettings;
  static bool _hasNavigatedToLocationSettings = false;
  bool get locationRequestedOnce => _locationRequestedOnce;
  static bool _locationRequestedOnce = false;

  void updateLocationRequest({bool? value}) {
    _locationRequestedOnce = value ?? !_locationRequestedOnce;
  }

  void updateNavigatedToLocationSettings({bool? value}) {
    _hasNavigatedToLocationSettings = value ?? !_hasNavigatedToLocationSettings;
  }

  static Future<bool> ensurePermissions({bool force = false}) async {
    if (_permissionChecked && !force) {
      // Permission was granted earlier, but the user may have switched the
      // location service off since: ask again via the dialog.
      if (await Geolocator.isLocationServiceEnabled()) return true;
      final ctx = navigatorKey.currentContext;
      if (ctx != null && ctx.mounted) {
        await _showLocationServiceDialog(ctx);
      }
      return await Geolocator.isLocationServiceEnabled();
    }
    if (_permissionRequestCompleter != null) {
      return _permissionRequestCompleter!.future;
    }

    _permissionRequestCompleter = Completer<bool>();
    BuildContext? context = navigatorKey.currentContext;

    try {
      var permission = await Geolocator.checkPermission();

      // Request permission if not granted
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
      }

      // If denied again, prompt dialog
      if (permission == LocationPermission.denied) {
        bool shouldRetry = false;
        if (context != null && context.mounted) {
          shouldRetry = await _showPermissionDeniedDialog(context);
        }

        if (shouldRetry) {
          // Try requesting again
          final retryPermission = await Geolocator.requestPermission();

          if (retryPermission == LocationPermission.always ||
              retryPermission == LocationPermission.whileInUse) {
            _permissionChecked = true;
            _permissionRequestCompleter!.complete(true);
            _permissionRequestCompleter = null;
            return true;
          } else {
            if (!_hasNavigatedToLocationSettings &&
                context != null &&
                context.mounted) {
              _hasNavigatedToLocationSettings = true;
              GoRouter.of(context).push(Routes.LOCATION);
            }
            _permissionRequestCompleter!.complete(false);
            _permissionRequestCompleter = null;
            return false;
          }
        } else {
          if (!_hasNavigatedToLocationSettings &&
              context != null &&
              context.mounted) {
            _hasNavigatedToLocationSettings = true;
            GoRouter.of(context).push(Routes.LOCATION);
          }
          _permissionRequestCompleter!.complete(false);
          _permissionRequestCompleter = null;
          return false;
        }
      }

      // Denied forever – push to settings screen
      if (permission == LocationPermission.deniedForever) {
        if (!_hasNavigatedToLocationSettings &&
            context != null &&
            context.mounted) {
          _hasNavigatedToLocationSettings = true;
          GoRouter.of(context).push(Routes.LOCATION);
        }
        _permissionRequestCompleter!.complete(false);
        _permissionRequestCompleter = null;
        return false;
      }

      // Location services disabled
      if (!await Geolocator.isLocationServiceEnabled() &&
          context != null &&
          context.mounted) {
        await _showLocationServiceDialog(context);
        final enabledNow = await Geolocator.isLocationServiceEnabled();
        if (enabledNow) _permissionChecked = true;
        _permissionRequestCompleter!.complete(enabledNow);
        _permissionRequestCompleter = null;
        return enabledNow;
      } else if (!await Geolocator.isLocationServiceEnabled()) {
        _permissionRequestCompleter!.complete(false);
        _permissionRequestCompleter = null;
        return false;
      }

      _permissionChecked = true;
      _permissionRequestCompleter!.complete(true);
      _permissionRequestCompleter = null;
      return true;
    } catch (e) {
      AppLogger.logError("ensurePermissions error: $e");
      _permissionRequestCompleter!.complete(false);
      _permissionRequestCompleter = null;
      return false;
    }
  }

  static Future<bool> requestLocationPermission() async {
    final status = await Permission.locationWhenInUse.request();
    return status.isGranted;
  }

  static Future<bool> openLocationSettings() async {
    return await Geolocator.openLocationSettings();
  }

  static final _box = GetStorage();

  static Position? _saved() {
    final m = _box.read<Map>('last_position');
    if (m == null) return null;
    return Position(
      latitude: m['lat'],
      longitude: m['lng'],
      timestamp: DateTime.now(),
      accuracy: 0,
      altitude: 0,
      altitudeAccuracy: 0,
      heading: 0,
      headingAccuracy: 0,
      speed: 0,
      speedAccuracy: 0,
    );
  }

  static Future<Position?> fetchLocation() async {
    _hasNavigatedToLocationSettings = false;
    try {
      if (!await ensurePermissions()) return null;
      if (!await Geolocator.isLocationServiceEnabled()) {
        AppLogger.logWarning('Location services are disabled');
        return await Geolocator.getLastKnownPosition() ?? _saved();
      }
      final p = await Geolocator.getCurrentPosition(
        locationSettings: const LocationSettings(
          accuracy: LocationAccuracy.medium,
          timeLimit: Duration(seconds: 10),
        ),
      );
      _box.write('last_position', {'lat': p.latitude, 'lng': p.longitude});
      return p;
    } catch (e) {
      AppLogger.logWarning('Location fetch failed, using cached: $e');
      return await Geolocator.getLastKnownPosition() ?? _saved();
    }
  }

  static Future<String> getLocationDetails({
    required double latitude,
    required double longitude,
  }) async {
    final permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied ||
        permission == LocationPermission.deniedForever) {
      return '';
    }
    final connectivity = await Connectivity().checkConnectivity();
    if (connectivity.first != ConnectivityResult.none) {
      try {
        final placemarks = await placemarkFromCoordinates(latitude, longitude);
        if (placemarks.isNotEmpty) {
          final place = placemarks.first;
          return "${place.name}, ${place.subLocality}, ${place.locality}, ${place.administrativeArea}";
        }
      } catch (e) {
        AppLogger.logError('Geocoding error: $e');
      }
    }
    return '';
  }

  static bool _locationDialogOpen = false;

  static Future<void> _showLocationServiceDialog(BuildContext context) async {
    if (_locationDialogOpen) return;
    _locationDialogOpen = true;
    final primaryColor = AppColors.secondary;
    BuildContext? dialogCtx;
    HomeBloc? homeBloc;
    try {
      homeBloc = context.read<HomeBloc>();
    } catch (_) {}
    // Close the dialog by itself as soon as location is switched on.
    final statusSub = Geolocator.getServiceStatusStream().listen((status) {
      if (status == ServiceStatus.enabled) {
        final c = dialogCtx;
        if (c != null && c.mounted) {
          Navigator.of(c).pop();
          dialogCtx = null;
        }
        homeBloc?.add(const HomeEvent.getCurrentLocation(forceUpdate: true));
      }
    });
    await showDialog<void>(
      context: context,
      barrierDismissible: false,
      barrierColor: _backgroundColorDark.withValues(alpha: .8),
      builder: (ctx) {
        dialogCtx = ctx;
        return PopScope(
          canPop: false,
          child: AlertDialog(
            elevation: 5,
            actionsAlignment: MainAxisAlignment.spaceEvenly,
            backgroundColor: const Color.fromARGB(255, 0, 0, 0),
            title: NormalText(
              text: 'Location Services Disabled',
              style: _dialogTitleStyle(primaryColor),
            ),
            content: const SingleChildScrollView(
              child: Column(
                children: [
                  Icon(Icons.location_off, color: Colors.red, size: 50),
                  SizedBox(height: 15),
                  NormalText(
                    text:
                        'Location services are disabled. Please enable location services to use this feature.',
                    maxLine: 4,
                    style: TextStyle(
                      color: _textColorLight,
                      fontFamily: AppStringsConstants.fontFamily,
                      letterSpacing: .6,
                    ),
                    align: TextAlign.start,
                  ),
                ],
              ),
            ),
            actions: [
              TextButton(
                style: TextButton.styleFrom(foregroundColor: Colors.red),
                onPressed: () => SystemNavigator.pop(),
                child: const NormalText(
                  text: 'Exit App',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Colors.red,
                    fontFamily: AppStringsConstants.fontFamily,
                    fontSize: 15,
                  ),
                ),
              ),
              ElevatedButton(
                style: ElevatedButton.styleFrom(backgroundColor: primaryColor),
                onPressed: () async {
                  final opened = await Geolocator.openLocationSettings();
                  AppLogger.logInfo("Settings opened: $opened");
                  if (opened) {
                    _hasNavigatedToLocationSettings = true;
                  }
                },
                child: const NormalText(
                  text: 'Open Settings',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                    fontFamily: AppStringsConstants.fontFamily,
                    fontSize: 15,
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
    dialogCtx = null;
    await statusSub.cancel();
    _locationDialogOpen = false;
  }

  static Future<bool> _showPermissionDeniedDialog(BuildContext context) async {
    final primaryColor = AppColors.secondary;
    final result = await showDialog<bool>(
      context: context,
      builder: (_) => AlertDialog(
        backgroundColor: _backgroundColorDark,
        title: Text('Permission Denied',
            style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                color: Colors.red[400], fontWeight: FontWeight.bold)),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.error_outline, color: Colors.red, size: 50),
            const SizedBox(height: 15),
            Text(
              'Location permission is required for this app to function. Would you like to grant permission?',
              style: Theme.of(context)
                  .textTheme
                  .bodyLarge
                  ?.copyWith(color: _textColorLight),
              textAlign: TextAlign.center,
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: Text(
              'Cancel',
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
            ),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: primaryColor),
            onPressed: () async {
              Navigator.of(context).pop(true);
            },
            child: Text(
              'Request Permission',
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
            ),
          ),
        ],
      ),
    );
    return result ?? false;
  }

  static TextStyle _dialogTitleStyle(Color primaryColor) {
    return TextStyle(
      color: primaryColor,
      fontWeight: FontWeight.bold,
      fontSize: 18,
      letterSpacing: .5,
      fontFamily: AppStringsConstants.fontFamily,
    );
  }
}
