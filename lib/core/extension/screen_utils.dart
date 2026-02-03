import 'package:flutter/material.dart';

class ScreenUtils {
  static late MediaQueryData _mediaQueryData;
  static late double screenWidth;
  static late double screenHeight;
  static late double blocWidth;
  static late double blocHeight;
  static late TextScaler textScaler;

  static double _designWidth = 411;
  static double _designHeight = 914;

  static void init(
    BuildContext context, {
    double designWidth = 411,
    double designHeight = 914,
  }) {
    _mediaQueryData = MediaQuery.of(context);
    screenWidth = _mediaQueryData.size.width;
    screenHeight = _mediaQueryData.size.height;
    textScaler = _mediaQueryData.textScaler;

    _designHeight = designHeight;
    _designWidth = designWidth;

    blocWidth = screenWidth / _designWidth;
    blocHeight = screenHeight / _designHeight;
  }

  static double w(double width) => width * blocWidth;
  static double h(double height) => height * blocHeight;

  static double sp(double fontSize) =>
      fontSize * blocWidth * textScaler.scale(fontSize) / fontSize;

  static double scaledSp(double fontSize) =>
      textScaler.scale(fontSize * blocWidth);
}
