import 'package:flutter/material.dart';
import 'package:peace_radio/feature/course/utils/helper/shimmer.dart';

class GridShimmer extends StatelessWidget {
  const GridShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      itemCount: 12,
      shrinkWrap: true,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisSpacing: 5,
        crossAxisSpacing: 5,
        childAspectRatio: 0.80,
      ),
      itemBuilder: (context, index) {
        return const Card(
          child: Padding(
            padding: EdgeInsets.all(8.0),
            child: Column(
              spacing: 10,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: BoxPlaceHolder(height: 100, width: double.maxFinite),
                ),
                BoxPlaceHolder(height: 15, width: 80),
                BoxPlaceHolder(height: 15, width: 50),
              ],
            ),
          ),
        );
      },
    );
  }
}