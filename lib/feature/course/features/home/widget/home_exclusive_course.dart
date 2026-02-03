import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'package:peace_radio/feature/course/core/widget/see_all_widget.dart';
import 'package:peace_radio/feature/course/features/course/view/course_screen.dart';
import 'package:peace_radio/feature/course/features/home/widget/exclusive_card_widget.dart';

class HomeExclusiveCourse extends StatelessWidget {
  final List<Map<String, dynamic>> courses;
  final String title;
  final VoidCallback? onTap;

  const HomeExclusiveCourse({super.key, required this.courses, required this.title, this.onTap});
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const SizedBox(height: 20),
        SeeAllWidget(
          title: title,
          onTap: onTap,
          showMore: onTap != null,
        ),
        const SizedBox(height: 15),
        SizedBox(
          height: 200,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: courses.length,
            physics: const BouncingScrollPhysics(),
            itemBuilder:
                (context, index) => Padding(
                  padding: const EdgeInsets.only(right: 12.0),
                  child: InkWell(
                    onTap: () {
                      int id = courses[index]['id']!;
                      Get.toNamed(CourseScreen.route, arguments: {
                        "course_id":id
                      });
                    },
                    child: ExclusiveCardWidget(course: courses[index]),
                  ),
                ),
          ),
        ),
        const SizedBox(height: 20),
      ],
    );
  }
}
