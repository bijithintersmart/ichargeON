import 'dart:async';
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:visibility_detector/visibility_detector.dart';

import 'package:ichargeon/core/constant/app_assets.dart';
import 'package:ichargeon/core/constant/numerals.dart';
import 'package:ichargeon/core/theme/app_colors.dart';
import 'package:ichargeon/core/utils/app_utils/app_logger.dart';
import 'package:ichargeon/core/utils/common_widgets.dart/app_bar_widget.dart';
import 'package:ichargeon/core/utils/common_widgets.dart/drawer_icon.dart';
import 'package:ichargeon/core/utils/common_widgets.dart/error_screen.dart';
import 'package:ichargeon/core/utils/common_widgets.dart/normal_text.dart';
import 'package:ichargeon/core/utils/local_storage/global_local_storage.dart';
import 'package:ichargeon/core/utils/local_storage/keys.dart';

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

class _HomeScreenState extends State<HomeScreen> {
  String? welcomeMessage;

  final DraggableScrollableController _controller =
      DraggableScrollableController();

  final ValueNotifier<double> _sheetHeight = ValueNotifier<double>(0.85);

  bool _isFirstAnimationDone = false;
  bool _isFirstVisibilityCheck = true;
  // bool _pendingDialogShown = false;

  Timer? _loadingTimeoutTimer;

  @override
  void initState() {
    super.initState();

    welcomeMessage = _getRandomWelcomeMessage();

    SystemChrome.setSystemUIOverlayStyle(
      SystemUiOverlayStyle(
        statusBarColor: AppColors.primary,
        statusBarIconBrightness: Brightness.light,
      ),
    );

    _controller.addListener(_onScroll);

    context.read<HomeBloc>().add(const HomeEvent.initialize());

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      Future.delayed(const Duration(milliseconds: 300), () {
        if (!mounted) return;
        _fetchLocation(force: true);
        _startLoadingTimeout();
      });
    });
  }

  @override
  void dispose() {
    _loadingTimeoutTimer?.cancel();
    _controller.removeListener(_onScroll);
    _controller.dispose();
    _sheetHeight.dispose();
    super.dispose();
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
        context.read<HomeBloc>().add(
              const HomeEvent.getCurrentLocation(forceUpdate: true),
            );
      }
    });
  }

  void _fetchLocation({bool force = false}) {
    context
        .read<HomeBloc>()
        .add(HomeEvent.getCurrentLocation(forceUpdate: force));
  }

  void _onScroll() {
    if (!_controller.isAttached) return;

    _sheetHeight.value = _controller.size
        .clamp(draggableSheetminValue + 0.02, draggableSheetmaxValue);
  }

  void _animateSheet(double value) {
    if (!_controller.isAttached) return;

    _controller.animateTo(
      value,
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
    );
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
            final visible = info.visibleFraction * 100;

            if (visible >= 50) {
              if (_isFirstVisibilityCheck) {
                _isFirstVisibilityCheck = false;
                return;
              }
              _fetchLocation();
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
                  title: state.isLoading
                      ? const SizedBox.shrink()
                      : NormalText(
                          text: GlobalLocalStorage()
                                  .getString(
                                      GlobalLocalStorageKeys.USER_LAST_LOCATION)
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
                      : Stack(
                          children: [
                            /// MAP
                            MapWidget(
                              draggableScrollableController: _controller,
                            ),

                            /// DRAGGABLE SHEET + REFRESH
                            DraggableScrollableSheet(
                              controller: _controller,
                              snap: true,
                              initialChildSize: maxSize,
                              minChildSize: draggableSheetminValue,
                              maxChildSize: 0.85,
                              builder: (_, scrollController) {
                                return RefreshIndicator(
                                  onRefresh: _onRefresh,
                                  child: HomeContentWidget(
                                    homeData: state.homeData,
                                    scrollController: scrollController,
                                    welcomeMessage: welcomeMessage,
                                  ),
                                );
                              },
                            ),

                            /// BATTERY INFO
                            ValueListenableBuilder<double>(
                              valueListenable: _sheetHeight,
                              builder: (context, sheetSize, _) {
                                final height =
                                    MediaQuery.of(context).size.height;

                                return AnimatedPositioned(
                                  duration: const Duration(milliseconds: 350),
                                  curve: Curves.easeInOut,
                                  bottom: sheetSize * height + 20,
                                  left: 16,
                                  right: 16,
                                  child: BatteryInfoWidget(
                                    homeData: state.homeData,
                                  ),
                                );
                              },
                            ),
                          ],
                        ),
            ),
          ),
        );
      },
    );
  }
}
