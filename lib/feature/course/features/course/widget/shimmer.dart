import 'package:flutter/material.dart';
import 'package:peace_radio/feature/course/utils/helper/shimmer.dart';

class CourseScreenShimmer extends StatelessWidget {
  const CourseScreenShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: SingleChildScrollView(
          child: Column(
            spacing: 15,
            children: [
              // app bar
              const Row(
                children: [
                  BoxPlaceHolder(height: 35, width: 35),
                  SizedBox(width: 10),
                  BoxPlaceHolder(height: 20, width: 150),
                ],
              ),
              // video player
              BoxPlaceHolder(
                height: MediaQuery.sizeOf(context).height * 0.2,
                width: double.maxFinite,
              ),
              // tabs
              const SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    BoxPlaceHolder(height: 35, width: 100),
                    BoxPlaceHolder(height: 35, width: 100),
                    BoxPlaceHolder(height: 35, width: 100),
                  ],
                ),
              ),
              // content card
              ...List.generate(
                10,
                (index) =>
                    const BoxPlaceHolder(height: 50, width: double.maxFinite),
              ),
            ],
          ),
        ),
      ),
    );
  }
}



