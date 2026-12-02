import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:ichargeon/features/network/presentation/cubit/network_cubit.dart';

class GlobalNetworkService {
  static final GlobalNetworkService _instance =
      GlobalNetworkService._internal();

  factory GlobalNetworkService() => _instance;

  GlobalNetworkService._internal() {

    final tempRouter = GoRouter(
      initialLocation: '/temp',
      routes: [GoRoute(path: '/temp', builder: (_, __) => const SizedBox())],
    );
    networkCubit = NetworkCubit(router: tempRouter);
  }
  late NetworkCubit networkCubit;
  void initialize(GoRouter router) {
    networkCubit.close();    
    networkCubit = NetworkCubit(router: router);
  }
}
