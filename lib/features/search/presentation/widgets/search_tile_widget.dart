import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:ichargeon/core/constant/app_assets.dart';
import 'package:ichargeon/core/constant/app_strings.dart';
import 'package:ichargeon/core/theme/app_colors.dart';
import 'package:ichargeon/core/utils/common_widgets.dart/normal_text.dart';

class SearchTileItem extends StatelessWidget {
  final void Function()? onTap;
  final String? subtitle;
  final String title;
  const SearchTileItem({
    super.key,
    this.onTap,
    this.subtitle,
    required this.title,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ListTile(
            leading: SvgPicture.asset(AppSvgs.locatonPin),
            trailing: SvgPicture.asset(
              AppSvgs.searchIcon,
              width: 17,
            ),
            title: NormalText(
              text: title,
              style: TextStyle(
                color: AppColors.white,
                fontWeight: FontWeight.w600,
                fontFamily: AppStringsConstants.fontFamily,
              ),
            ),
            subtitle: subtitle == null
                ? null
                : NormalText(
                    text: subtitle!,
                    style: TextStyle(
                      fontWeight: FontWeight.w600,
                      fontFamily: AppStringsConstants.fontFamily,
                      color: AppColors.white.withValues(alpha: .5),
                    ),
                  ),
            onTap: onTap),
        Divider(
          color: AppColors.white.withValues(alpha: .3),
        ),
      ],
    );
  }
}
