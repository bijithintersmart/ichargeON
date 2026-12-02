import 'package:flutter/material.dart';
import 'package:google_nav_bar/google_nav_bar.dart';
import 'package:ichargeon/core/constant/app_strings.dart';
import 'package:ichargeon/core/router/go_route.dart';
import 'package:ichargeon/core/theme/app_colors.dart';
import 'package:ichargeon/core/utils/app_utils/custom_icons_icons.dart';
// import 'package:ichargeon/core/utils/common_widgets.dart/ongoing_order_overlay.dart';
import 'package:ichargeon/core/utils/app_utils/functions.dart';
import 'package:ichargeon/features/home/presentation/widgets/gnav.dart';
import 'package:sizer/sizer.dart';

class BottomNavbar extends StatelessWidget {
  final CustomGNavController navController;
  const BottomNavbar({
    super.key,
    required this.navController,
  });

  @override
  Widget build(BuildContext context) {
    final iconSize = 18.sp;
    final fontSize = 14.sp;
    final padding = EdgeInsets.symmetric(horizontal: 10, vertical: 13);
    return Theme(
      data: Theme.of(context).copyWith(
        canvasColor: Colors.transparent,
        primaryColor: Colors.transparent,
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 20),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            CustomGNav(
              controller: navController,
              mainAxisAlignment: MainAxisAlignment.start,
              backgroundColor: AppColors.primary,
              color: Colors.white,
              tabBorderRadius: 100,
              activeColor: Colors.white,
              selectedIndex: shellNavigatorKey.currentState?.currentIndex ?? 0,
              tabBackgroundColor: AppColors.black,
              gap: 10,
              tabs: [
                GButton(
                  padding: padding,
                  icon: CustomIcons.home,
                  iconSize: iconSize,
                  borderRadius: BorderRadius.circular(100),
                  text: 'Home',
                  textStyle: TextStyle(
                      color: Colors.white,
                      fontFamily: AppStringsConstants.fontFamily,
                      fontSize: fontSize),
                  onPressed: () {
                    navigateNewScreen(context, Routes.HOME, extra: true);
                  },
                ),
                GButton(
                  padding: padding,
                  icon: CustomIcons.charging,
                  borderRadius: BorderRadius.circular(100),
                  iconSize: iconSize,
                  // leading: OngoingNavBadge(
                  //   child: Icon(CustomIcons.charging,
                  //       color: Colors.white, size: iconSize),
                  // ),
                  text: 'Rentals',
                  textStyle: TextStyle(
                      color: Colors.white,
                      fontFamily: AppStringsConstants.fontFamily,
                      fontSize: fontSize),
                  onPressed: () {
                    final current = getLastAppRoute();
                    navigateNewScreen(
                      context,
                      Routes.RENTAL_HISTORY,
                      extra: current == Routes.PROFILE,
                    );
                  },
                ),
                GButton(
                  onPressed: () {
                    navigateNewScreen(context, Routes.PROFILE);
                  },
                  padding: padding,
                  borderRadius: BorderRadius.circular(100),
                  icon: CustomIcons.person_outline,
                  iconSize: iconSize,
                  text: 'Profile',
                  textStyle: TextStyle(
                    color: Colors.white,
                    fontFamily: AppStringsConstants.fontFamily,
                    fontSize: fontSize,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
