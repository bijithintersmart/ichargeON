import 'package:flutter/material.dart';
import 'package:ichargeon/core/theme/app_colors.dart';
import 'package:ichargeon/core/utils/app_utils/extension.dart';
import 'package:ichargeon/core/utils/common_widgets.dart/loading.dart';
import 'package:lottie/lottie.dart';

class HomeLoader extends StatelessWidget {
  const HomeLoader({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        RepaintBoundary(
          child: Container(
            padding: const EdgeInsets.only(top: 35),
            width: context.screenWidth,
            height: context.screenHeight * .68,
            child: Lottie.asset(
              'assets/lotties/map_loader.json',
              fit: BoxFit.cover,
              repeat: true,
            ),
          ),
        ),
        Align(
          alignment: Alignment.bottomCenter,
          child: Container(
            height: 400,
            padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 20),
            decoration: BoxDecoration(
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(45),
                topRight: Radius.circular(45),
              ),
              color: AppColors.cardShade,
            ),
            child: const Center(
              child: AppLoaderWidget(
                size: 70,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
