import 'dart:async';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:http/http.dart' as http;
import 'package:ichargeon/core/router/go_route.dart';

import '../../domain/entities/enum.dart';
import 'network_state.dart';

class NetworkCubit extends Cubit<NetworkState> {
  final Connectivity _connectivity = Connectivity();
  late StreamSubscription<List<ConnectivityResult>> _connectivitySubscription;
  final String noInternetRoute;
  final GoRouter router;
  Timer? _recheckTimer;
  bool _firstCheckCompleted = false;

  NetworkCubit({
    required this.router,
    this.noInternetRoute = Routes.NOT_INTERNET,
  }) : super(NetworkState.initial()) {
    Future.microtask(_initConnectivity);
    _connectivitySubscription =
        _connectivity.onConnectivityChanged.listen(_updateConnectionStatus);
  }

  Future<void> _initConnectivity() async {
    late List<ConnectivityResult> result;
    try {
      result = await _connectivity.checkConnectivity();
      final hasRealInternet = await _validateInternetAccess(result);
      if (!hasRealInternet) {
        result = [ConnectivityResult.none];
      }
    } catch (e) {
      debugPrint('Could not check connectivity status: $e');
      return;
    }
    return _updateConnectionStatus(result);
  }

  Future<bool> _validateInternetAccess(List<ConnectivityResult> result) async {
    if (result.first != ConnectivityResult.none) {
      try {
        final response = await http.get(
          Uri.parse('https://clients3.google.com/generate_204'),
          headers: {'Cache-Control': 'no-cache'},
        ).timeout(Duration(seconds: 5));
        return response.statusCode == 204;
      } catch (e) {
        debugPrint('Internet validation failed: $e');
        return false;
      }
    }
    return false;
  }

  Future<void> _updateConnectionStatus(List<ConnectivityResult> result) async {
    if (isClosed) return;
    final currentLocation =
        router.routerDelegate.currentConfiguration.uri.toString();

    final hasRealInternet = await _validateInternetAccess(result);
    if (!hasRealInternet) {
      if (state.status == NetworkConnectionStatus.online &&
          currentLocation != noInternetRoute) {
        if (!_firstCheckCompleted) {
          _firstCheckCompleted = true;
          if (!isClosed) {
            emit(state.copyWith(status: NetworkConnectionStatus.offline));
          }
        } else {
          if (!isClosed) {
            emit(state.copyWith(
              status: NetworkConnectionStatus.offline,
              lastOnlineRoute: currentLocation,
            ));
          }
          router.go(noInternetRoute);
        }
      } else if (state.status != NetworkConnectionStatus.offline) {
        if (!isClosed) {
          emit(state.copyWith(status: NetworkConnectionStatus.offline));
        }
      }
    } else {
      _firstCheckCompleted = true;
      if (state.status == NetworkConnectionStatus.offline) {
        if (!isClosed) {
          emit(state.copyWith(status: NetworkConnectionStatus.online));
        }
        if (currentLocation == noInternetRoute &&
            state.lastOnlineRoute != null) {
          router.go(state.lastOnlineRoute!);
        }
      } else if (state.status != NetworkConnectionStatus.online) {
        if (!isClosed) {
          emit(state.copyWith(status: NetworkConnectionStatus.online));
        }
      }
    }
  }

  void checkConnectivity() {
    _initConnectivity();
  }

  void _cancelRecheck() {
    _recheckTimer?.cancel();
    _recheckTimer = null;
  }

  @override
  Future<void> close() async {
    _cancelRecheck();
    await _connectivitySubscription.cancel();
    return super.close();
  }
}
