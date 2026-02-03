import 'package:flutter/material.dart';

import 'app_colors.dart';

class AppTheme {
  static ThemeData appTheme = ThemeData(
    scaffoldBackgroundColor: AppColors.scaffoldBackgroundColor,
    colorScheme: ColorScheme.fromSeed(seedColor: AppColors.primary),
    appBarTheme: const AppBarTheme(
      backgroundColor: AppColors.primary,
      foregroundColor: AppColors.onPrimary,
      elevation: 0,
      scrolledUnderElevation: 0,
    ),
    cardTheme: CardThemeData(
      color: Colors.white,
      elevation: 3,
      clipBehavior: Clip.antiAlias,
      shadowColor: Colors.grey.shade50,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
    ),
    expansionTileTheme: ExpansionTileThemeData(
      backgroundColor: Colors.white,
      childrenPadding: const EdgeInsets.all(10),
      collapsedShape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
    ),
    floatingActionButtonTheme: const FloatingActionButtonThemeData(
      backgroundColor: AppColors.primary,
      foregroundColor: AppColors.onPrimary,
    ),
    sliderTheme: const SliderThemeData(
      trackHeight: 3,
      thumbColor: AppColors.secondaryAccent,
      thumbSize: WidgetStatePropertyAll(Size(3, 3)),
      activeTrackColor: AppColors.primary,
      inactiveTrackColor: AppColors.secondaryAccentGrey,
    ),
    dialogTheme: const DialogThemeData(backgroundColor: Colors.white),
    listTileTheme: ListTileThemeData(
      titleTextStyle: TextStyle(color: Colors.black,fontWeight: FontWeight.bold)
    )
  );
}
