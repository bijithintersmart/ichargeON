// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:ichargeon/core/constant/app_strings.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';

import 'package:ichargeon/core/theme/app_colors.dart';

class DecoratedText extends StatelessWidget {
  final String highlight;
  final String text;
  final Color? hightlighColor;
  final void Function()? onTap;
  const DecoratedText({
    super.key,
    required this.text,
    this.onTap,this.hightlighColor,
    required this.highlight,
  });

  @override
  Widget build(BuildContext context) {
    return RichText(
      textAlign: TextAlign.left,
      text: TextSpan(
        style: TextStyle(
          color: AppColors.grey,
          fontSize: 14,
          fontWeight: FontWeight.w400,
          height: 1.21,
          fontFamily: AppStringsConstants.fontFamily,
        ),
        children: [
          TextSpan(
            text: text,
          ),
          TextSpan(
            text: highlight,
            style: TextStyle(
              color:hightlighColor?? AppColors.secondary,
              fontSize: 14,
              height: 1.21,
              fontFamily: AppStringsConstants.fontFamily,
            ),
            recognizer: TapGestureRecognizer()..onTap = onTap,
          ),
        ],
      ),
    );
  }
}
