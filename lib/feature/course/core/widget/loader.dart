import 'package:flutter/material.dart';
import 'package:peace_radio/feature/course/core/theme/app_color.dart';

class Loader extends StatelessWidget {
  const Loader({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: CircularProgressIndicator.adaptive(
        valueColor: AlwaysStoppedAnimation<Color?>(AppColors.primary),
      ),
    );
  }
}
