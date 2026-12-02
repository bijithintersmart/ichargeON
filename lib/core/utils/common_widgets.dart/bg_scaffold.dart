import 'package:flutter/material.dart';
import 'package:ichargeon/core/constant/app_assets.dart';

class BgScaffold extends StatelessWidget {
  final Widget? body;
  final PreferredSizeWidget? appBar;
  final Color? bgColor;
  final Widget? floatingActionButton;
  final Widget? bottomNavigationBar;
  final Color? imageBgColor;
  final Gradient? bgGradient;
  final FloatingActionButtonLocation? floatingActionButtonLocation;
  final FloatingActionButtonAnimator? floatingActionButtonAnimator;
  final Widget? drawer;
  final void Function(bool)? onDrawerChanged;
  final Widget? endDrawer;
  final bool? resizeToAvoidBottomInset;
  final void Function(bool)? onEndDrawerChanged;
  const BgScaffold({
    super.key,
    this.body,
    this.appBar,
    this.bgColor,
    this.floatingActionButton,
    this.bottomNavigationBar,
    this.floatingActionButtonLocation,
    this.floatingActionButtonAnimator,
    this.drawer,
    this.resizeToAvoidBottomInset = false,
    this.onDrawerChanged,
    this.endDrawer,
    this.onEndDrawerChanged,
    this.imageBgColor,
    this.bgGradient,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: resizeToAvoidBottomInset,
      backgroundColor: Colors.transparent,
      appBar: appBar,
      drawer: drawer,
      endDrawer: endDrawer,
      extendBody: true,
      onDrawerChanged: onDrawerChanged,
      onEndDrawerChanged: onEndDrawerChanged,
      floatingActionButton: floatingActionButton,
      floatingActionButtonAnimator: floatingActionButtonAnimator,
      floatingActionButtonLocation: floatingActionButtonLocation,
      bottomNavigationBar: bottomNavigationBar,
      body: Stack(
        children: [
          Positioned.fill(
            child: Container(
              decoration: BoxDecoration(
                image: DecorationImage(
                  image: AssetImage(AppImages.bgImage),
                  fit: BoxFit.cover,
                ),
              ),
            ),
          ),
          Positioned.fill(
            child: Container(
              decoration: BoxDecoration(
                gradient: bgGradient,
                color: imageBgColor,
              ),
            ),
          ),
          if (body != null) Positioned.fill(child: body!),
        ],
      ),
    );
  }
}
