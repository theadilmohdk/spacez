// import 'package:flutter/material.dart';
// import 'package:get/get.dart';

// import 'package:peace_radio/feature/course/core/widget/see_all_widget.dart';
// import 'package:peace_radio/feature/course/features/course/view/course_screen.dart';
// import 'package:peace_radio/feature/course/features/home/model/home_model.dart';
// import 'package:peace_radio/feature/course/features/home/widget/paid_card_widget.dart';
// import 'package:peace_radio/feature/course/features/paid_course/view/paid_course_screen.dart';

// class HomePaidCourse extends StatelessWidget {
//   final List<HomePaidCourseModel> courses;

//   const HomePaidCourse({super.key, required this.courses});

//   @override
//   Widget build(BuildContext context) {
//     return Column(
//       children: [
//         SeeAllWidget(
//           title: 'Paid Courses',
//           onTap: () {
//             Get.toNamed(PaidCourseScreen.route);
//           },
//         ),
//         const SizedBox(height: 15),
//         SizedBox(
//           height: MediaQuery.sizeOf(context).height * 0.3,
//           child: ListView.builder(
//             scrollDirection: Axis.horizontal,
//             itemCount: courses.length,
//             physics: const BouncingScrollPhysics(),
//             itemBuilder:
//                 (context, index) => Padding(
//                   padding: const EdgeInsets.only(right: 12.0),
//                   child: InkWell(
//                     onTap: () {
//                       int id = courses[index].id ?? 0;
//                       Get.toNamed(
//                         CourseScreen.route,
//                         arguments:  {
//                           "course_id":id
//                         },
//                       );
//                     },
//                     child: PaidCardWidget(course: courses[index]),
//                   ),
//                 ),
//           ),
//         ),
//         // SingleChildScrollView(
//         //   scrollDirection: Axis.horizontal,
//         //   child: Row(
//         //     children: List.generate(
//         //       courses.length,
//         //       (index) => PaidCardWidget(course: courses[index]),
//         //     ),
//         //   ),
//         // ),
//       ],
//     );
//   }
// }
