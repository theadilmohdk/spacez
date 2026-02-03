import 'package:flutter/material.dart';
import 'package:peace_radio/feature/course/core/theme/app_color.dart';
import 'package:peace_radio/feature/course/utils/constant/default.dart';

class AppTheme{
  static ThemeData appTheme = ThemeData(
    scaffoldBackgroundColor: AppColors.scaffoldBackgroundColor,
    appBarTheme: const AppBarTheme(
      backgroundColor: AppColors.appbarColor,
      elevation: 0,
      scrolledUnderElevation: 0
    ),
    cardTheme: CardThemeData(
      color: Colors.white,
      elevation: 3,
      clipBehavior: Clip.antiAlias,
      shadowColor: Colors.grey.shade50,
      shape: RoundedRectangleBorder(
        borderRadius: Default.borderRadius12,
      ),
    ),
    expansionTileTheme: ExpansionTileThemeData(
      backgroundColor: Colors.white,
      childrenPadding: const EdgeInsets.all(10),
      collapsedShape: RoundedRectangleBorder(
        borderRadius: Default.borderRadius12
      ),
      shape: RoundedRectangleBorder(
        borderRadius: Default.borderRadius12
      )
    ),
    floatingActionButtonTheme: const FloatingActionButtonThemeData(
      backgroundColor: AppColors.primary,
      foregroundColor: AppColors.onPrimary
    ),
    sliderTheme: const SliderThemeData(
      trackHeight: 3,
      thumbColor: AppColors.secondaryAccent,
      thumbSize: WidgetStatePropertyAll(Size(3, 3)),
      activeTrackColor: AppColors.primary,
      inactiveTrackColor: AppColors.secondaryAccentGrey
    ),
    dialogTheme: const DialogThemeData(
      backgroundColor: Colors.white
    ),
  );
}