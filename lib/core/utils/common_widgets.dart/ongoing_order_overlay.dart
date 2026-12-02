import 'dart:async';

import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ichargeon/core/constant/app_strings.dart';
import 'package:ichargeon/core/router/go_route.dart';
import 'package:ichargeon/core/theme/app_colors.dart';
import 'package:ichargeon/core/utils/app_utils/functions.dart';
import 'package:ichargeon/core/utils/common_widgets.dart/ongoing_bottom_bar.dart';
import 'package:ichargeon/skeleton.dart' show navController;
import 'package:ichargeon/features/home/data/models/home/home_model.dart';
import 'package:ichargeon/features/home/presentation/bloc/home_bloc.dart';

final ValueNotifier<bool> forceShowOngoingOverlay = ValueNotifier(false);

enum OngoingStyle { pill, bar, both, none }

final ValueNotifier<OngoingStyle> ongoingStyle =
    ValueNotifier(OngoingStyle.both);

void listenOverlayStyle() {
  FirebaseDatabase.instance.ref('ui_config/overlay_style').onValue.listen((e) {
    ongoingStyle.value = OngoingStyle.values.firstWhere(
      (s) => s.name == e.snapshot.value,
      orElse: () => OngoingStyle.both,
    );
  });
}

final ValueNotifier<bool> ongoingDrawerOpen = ValueNotifier(false);

final OnGoingRental _fakeRental = OnGoingRental(
  orderId: 0,
  startTime: DateTime.now().subtract(const Duration(minutes: 30)),
  startOn: '',
  status: 'ongoing',
  deviceId: '',
  userName: '',
  mobile: '',
  netAmount: '0',
  allowedHours: 1,
  extraHours: 0,
  extraCharge: 0,
  timeUsed: '',
);

/// The overlay sits above the Navigator, so it would cover sheets/dialogs.
final ValueNotifier<int> _openPopups = ValueNotifier(0);

class OngoingModalObserver extends NavigatorObserver {
  void _bump(Route<dynamic>? r, int d) {
    if (r is! PopupRoute) return;
    WidgetsBinding.instance.addPostFrameCallback((_) => _openPopups.value += d);
  }

  @override
  void didPush(Route<dynamic> route, Route<dynamic>? previousRoute) =>
      _bump(route, 1);

  @override
  void didPop(Route<dynamic> route, Route<dynamic>? previousRoute) =>
      _bump(route, -1);

  @override
  void didRemove(Route<dynamic> route, Route<dynamic>? previousRoute) =>
      _bump(route, -1);
}

String _currentPath() {
  try {
    return Uri.parse(getLastAppRoute()).path;
  } catch (_) {
    return '';
  }
}

bool _hideOnRoute(String path) =>
    path.isEmpty ||
    const {
      Routes.POWERBANK_OTP,
      Routes.SPLASH,
      Routes.FORCE_UPDATE,
      Routes.MAINTENACE,
      Routes.LOGIN,
      Routes.ONBOARDING,
      Routes.VERIFY_OTP,
      Routes.ONE_TIME_SETUP,
      Routes.NOT_INTERNET,
      Routes.API_TIMEOUT_ERROR,
      Routes.ERROR,
    }.contains(path);

bool _isShellRoute(String path) => const {
      Routes.HOME,
      Routes.RENTAL_HISTORY,
      Routes.PROFILE,
    }.contains(path);

void _goHome() {
  if (_currentPath() == Routes.HOME) return;
  AppRouter.router.go(Routes.HOME);
  try {
    navController.reset();
  } catch (_) {}
}

class OngoingOrderOverlay extends StatelessWidget {
  final Widget child;
  const OngoingOrderOverlay({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        child,
        ValueListenableBuilder<int>(
          valueListenable: _openPopups,
          builder: (context, popups, _) => popups > 0
              ? const SizedBox.shrink()
              : ValueListenableBuilder<bool>(
                  valueListenable: ongoingDrawerOpen,
                  builder: (context, drawer, _) => drawer
                      ? const SizedBox.shrink()
                      : ValueListenableBuilder<OngoingStyle>(
                          valueListenable: ongoingStyle,
                          builder: (context, style, _) =>
                              ValueListenableBuilder<bool>(
                            valueListenable: forceShowOngoingOverlay,
                            builder: (context, force, _) => BlocSelector<
                                HomeBloc, HomeState, OnGoingRental?>(
                              selector: (state) =>
                                  state.homeData?.onGoingRental,
                              builder: (context, real) {
                                final rental =
                                    real ?? (force ? _fakeRental : null);
                                if (rental == null) {
                                  return const SizedBox.shrink();
                                }
                                return ListenableBuilder(
                                  listenable: AppRouter.router.routerDelegate,
                                  builder: (context, _) {
                                    final path = _currentPath();
                                    if (_hideOnRoute(path)) {
                                      return const SizedBox.shrink();
                                    }
                                    final showPill = path != Routes.HOME &&
                                        (style == OngoingStyle.pill ||
                                            style == OngoingStyle.both);
                                    final showBar = style == OngoingStyle.bar ||
                                        style == OngoingStyle.both;
                                    if (!_isShellRoute(path)) {
                                      return showPill
                                          ? _OngoingPill(rental: rental)
                                          : const SizedBox.shrink();
                                    }
                                    return Positioned.fill(
                                      child: Stack(
                                        children: [
                                          if (showBar)
                                            Positioned(
                                              bottom: MediaQuery.of(context)
                                                      .padding
                                                      .bottom +
                                                  90,
                                              left: 16,
                                              right: 16,
                                              child: OngoingBottomBar(
                                                  rental: rental,
                                                  onTap: _goHome),
                                            ),
                                          if (showPill)
                                            _OngoingPill(
                                                rental: rental,
                                                dockAboveBar: showBar),
                                        ],
                                      ),
                                    );
                                  },
                                );
                              },
                            ),
                          ),
                        ),
                ),
        ),
      ],
    );
  }
}

class _OngoingPill extends StatefulWidget {
  final OnGoingRental rental;
  final bool dockAboveBar;
  const _OngoingPill({required this.rental, this.dockAboveBar = false});

  @override
  State<_OngoingPill> createState() => _OngoingPillState();
}

class _OngoingPillState extends State<_OngoingPill> {
  Timer? _ticker;
  Timer? _autoCollapse;

  bool _expanded = false;
  bool _onRight = true;
  double? _top;
  double? _dragLeft;

  DateTime get _deadline =>
      widget.rental.startTime.add(Duration(hours: widget.rental.allowedHours));

  @override
  void initState() {
    super.initState();
    _ticker = Timer.periodic(
        const Duration(seconds: 1), (_) => mounted ? setState(() {}) : null);
  }

  @override
  void dispose() {
    _ticker?.cancel();
    _autoCollapse?.cancel();
    super.dispose();
  }

  void _toggle() {
    _autoCollapse?.cancel();
    setState(() => _expanded = !_expanded);
    if (_expanded) {
      _autoCollapse = Timer(const Duration(seconds: 12), () {
        if (mounted) setState(() => _expanded = false);
      });
    }
  }

  String _fmt(Duration d) {
    String two(int n) => n.toString().padLeft(2, '0');
    return '${two(d.inHours)}:${two(d.inMinutes % 60)}:${two(d.inSeconds % 60)}';
  }

  @override
  Widget build(BuildContext context) {
    final mq = MediaQuery.of(context);
    final minTop = mq.padding.top + 4;
    final maxTop = mq.size.height - mq.padding.bottom - (_expanded ? 300 : 230);
    // Default: just above the bottom bar on shell tabs, else below the app bar.
    final defaultTop =
        widget.dockAboveBar ? maxTop : mq.padding.top + kToolbarHeight + 12;
    final top = (_top ?? defaultTop).clamp(minTop, maxTop).toDouble();

    final hasLimit = widget.rental.allowedHours > 0;
    final remaining = _deadline.difference(DateTime.now());
    final overdue = hasLimit && remaining.isNegative;
    final color = overdue ? Colors.redAccent : AppColors.secondary;
    final text = !hasLimit
        ? _fmt(DateTime.now().difference(widget.rental.startTime))
        : overdue
            ? 'Overdue +${_fmt(-remaining)}'
            : '${_fmt(remaining)} left';

    final icon = OngoingPulse(
      color: color,
      child: Icon(
        overdue
            ? Icons.battery_alert_rounded
            : Icons.battery_charging_full_rounded,
        color: color,
        size: 22,
      ),
    );

    final label = Text(
      text,
      style: const TextStyle(
        color: Colors.white,
        fontSize: 16,
        fontWeight: FontWeight.w700,
        fontFamily: AppStringsConstants.fontFamily,
        decoration: TextDecoration.none,
        fontFeatures: [FontFeature.tabularFigures()],
      ),
    );

    Widget row(String k, String v, {Color? vColor}) => Padding(
          padding: const EdgeInsets.symmetric(vertical: 3),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(k,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 12,
                    fontFamily: AppStringsConstants.fontFamily,
                    decoration: TextDecoration.none,
                  )),
              const SizedBox(width: 16),
              Flexible(
                child: Text(v,
                    textAlign: TextAlign.end,
                    style: TextStyle(
                      color: vColor ?? Colors.white,
                      fontSize: 12.5,
                      fontWeight: FontWeight.w600,
                      fontFamily: AppStringsConstants.fontFamily,
                      decoration: TextDecoration.none,
                    )),
              ),
            ],
          ),
        );

    final r = widget.rental;
    final net = double.tryParse(r.netAmount) ?? 0;

    final screenW = mq.size.width;
    final detailsW = (screenW - 32).clamp(260.0, 320.0);
    final details = Container(
      width: detailsW,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.primary,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.cardBorder),
        boxShadow: [
          BoxShadow(
              color: AppColors.primary, blurRadius: 16, offset: Offset(0, 6)),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: color.withValues(alpha: 0.15),
                  shape: BoxShape.circle,
                ),
                child: icon,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      overdue ? 'Rental overdue' : 'Rental in progress',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 11.5,
                        fontFamily: AppStringsConstants.fontFamily,
                        decoration: TextDecoration.none,
                      ),
                    ),
                    const SizedBox(height: 2),
                    label,
                  ],
                ),
              ),
              GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTap: _toggle,
                child: const Padding(
                  padding: EdgeInsets.all(4),
                  child:
                      Icon(Icons.close_rounded, color: Colors.white, size: 20),
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.05),
              borderRadius: BorderRadius.circular(14),
            ),
            child: Column(
              children: [
                row('Order', generateOrderCode(r.orderId)),
                row('Started', formatDateTime(r.startTime)),
                if (r.extraCharge > 0)
                  row('Extra charge', '₹${r.extraCharge.toStringAsFixed(2)}',
                      vColor: Colors.redAccent),
                row('Amount', net > 0 ? '₹${r.netAmount}' : 'Free'),
              ],
            ),
          ),
          const SizedBox(height: 14),
          SizedBox(
            height: 44,
            child: ElevatedButton.icon(
              onPressed: () {
                _autoCollapse?.cancel();
                setState(() => _expanded = false);
                _goHome();
              },
              icon: const Icon(Icons.home_rounded, size: 18),
              label: const Text('Go to Home'),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.secondary,
                foregroundColor: Colors.white,
                elevation: 0,
                textStyle: const TextStyle(
                  fontWeight: FontWeight.w600,
                  fontSize: 14,
                  fontFamily: AppStringsConstants.fontFamily,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
          ),
        ],
      ),
    );

    final pill = Container(
      width: 64,
      height: 64,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: AppColors.primary,
        shape: BoxShape.circle,
        border: Border.all(color: color.withValues(alpha: 0.6), width: 1.5),
        boxShadow: [
          BoxShadow(
              color: color.withValues(alpha: 0.55),
              blurRadius: 22,
              spreadRadius: 3),
        ],
      ),
      child: OngoingPulse(
        color: color,
        maxScale: 0.9,
        strokeWidth: 2.5,
        alpha: 0.9,
        child: Icon(
          overdue
              ? Icons.battery_alert_rounded
              : Icons.battery_charging_full_rounded,
          color: color,
          size: 30,
        ),
      ),
    );

    final w = _expanded ? detailsW : 64.0;

    return Positioned(
      top: top,
      left: _dragLeft ?? (_onRight ? null : 8),
      right: _dragLeft == null && _onRight ? 8 : null,
      child: Material(
        color: Colors.transparent,
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: _expanded ? null : _toggle,
          onPanStart: (_) => _dragLeft = _onRight ? screenW - w - 8 : 8,
          onPanUpdate: (d) => setState(() {
            _top = top + d.delta.dy;
            _dragLeft = (_dragLeft! + d.delta.dx).clamp(0.0, screenW - w);
          }),
          onPanEnd: (_) => setState(() {
            _onRight = _dragLeft! + w / 2 >= screenW / 2;
            _dragLeft = null;
          }),
          child: AnimatedSize(
            duration: const Duration(milliseconds: 200),
            curve: Curves.easeOut,
            alignment: _onRight ? Alignment.topRight : Alignment.topLeft,
            child: _expanded ? details : pill,
          ),
        ),
      ),
    );
  }
}

bool _hasOngoing(HomeState s) => s.homeData?.onGoingRental != null;

class OngoingNavBadge extends StatelessWidget {
  final Widget child;
  const OngoingNavBadge({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<bool>(
      valueListenable: forceShowOngoingOverlay,
      builder: (context, force, _) => BlocSelector<HomeBloc, HomeState, bool>(
        selector: _hasOngoing,
        builder: (context, real) {
          if (!real && !force) return child;
          return Stack(
            clipBehavior: Clip.none,
            children: [
              child,
              Positioned(
                top: -2,
                right: -4,
                child: OngoingPulse(
                  color: AppColors.secondary,
                  child: Container(
                    width: 9,
                    height: 9,
                    decoration: BoxDecoration(
                      color: AppColors.secondary,
                      shape: BoxShape.circle,
                      border: Border.all(color: AppColors.primary, width: 1.5),
                    ),
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
