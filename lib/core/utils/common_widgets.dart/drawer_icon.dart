import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:ichargeon/core/constant/app_assets.dart';
import 'package:ichargeon/core/router/go_route.dart';
import 'package:ichargeon/core/theme/app_colors.dart';
import 'package:ichargeon/core/utils/app_utils/functions.dart';

class DrawerIcon extends StatelessWidget {
  const DrawerIcon({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: 10,
      ),
      child: IconButton(
        style: IconButton.styleFrom(
          elevation: 5,
          backgroundColor: AppColors.darkShade,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
          padding: EdgeInsets.zero,
        ),
        onPressed: () => {
          vibrateDevice(HapticsType.selection),
          scaffoldKey.currentState?.openEndDrawer(),
        },
        icon: SvgPicture.asset(AppSvgs.drawer,
            width: 40, height: 40, fit: BoxFit.cover),
      ),
    );
  }
}
