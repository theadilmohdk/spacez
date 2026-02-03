import 'package:flutter/material.dart';
import 'package:peace_radio/feature/course/core/widget/see_all_widget.dart';
import 'package:peace_radio/feature/course/features/home/widget/trending_card_widget.dart';

class HomeTrendingCourse extends StatelessWidget {
  final List<dynamic> courses;

  const HomeTrendingCourse({super.key, required this.courses});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SeeAllWidget(title: 'Trending Course', onTap: () {}),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: List.generate(5, (index) => const TrendingCardWidget()),
          ),
        ),
        const SizedBox(height: 15),
      ],
    );
  }
}
