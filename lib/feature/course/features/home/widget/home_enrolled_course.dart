import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'package:peace_radio/feature/course/core/widget/see_all_widget.dart';
import 'package:peace_radio/feature/course/features/home/model/home_model.dart';
import 'package:peace_radio/feature/course/features/home/widget/enrolled_card_widget.dart';
import 'package:peace_radio/feature/course/features/my_course/view/my_course_screen.dart';

class HomeEnrolledCourse extends StatelessWidget {
  final List<HomeEnrolledCourseModel> enrolledCourse;

  const HomeEnrolledCourse({super.key, required this.enrolledCourse});

  @override
  Widget build(BuildContext context) {
    // List<HomeEnrolledCourseModel> courses = enrolledCourse.where((element) => (element.totalModules!) - (element.completedModules!) != 0,).toList();
    return Column(
      children: [
        SeeAllWidget(
          title: 'Enrolled Courses',
          onTap: () async {
            Get.toNamed(MyCourseScreen.route);
          },
        ),
        const SizedBox(height: 15),
        ...List.generate(
          enrolledCourse.length,
          (index) {
            return Padding(
              padding: const EdgeInsets.only(bottom: 10.0),
              child: EnrolledCardWidget(course: enrolledCourse[index]),
            );
          },
        ),
        const SizedBox(height: 20),
      ],
    );
  }
}
