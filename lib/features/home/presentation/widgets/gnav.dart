import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:go_router/go_router.dart';
import 'package:google_nav_bar/google_nav_bar.dart';
import 'package:sizer/sizer.dart';

import 'package:ichargeon/core/router/go_route.dart';
import 'package:ichargeon/core/theme/app_colors.dart';
import 'package:ichargeon/core/utils/app_utils/custom_icons_icons.dart';
import 'package:ichargeon/core/utils/app_utils/extension.dart';
import 'package:ichargeon/core/utils/app_utils/functions.dart';
import 'package:ichargeon/features/home/presentation/bloc/home_bloc.dart';
import 'package:ichargeon/features/qr/data/models/qr_model.dart';

class CustomGNavController {
  late GNavState _state;
  int _currentIndex = 0;
  int get currentIndex => _currentIndex;

  void attach(GNavState state) {
    _state = state;
  }

  void updateOnTap(GButton? tab, {int? index}) {
    if (!(_state.mounted)) return;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_state.mounted) {
        _currentIndex = index ?? _currentIndex;
        _state.updateOnTap(tab, index: index);
      }
    });
  }

  void reset() {
    if (!_state.mounted) return;
    _currentIndex = 0;
    _state.updateOnTap(null, index: 0);
  }
}

class CustomGNav extends StatefulWidget {
  const CustomGNav({
    super.key,
    required this.tabs,
    required this.controller,
    this.selectedIndex = 0,
    this.onTabChange,
    this.gap = 0,
    this.padding = const EdgeInsets.all(25),
    this.activeColor,
    this.color,
    this.rippleColor = Colors.transparent,
    this.hoverColor = Colors.transparent,
    this.backgroundColor = Colors.transparent,
    this.tabBackgroundColor = Colors.transparent,
    this.tabBorderRadius = 100.0,
    this.iconSize,
    this.textStyle,
    this.curve = Curves.easeInCubic,
    this.tabMargin = EdgeInsets.zero,
    this.debug = false,
    this.duration = const Duration(milliseconds: 500),
    this.tabBorder,
    this.tabActiveBorder,
    this.tabShadow,
    this.haptic = true,
    this.tabBackgroundGradient,
    this.mainAxisAlignment = MainAxisAlignment.spaceBetween,
    this.style = GnavStyle.google,
    this.textSize,
  });

  final List<GButton> tabs;
  final int selectedIndex;
  final ValueChanged<int>? onTabChange;
  final double gap;
  final double tabBorderRadius;
  final double? iconSize;
  final Color? activeColor;
  final Color backgroundColor;
  final Color tabBackgroundColor;
  final Color? color;
  final Color rippleColor;
  final Color hoverColor;
  final EdgeInsetsGeometry padding;
  final EdgeInsetsGeometry tabMargin;
  final TextStyle? textStyle;
  final Duration duration;
  final Curve curve;
  final bool debug;
  final bool haptic;
  final Border? tabBorder;
  final Border? tabActiveBorder;
  final List<BoxShadow>? tabShadow;
  final Gradient? tabBackgroundGradient;
  final MainAxisAlignment mainAxisAlignment;
  final GnavStyle? style;
  final double? textSize;
  final CustomGNavController controller;

  @override
  State<CustomGNav> createState() => GNavState();
}

class GNavState extends State<CustomGNav> {
  late int selectedIndex;
  bool clickable = true;

  @override
  void initState() {
    super.initState();
    selectedIndex = widget.selectedIndex;
    widget.controller.attach(this);
  }

  @override
  void setState(VoidCallback fn) {
    if (mounted) {
      super.setState(fn);
    }
  }

  void updateOnTap(GButton? tab, {int? index}) {
    if (tab == null && index == null) return;
    if (!clickable) return;
    if (!mounted) return;
    setState(() {
      selectedIndex = index ?? widget.tabs.indexOf(tab!);
      clickable = false;
    });
    tab?.onPressed?.call();
    widget.onTabChange?.call(selectedIndex);
    Future.delayed(widget.duration, () {
      if (mounted) {
        setState(() {
          clickable = true;
        });
      }
    });
  }

  @override
  void didUpdateWidget(CustomGNav oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.selectedIndex != oldWidget.selectedIndex) {
      selectedIndex = widget.selectedIndex;
    }
  }

  String getRouteFromIndex() {
    switch (selectedIndex) {
      case 0:
        return Routes.HOME;
      case 1:
        return Routes.RENTAL_HISTORY;
      case 2:
        return Routes.PROFILE;
      default:
        return Routes.HOME;
    }
  }

  int getIndexFromRoute(String route) {
    switch (route) {
      case Routes.HOME:
        return 0;
      case Routes.RENTAL_HISTORY:
        return 1;
      case Routes.PROFILE:
        return 2;
      default:
        return 0;
    }
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: context.screenWidth - 60,
      child: Row(mainAxisAlignment: MainAxisAlignment.spaceEvenly, children: [
        Spacer(flex: 1),
        Container(
            padding: EdgeInsets.all(12),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(100),
              color: AppColors.cardShade,
              border: Border.all(width: 1.5, color: AppColors.navbarBorder),
            ),
            child: Row(
              mainAxisAlignment: widget.mainAxisAlignment,
              children: widget.tabs
                  .map((t) => AnimatedContainer(
                        duration: Duration(milliseconds: 200),
                        padding: EdgeInsets.all(3),
                        margin: EdgeInsets.symmetric(
                            horizontal: selectedIndex == widget.tabs.indexOf(t)
                                ? 0
                                : 10),
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: selectedIndex == widget.tabs.indexOf(t)
                              ? Colors.transparent
                              : Colors.black38,
                        ),
                        child: GButton(
                          textSize: widget.textSize,
                          style: widget.style,
                          key: t.key,
                          border: t.border ?? widget.tabBorder,
                          activeBorder:
                              t.activeBorder ?? widget.tabActiveBorder,
                          shadow: t.shadow ?? widget.tabShadow,
                          borderRadius: t.borderRadius ??
                              BorderRadius.all(
                                Radius.circular(widget.tabBorderRadius),
                              ),
                          debug: widget.debug,
                          margin: t.margin ?? widget.tabMargin,
                          active: selectedIndex == widget.tabs.indexOf(t),
                          gap: t.gap ?? widget.gap,
                          iconActiveColor:
                              t.iconActiveColor ?? widget.activeColor,
                          iconColor: t.iconColor ?? widget.color,
                          iconSize: t.iconSize ?? widget.iconSize,
                          textColor: t.textColor ?? widget.activeColor,
                          rippleColor: t.rippleColor ?? widget.rippleColor,
                          hoverColor: t.hoverColor ?? widget.hoverColor,
                          padding: t.padding ?? widget.padding,
                          textStyle: t.textStyle ?? widget.textStyle,
                          text: t.text,
                          icon: t.icon,
                          haptic: widget.haptic,
                          leading: t.leading,
                          curve: widget.curve,
                          backgroundGradient: t.backgroundGradient ??
                              widget.tabBackgroundGradient,
                          backgroundColor:
                              t.backgroundColor ?? widget.tabBackgroundColor,
                          duration: widget.duration,
                          onPressed: () => widget.controller.updateOnTap(t),
                        ),
                      ))
                  .toList(),
            )),
        Spacer(flex: 2),
        BlocBuilder<HomeBloc, HomeState>(
          builder: (context, state) {
            return IconButton(
              style: IconButton.styleFrom(
                maximumSize: Size(31.sp, 31.sp),
                minimumSize: Size(31.sp, 31.sp),
                shape: CircleBorder(),
                backgroundColor: AppColors.primary,
                padding: EdgeInsets.all(10),
              ),
              onPressed: () {
                if (state.isLocationDenied != null && state.isLocationDenied!) {
                  showToast(
                      "Location permission is required to find nearby stations for scanning. Please enable it in your device settings.",
                      toastLength: Toast.LENGTH_LONG);
                  return;
                }
                if (state.isLoading) {
                  showToast(
                      "Loading your home screen. Please wait a moment...");
                  return;
                }
                final onGoing = state.homeData?.onGoingRental;
                // if (onGoing != null) {
                //   ShowDialogs.showOngoingOrderIssue(context);
                //   return;
                // } else {
                  final packageId = onGoing?.package?.packageId;
                  final routeName = Routes.PACKAGE_LISTING;
                  final amount = double.tryParse(
                      state.homeData?.userStatus?.outstandingAmount ?? "");
                  final qrData = QRDataModel(
                    packageId: "${packageId ?? -1}",
                    routeName: routeName,
                    previousIndex: 0,
                    previousRoute: Routes.HOME,
                    outstandingAmount: amount,
                  );
                  GoRouter.of(context).push(Routes.QR, extra: qrData);

                  widget.controller.updateOnTap(null, index: 4);
                vibrateDevice();
              },
              icon: Icon(
                CustomIcons.scanner,
                size: 20.sp,
                color: AppColors.secondaryDark,
              ),
            );
          },
        ),
        Spacer(),
      ]),
    );
  }
}
