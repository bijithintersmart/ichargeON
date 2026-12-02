import 'package:flutter/material.dart';
import 'package:ichargeon/core/theme/app_colors.dart';
import 'package:ichargeon/core/utils/common_widgets.dart/normal_text.dart';
import 'package:ichargeon/core/utils/common_widgets.dart/spacing_widget.dart';

class RentalTile extends StatelessWidget {
  final String image;
  final String title;
  final String subTitle;
  final Widget? bottomWidget;
  final TextStyle? titleStyle;
  final TextStyle? subTitleStyle;
  final Widget? infoWidget;
  final VoidCallback? onTap;
  const RentalTile({
    super.key,
    required this.image,
    required this.title,
    required this.subTitle,
    this.bottomWidget,
    this.titleStyle,
    this.subTitleStyle,
    this.infoWidget,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Card(
        elevation: 5,
        color: AppColors.navTabColor,
        shape: RoundedRectangleBorder(
            side: BorderSide(width: 1.2, color: AppColors.darkShade),
            borderRadius: BorderRadius.circular(10)),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
          child: Row(
            children: [
              Container(
                  width: 80,
                  height: 80,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    color: Colors.white,
                  ),
                  child: Image.asset(image)),
              SizedBox(
                width: 15,
              ),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    NormalText(
                      text: title,
                      style: titleStyle ??
                          TextStyle(
                            color: Colors.white
                                .withValues(alpha: 0.6000000238418579),
                            fontSize: 12,
                            fontFamily: 'Golos Text',
                            fontWeight: FontWeight.w400,
                          ),
                    ),
                    SpacingWidget(
                      height: 5,
                    ),
                    Row(
                      children: [
                        NormalText(
                          text: subTitle,
                          style: subTitleStyle ??
                              TextStyle(
                                color: Colors.white,
                                fontSize: 17,
                                fontFamily: 'Golos Text',
                                fontWeight: FontWeight.w500,
                              ),
                        ),
                        if (infoWidget != null) ...[
                          const SizedBox(width: 8),
                          infoWidget!,
                        ],
                      ],
                    ),
                    SpacingWidget(),
                    bottomWidget ?? SizedBox()
                  ],
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
