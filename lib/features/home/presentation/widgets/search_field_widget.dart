// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';

import 'package:ichargeon/core/constant/app_assets.dart';
import 'package:ichargeon/core/router/go_route.dart';
import 'package:ichargeon/core/theme/app_colors.dart';
import 'package:ichargeon/core/utils/app_utils/app_logger.dart';
import 'package:ichargeon/core/utils/common_widgets.dart/normal_text.dart';
import 'package:ichargeon/features/home/presentation/bloc/home_bloc.dart';
import 'package:ichargeon/features/search/data/models/place_model.dart';

class SearchFieldWidget extends StatelessWidget {
  const SearchFieldWidget({
    super.key,
    this.tileColor,
    this.onPressed,
    required this.heroTag,
  });

  final Function()? onPressed;
  final String heroTag;
  final Color? tileColor;

  @override
  Widget build(BuildContext context) {
    return Hero(
        transitionOnUserGestures: true,
        tag: heroTag,
        child: GestureDetector(
          onTap: onPressed ??
              () async {
                final homeBloc = BlocProvider.of<HomeBloc>(context);
                final location = await GoRouter.of(context)
                    .push(Routes.SEARCH, extra: heroTag);
                if (location is Location) {
                  if (homeBloc.state.deviceInfo != null) {
                    AppLogger.logInfo("Battery is inside");
                    homeBloc.add(const HomeEvent.updateBatteryInfo(null));
                  } else {
                    AppLogger.logInfo("Battery is outside");
                  }
                  homeBloc.add(HomeEvent.updateUserCurrentLocaton(location));
                }
              },
          child: Container(
            width: double.maxFinite,
            padding: EdgeInsets.symmetric(vertical: 10, horizontal: 20),
            decoration: BoxDecoration(
              boxShadow: [
                BoxShadow(
                  color: AppColors.greyShade.withValues(alpha: 0.2),
                  spreadRadius: 2,
                  blurRadius: 6,
                  offset: Offset(0, 4),
                ),
              ],
              border: Border.all(
                color: AppColors.darkShade,
                width: 1.5,
              ),
              borderRadius: BorderRadius.circular(100),
              color: tileColor ?? AppColors.primary,
            ),
            child: Row(
              children: [
                SvgPicture.asset(AppSvgs.searchIcon),
                SizedBox(
                  width: 10,
                ),
                NormalText(
                  text: 'Search',
                  style: TextStyle(
                    color: AppColors.grey.withValues(alpha: .6),
                    fontSize: 16,
                    fontFamily: 'Golos Text',
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ],
            ),
          ),
        ) 
    );
  }
}
