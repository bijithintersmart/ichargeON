// lib/features/home/presentation/pages/home_screen.dart

import 'dart:async';
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:visibility_detector/visibility_detector.dart';
import 'package:ichargeon/core/utils/services/payment_services.dart';

import 'package:ichargeon/core/constant/app_assets.dart';
import 'package:ichargeon/core/constant/numerals.dart';
import 'package:ichargeon/core/theme/app_colors.dart';
import 'package:ichargeon/core/utils/app_utils/app_logger.dart';
import 'package:ichargeon/core/utils/app_utils/dialogs.dart';
import 'package:ichargeon/core/utils/common_widgets.dart/app_bar_widget.dart';
import 'package:ichargeon/core/utils/common_widgets.dart/drawer_icon.dart';
import 'package:ichargeon/core/utils/common_widgets.dart/error_screen.dart';
import 'package:ichargeon/core/utils/common_widgets.dart/normal_text.dart';
import 'package:ichargeon/core/utils/local_storage/global_local_storage.dart';
import 'package:ichargeon/core/utils/local_storage/keys.dart';
import 'package:ichargeon/core/utils/services/notification_service.dart';

import 'package:ichargeon/features/home/presentation/bloc/home_bloc.dart';
import 'package:ichargeon/features/home/presentation/widgets/app_exit_dialog.dart';
import 'package:ichargeon/features/home/presentation/widgets/battery_info_widget.dart';
import 'package:ichargeon/features/home/presentation/widgets/google_map_widget.dart';
import 'package:ichargeon/features/home/presentation/widgets/home_content_widget.dart';
import 'package:ichargeon/features/home/presentation/widgets/home_loader.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> with WidgetsBindingObserver {
  String? welcomeMessage;

  final DraggableScrollableController _controller =
      DraggableScrollableController();

  bool _isFirstAnimationDone = false;
  bool _isFirstVisibilityCheck = true;
  bool _isAnimating = false;
  Timer? _loadingTimeoutTimer;
  bool _pendingDialogShown = false;
  final ValueNotifier<double> _sheetHeight =
      ValueNotifier<double>(draggableSheetminValue);

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _checkPendingNotifications();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    AppPaymentServices.paymentInProgress.removeListener(_onPaymentStateChanged);
    try {
      context.read<HomeBloc>().homeVisible = false;
    } catch (_) {}
    _loadingTimeoutTimer?.cancel();
    _controller.removeListener(_onScroll);
    _controller.dispose();
    _sheetHeight.dispose();
    super.dispose();
  }

  void _onPaymentStateChanged() {
    if (!mounted || AppPaymentServices.isPaymentInProgress) return;
    final bloc = context.read<HomeBloc>();
    if (bloc.homeVisible && bloc.appResumed) {
      _fetchLocation(force: true, showLoader: false);
    }
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (!mounted) return;
    final bloc = context.read<HomeBloc>();
    // `inactive` also fires for the notification shade, system dialogs, etc.
    // Only a real background (paused/hidden/detached) counts as leaving.
    if (state == AppLifecycleState.inactive) return;
    final resumed = state == AppLifecycleState.resumed;
    final wasResumed = bloc.appResumed;
    bloc.appResumed = resumed;
    if (resumed && !wasResumed && bloc.homeVisible) {
      _fetchLocation(showLoader: false);
    }
  }

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    welcomeMessage = _getRandomWelcomeMessage();
    SystemChrome.setSystemUIOverlayStyle(
      SystemUiOverlayStyle(
          statusBarColor: AppColors.primary,
          statusBarIconBrightness: Brightness.light),
    );

    _controller.addListener(_onScroll);
    AppPaymentServices.paymentInProgress.addListener(_onPaymentStateChanged);

    context.read<HomeBloc>().add(const HomeEvent.initialize());

    // Home lives in an IndexedStack, so it can be built while hidden. The
    // first load is started by the VisibilityDetector in build() once Home is
    // really on screen. Default 500ms interval would delay that load.
    VisibilityDetectorController.instance.updateInterval =
        const Duration(milliseconds: 100);
  }

  String _getRandomWelcomeMessage() {
    const messages = [
      "Welcome back!",
      "Hello again!",
      "Good to see you!",
      "Hey there!",
      "Power up!",
      "Stay charged!",
      "Let's get you charged!",
      "Ready to power up?",
    ];
    return messages[Random().nextInt(messages.length)];
  }

  void _startLoadingTimeout() {
    _loadingTimeoutTimer?.cancel();
    _loadingTimeoutTimer = Timer(const Duration(seconds: 30), () {
      if (!mounted) return;
      final state = context.read<HomeBloc>().state;
      if (state.isLoading && state.homeData == null && state.error == null) {
        AppLogger.logWarning("Loading timeout - retrying location fetch");
        context
            .read<HomeBloc>()
            .add(const HomeEvent.getCurrentLocation(forceUpdate: true));
      }
    });
  }

  void _fetchLocation({bool force = false, bool showLoader = true}) {
    context.read<HomeBloc>().add(HomeEvent.getCurrentLocation(
        forceUpdate: force, showLoader: showLoader));
  }

  void _checkPendingNotifications() {
    if (_pendingDialogShown) return;
    _pendingDialogShown = true;
    Future.delayed(const Duration(seconds: 2), () {
      if (!mounted) return;
      final pending = PersistentNotificationStore.instance.getAll();
      if (pending.isNotEmpty) {
        ShowDialogs.showSwipeableDialogStack(context, pending);
        PersistentNotificationStore.instance.clearAll();
      }
    });
  }

  void _onScroll() {
    if (!_controller.isAttached || _isAnimating) return;

    // Dismiss battery info widget when scrolling upwards
    if (_controller.size > draggableSheetminValue + 0.03) {
      if (context.read<HomeBloc>().state.deviceInfo != null) {
        context.read<HomeBloc>().add(const HomeEvent.updateBatteryInfo(null));
      }
    }

    _sheetHeight.value = _controller.size
        .clamp(draggableSheetminValue + 0.02, draggableSheetmaxValue);
  }

  Future<void> _animateSheet(double value) async {
    if (!_controller.isAttached) return;

    if (mounted) {
      setState(() {
        _isAnimating = true;
      });
    }

    await _controller.animateTo(
      value,
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
    );

    if (mounted) {
      setState(() {
        _isAnimating = false;
      });
    }
  }

  void _handleBlocState(BuildContext context, HomeState state) {
    if (!mounted) return;


    if (state.deviceInfo != null && !_isFirstAnimationDone) {
      _isFirstAnimationDone = true;
      Future.delayed(const Duration(milliseconds: 300), () {
        if (mounted) _animateSheet(draggableSheetminValue);
      });
    } else if (state.deviceInfo == null && _isFirstAnimationDone) {
      _isFirstAnimationDone = false;
      Future.delayed(const Duration(milliseconds: 300), () {
        if (!mounted) return;
        _animateSheet(
          state.homeData?.onGoingRental != null ? 0.85 : draggableSheetmaxValue,
        );
      });
    }
  }

  Future<void> _onRefresh() async {
    context.read<HomeBloc>().add(
          const HomeEvent.getCurrentLocation(forceUpdate: true),
        );
    await Future.delayed(const Duration(milliseconds: 500));
  }

  Future<bool> _onWillPop(BuildContext context) async {
    final shouldExit = await showExitDialog(context);
    return shouldExit ?? false;
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<HomeBloc, HomeState>(
      listener: _handleBlocState,
      builder: (context, state) {
        final maxSize = state.homeData?.onGoingRental == null
            ? draggableSheetminValue
            : 0.85;

        return VisibilityDetector(
          key: const ValueKey("HOME-KEY"),
          onVisibilityChanged: (info) {
            if (!mounted) return;
            final visible = info.visibleFraction * 100;
            context.read<HomeBloc>().homeVisible = visible >= 50;
            if (visible >= 50) {
              final noData = context.read<HomeBloc>().state.homeData == null;
              final first = _isFirstVisibilityCheck;
              _isFirstVisibilityCheck = false;
              if (first) _startLoadingTimeout();
              // Always take a fresh fix on first entry; later re-entries are
              // quiet refreshes unless there is nothing to show yet.
              _fetchLocation(force: first || noData, showLoader: noData);
            }
          },
          child: PopScope(
            canPop: false,
            onPopInvokedWithResult: (didPop, _) async {
              if (didPop) return;

              final shouldPop = await _onWillPop(context);
              if (shouldPop && context.mounted) {
                SystemNavigator.pop();
              }
            },
            child: Scaffold(
              backgroundColor: AppColors.cardShade,
              extendBodyBehindAppBar: true,
              appBar: PreferredSize(
                preferredSize: const Size.fromHeight(80),
                child: AppBarWidget(
                  elevation: 5,
                  appBarHeight: 70,
                  centerTitle: false,
                  leadingWidth: 80,
                  leading: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Container(
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        image: DecorationImage(
                          image: AssetImage(AppImages.logo),
                        ),
                      ),
                    ),
                  ),
                  title: state.isLoading && state.userLocation == null
                      ? const SizedBox.shrink()
                      : NormalText(
                          text: (state.userLocation ??
                                      GlobalLocalStorage().getString(
                                          GlobalLocalStorageKeys
                                              .USER_LAST_LOCATION))
                                  ?.split(',')
                                  .first ??
                              "",
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                            letterSpacing: .6,
                          ),
                        ),
                  actions: [
                    if (!state.isLoading || state.error != null)
                      const DrawerIcon(),
                  ],
                ),
              ),
              body: state.error != null
                  ? ErrorScreen(
                      message: state.error ?? "Something went wrong",
                      onPressed: () => _fetchLocation(force: true),
                    )
                  : (state.isLoading && state.homeData == null)
                      ? const HomeLoader()
                      : RefreshIndicator(
                          onRefresh: _onRefresh,
                          edgeOffset: 80,
                          child: Stack(
                            children: [
                              SingleChildScrollView(
                                physics: const AlwaysScrollableScrollPhysics(),
                                child: SizedBox(
                                  height:
                                      MediaQuery.of(context).size.height + 1,
                                ),
                              ),
                              MapWidget(
                                draggableScrollableController: _controller,
                              ),
                              ValueListenableBuilder<double>(
                                valueListenable: _sheetHeight,
                                builder: (context, sheetSize, _) {
                                  final height =
                                      MediaQuery.of(context).size.height;
                                  return AnimatedPositioned(
                                    duration: const Duration(milliseconds: 350),
                                    curve: Curves.easeInOut,
                                    bottom: (sheetSize * height) + 20.0,
                                    left: 16,
                                    right: 16,
                                    child: BatteryInfoWidget(
                                      homeData: state.homeData,
                                    ),
                                  );
                                },
                              ),
                              DraggableScrollableSheet(
                                controller: _controller,
                                snap: true,
                                initialChildSize: maxSize,
                                minChildSize: draggableSheetminValue,
                                maxChildSize: 0.85,
                                builder: (_, scrollController) {
                                  return HomeContentWidget(
                                    homeData: state.homeData,
                                    scrollController: scrollController,
                                    welcomeMessage: welcomeMessage,
                                  );
                                },
                              ),
                            ],
                          ),
                        ),
            ),
          ),
        );
      },
    );
  }
}
