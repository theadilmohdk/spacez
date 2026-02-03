import 'package:flutter/material.dart';
import 'package:peace_radio/feature/course/core/theme/app_color.dart';

class AppAppBar extends StatelessWidget {
  final bool showBack;
  final Widget? leading;
  final String title;
  final Widget? action;
  final Widget? child;
  final VoidCallback? onPressed;

  const AppAppBar({
    super.key,
    this.showBack = false,
    this.leading,
    required this.title,
    this.action,
    this.child,
    this.onPressed
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.maxFinite,
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        borderRadius: const BorderRadius.vertical(bottom: Radius.circular(25)),
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [AppColors.primary, AppColors.primary.withValues(alpha: 0.8)],
        ),
      ),
      child: SafeArea(
        bottom: false,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                showBack
                    ? BackButton(color: Colors.white,onPressed: onPressed,)
                    : leading ?? const SizedBox.shrink(),
                Flexible(
                  child: Text(
                    title,
                    overflow: TextOverflow.ellipsis,
                    maxLines: 1,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
                action ?? const SizedBox(width: 10,height: 40,),
              ],
            ),
            const SizedBox(height: 10),
            if (child != null) child??const SizedBox.shrink(),
          ],
        ),
      ),
    );
  }
}
