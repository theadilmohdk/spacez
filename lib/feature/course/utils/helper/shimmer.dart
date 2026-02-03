import 'package:flutter/material.dart';
import 'package:peace_radio/feature/course/core/theme/app_color.dart';
import 'package:shimmer/shimmer.dart';

class BoxPlaceHolder extends StatelessWidget {
  final double height;
  final double width;
  const BoxPlaceHolder({super.key, required this.height, required this.width});

  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      baseColor: AppColors.baseColor,
      highlightColor: AppColors.highlightColor,
      child: Container(
        height: height,
        width: width,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(8.0),
        ),
      ),
    );
  }
}

class CirclePlaceHolder extends StatelessWidget {
  final double radius;
  const CirclePlaceHolder({super.key, required this.radius});

  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      baseColor: AppColors.baseColor,
      highlightColor: AppColors.highlightColor,
      child: CircleAvatar(radius: radius),
    );
  }
}
