import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:ichargeon/core/constant/app_strings.dart';
import 'package:ichargeon/core/theme/app_colors.dart';
import 'package:lottie/lottie.dart' hide Marker;

import 'package:ichargeon/core/utils/app_utils/app_logger.dart';
import 'package:ichargeon/core/utils/app_utils/error_handler.dart';
import 'package:ichargeon/core/utils/app_utils/extension.dart';
import 'package:ichargeon/features/home/presentation/bloc/home_bloc.dart';

class MapWidget extends StatefulWidget {
  final DraggableScrollableController draggableScrollableController;

  const MapWidget({super.key, required this.draggableScrollableController});

  @override
  State<MapWidget> createState() => _MapWidgetState();
}

class _MapWidgetState extends State<MapWidget>
    with AutomaticKeepAliveClientMixin {
  final Completer<GoogleMapController> _controller = Completer();
  GoogleMapController? _mapController;
  final CameraPosition _defaultCamera =
      const CameraPosition(target: LatLng(20.5937, 78.9629), zoom: 5);
  bool _disposed = false;
  late StreamSubscription<HomeState> _sub;

  Set<Marker> _cachedMarkers = <Marker>{};

  @override
  void initState() {
    super.initState();
    _disposed = false;
    final bloc = context.read<HomeBloc>();
    _sub = bloc.stream.listen((state) {
      if (_mapController != null && state.initialCameraPosition != null) {
        _animateToPosition(state.initialCameraPosition!);
      }
    });
    AppErrorHandler().mapChannelFailures.addListener(_remountMap);
  }

  @override
  void dispose() {
    AppErrorHandler().mapChannelFailures.removeListener(_remountMap);
    _sub.cancel();
    _disposed = true;
    _mapController = null;
    super.dispose();
  }

  int _mapGeneration = 0;
  int _failures = 0;
  DateTime _lastFailure = DateTime.fromMillisecondsSinceEpoch(0);

  void _remountMap() {
    if (!mounted) return;
    final now = DateTime.now();
    if (now.difference(_lastFailure) > const Duration(minutes: 1)) {
      _failures = 0;
    }
    _lastFailure = now;
    setState(() {
      _failures++;
      _mapGeneration++;
      _mapController = null;
    });
  }

  @override
  void reassemble() {
    super.reassemble();
    _mapGeneration++;
    _mapController = null;
  }

  @override
  bool get wantKeepAlive => true;

  Widget _buildLoader(BuildContext context) {
    return SizedBox(
      width: context.screenWidth,
      height: context.screenHeight * 0.64,
      child: Lottie.asset('assets/lotties/map_loader.json',
          fit: BoxFit.cover, repeat: true),
    );
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);

    return BlocBuilder<HomeBloc, HomeState>(
      buildWhen: (p, c) =>
          p.initialCameraPosition != c.initialCameraPosition ||
          p.markers != c.markers ||
          p.userLocationMarker != c.userLocationMarker ||
          p.mapStyle != c.mapStyle ||
          p.isLoading != c.isLoading,
      builder: (context, state) {
        final camera = state.initialCameraPosition ?? _defaultCamera;
        _cachedMarkers = {...state.userLocationMarker, ...state.markers};
        return Stack(
          children: [
            RepaintBoundary(
              child: SizedBox(
                width: context.screenWidth,
                height: context.screenHeight * 0.64,
                child: _failures >= 3
                    ? GestureDetector(
                        onTap: () => setState(() {
                          _failures = 0;
                          _mapGeneration++;
                        }),
                        child: const MapErrorWidget(),
                      )
                    : GoogleMap(
                        key: ValueKey(_mapGeneration),
                        initialCameraPosition: camera,
                        mapType: MapType.normal,
                        style: state.mapStyle,
                        zoomControlsEnabled: false,
                        compassEnabled: false,
                        mapToolbarEnabled: false,
                        trafficEnabled: false,
                        buildingsEnabled: false,
                        indoorViewEnabled: false,
                        myLocationEnabled: false,
                        myLocationButtonEnabled: false,
                        liteModeEnabled: false,
                        markers: _cachedMarkers,
                        onMapCreated: (GoogleMapController controller) {
                          if (!_controller.isCompleted) {
                            _controller.complete(controller);
                          }
                          _mapController = controller;
                        },
                        minMaxZoomPreference: const MinMaxZoomPreference(3, 20),
                      ),
              ),
            ),
            if (state.isLoading && state.homeData == null)
              Positioned.fill(child: _buildLoader(context)),
            if (state.error != null && state.homeData != null)
              Positioned(
                top: 12,
                right: 12,
                child: Card(
                  color: Colors.black87,
                  child: Padding(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                    child: Row(
                      children: [
                        const Icon(Icons.error_outline, color: Colors.white),
                        const SizedBox(width: 8),
                        Text(state.error!,
                            style: const TextStyle(color: Colors.white)),
                        const SizedBox(width: 8),
                        TextButton(
                          onPressed: () {
                            context.read<HomeBloc>().add(
                                const HomeEvent.getCurrentLocation(
                                    forceUpdate: true));
                          },
                          child: const Text("Retry",
                              style: TextStyle(color: Colors.white)),
                        )
                      ],
                    ),
                  ),
                ),
              ),
          ],
        );
      },
    );
  }

  Future<void> _animateToPosition(CameraPosition position) async {
    if (_mapController == null || _disposed) return;
    try {
      await _mapController!
          .animateCamera(CameraUpdate.newCameraPosition(position));
    } catch (e) {
      AppLogger.logWarning("Camera animate failed: $e");
    }
  }
}

class MapErrorWidget extends StatelessWidget {
  const MapErrorWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.cardBorder,
      width: context.screenWidth,
      height: context.screenHeight * .63,
      child: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 30),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Icon(
                Icons.map_outlined,
                color: AppColors.secondary,
                size: 50,
              ),
              SizedBox(height: 16),
              Text(
                "Preparing Your Map",
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 20,
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontFamily: AppStringsConstants.fontFamily,
                ),
              ),
              SizedBox(height: 8),
              Text(
                "Please wait a moment while we load the map. Ensure you have a stable internet connection and location permissions are enabled.",
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.white70,
                  letterSpacing: 0.5,
                  fontFamily: AppStringsConstants.fontFamily,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
