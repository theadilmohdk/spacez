import 'package:flutter/material.dart';
import 'package:peace_radio/feature/course/core/theme/app_color.dart';
import 'package:peace_radio/feature/course/utils/constant/default.dart';

class MyButton extends StatelessWidget {
  final VoidCallback? onTap;
  final Widget? child;
  final String label;
  final Widget? icon;
  final Color backgroundColor;
  final Color foregroundColor;
  final double width;

  const MyButton({
    super.key,
    required this.onTap,
    required this.label,
    this.icon,
    this.backgroundColor = AppColors.primary,
    this.foregroundColor = AppColors.onPrimary,
    this.width = double.maxFinite,
    this.child,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width,
      child: ElevatedButton.icon(
        style: ElevatedButton.styleFrom(
          backgroundColor: backgroundColor,
          foregroundColor: foregroundColor,
          padding: const EdgeInsets.symmetric(vertical: 8),
          animationDuration: const Duration(milliseconds: 300),
          shape: RoundedRectangleBorder(borderRadius: Default.borderRadius8),
        ),
        onPressed: onTap,
        label: child ??
            Text(
              label,
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
            ),
        icon: icon,
      ),
    );
  }
}
