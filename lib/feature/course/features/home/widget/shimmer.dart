import 'package:flutter/material.dart';
import 'package:peace_radio/feature/course/utils/helper/shimmer.dart';

class HomeShimmer extends StatelessWidget {
  const HomeShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.sizeOf(context).width;
    return Padding(
      padding: const EdgeInsets.all(12),
      child: SingleChildScrollView(
        child: Column(
          spacing: 10,
          children: [
            const Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                BoxPlaceHolder(height: 20, width: 100),
                BoxPlaceHolder(height: 20, width: 100),
              ],
            ),
            ...List.generate(
              2,
                  (index) =>
              const BoxPlaceHolder(height: 70, width: double.maxFinite),
            ),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: List.generate(
                  2,
                      (index) =>
                      BoxPlaceHolder(height: 150, width: screenWidth - 25),
                ),
              ),
            ),
            const Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                BoxPlaceHolder(height: 20, width: 100),
                BoxPlaceHolder(height: 20, width: 100),
              ],
            ),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: List.generate(
                  2,
                      (index) =>
                      BoxPlaceHolder(height: 200, width: screenWidth - 25),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
