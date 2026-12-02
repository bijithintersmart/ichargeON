import 'package:flutter/material.dart';
import 'package:ichargeon/core/constant/app_strings.dart';
import 'package:ichargeon/core/theme/app_colors.dart';

class AppTheme {
  static ThemeData darkTheme = ThemeData(
    dividerColor: AppColors.transparent,
    scaffoldBackgroundColor: AppColors.black,
    primaryColor: AppColors.primary,
    fontFamily: AppStringsConstants.fontFamily,
    hintColor: AppColors.white.withValues(alpha: 0.5),
    colorScheme: ColorScheme.dark(
      secondary: AppColors.secondaryDark,
      primary: AppColors.secondary,
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.secondary,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
        ),
      ),
    ),
    inputDecorationTheme: InputDecorationTheme(
      focusedBorder: UnderlineInputBorder(
        borderSide: BorderSide(color: AppColors.white),
      ),
      border: UnderlineInputBorder(
        borderSide: BorderSide(color: AppColors.white),
      ),
    ),
    dropdownMenuTheme: DropdownMenuThemeData(
      inputDecorationTheme: InputDecorationTheme(
        focusColor: AppColors.transparent,
        focusedBorder: UnderlineInputBorder(
          borderSide: BorderSide(color: AppColors.white),
        ),
        activeIndicatorBorder: BorderSide(
          color: AppColors.white,
        ),
      ),
    ),
    tabBarTheme: TabBarThemeData(indicatorColor: AppColors.secondary),
  );
}
