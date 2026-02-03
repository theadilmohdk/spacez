import 'package:flutter/material.dart';
import 'package:peace_radio/core/extension/screen_utils.dart';

extension AppSize on num {
  /// Get responsive width based on design width
  /// Usage: 100.w or 100.0.w
  double get w => ScreenUtils.w(toDouble());

  /// Get responsive height based on design height
  /// Usage: 50.h or 50.0.h
  double get h => ScreenUtils.h(toDouble());

  /// Get responsive font size with text scaling
  /// Usage: 16.sp or 16.0.sp
  double get sp => ScreenUtils.sp(toDouble());

  /// Get scaled font size with text scaling
  /// Usage: 14.scaledSp or 14.0.scaledSp
  double get scaledSp => ScreenUtils.scaledSp(toDouble());

  /// Convert to SizedBox with width
  /// Usage: 20.width or 20.0.width
  SizedBox get width => SizedBox(width: ScreenUtils.w(toDouble()));

  /// Convert to SizedBox with height
  /// Usage: 30.height or 30.0.height
  SizedBox get height => SizedBox(height: ScreenUtils.h(toDouble()));

  /// Convert to EdgeInsets.all with responsive value
  /// Usage: 16.paddingAll or 16.0.paddingAll
  EdgeInsets get paddingAll => EdgeInsets.all(ScreenUtils.w(toDouble()));

  /// Convert to EdgeInsets.symmetric horizontal with responsive value
  /// Usage: 20.paddingHorizontal or 20.0.paddingHorizontal
  EdgeInsets get paddingHorizontal =>
      EdgeInsets.symmetric(horizontal: ScreenUtils.w(toDouble()));

  /// Convert to EdgeInsets.symmetric vertical with responsive value
  /// Usage: 10.paddingVertical or 10.0.paddingVertical
  EdgeInsets get paddingVertical =>
      EdgeInsets.symmetric(vertical: ScreenUtils.h(toDouble()));

  /// Convert to BorderRadius.circular with responsive value
  /// Usage: 8.radius or 8.0.radius
  BorderRadius get radius => BorderRadius.circular(ScreenUtils.w(toDouble()));

  /// Convert to Radius.circular with responsive value
  /// Usage: 12.circularRadius or 12.0.circularRadius
  Radius get circularRadius => Radius.circular(ScreenUtils.w(toDouble()));
}
