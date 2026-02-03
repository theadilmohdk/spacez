import 'package:flutter/material.dart';
import 'package:peace_radio/feature/course/core/theme/app_color.dart';

class SeeAllWidget extends StatelessWidget {
  final String title;
  final VoidCallback? onTap;
  final bool showMore;

  const SeeAllWidget({super.key, required this.title, this.onTap,  this.showMore=true});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w800),
        ),
        showMore?InkWell(
          onTap: onTap,
          child: const Text(
            'See All',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w800,
              color: AppColors.primary,
            ),
          ),
        ):const SizedBox.shrink(),
      ],
    );
  }
}
