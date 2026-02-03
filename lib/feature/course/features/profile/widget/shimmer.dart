import 'package:flutter/material.dart';
import 'package:peace_radio/feature/course/utils/helper/shimmer.dart';

class ProfileShimmer extends StatelessWidget {
  const ProfileShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Column(
        spacing: 5,
        mainAxisSize: MainAxisSize.min,
        children: [
          CirclePlaceHolder(radius: 50),
          BoxPlaceHolder(height: 20, width: 200)
        ],
      ),
    );
  }
}
