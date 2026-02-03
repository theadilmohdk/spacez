// import 'package:cached_network_image/cached_network_image.dart';
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
//
// import 'package:peace_radio/feature/course/core/theme/app_color.dart';
// import 'package:peace_radio/feature/course/core/widget/see_all_widget.dart';
// import 'package:peace_radio/feature/course/features/course/view/course_screen.dart';
// import 'package:peace_radio/feature/course/features/home/model/home_model.dart';
//
// class HomeLiveCourse extends StatelessWidget {
//   final List<HomeLiveCourseModel> courses;
//   const HomeLiveCourse({super.key, required this.courses});
//
//   @override
//   Widget build(BuildContext context) {
//     return Column(
//       children: [
//         const SizedBox(height: 20),
//         SeeAllWidget(title: 'Live Courses', showMore: false, onTap: () {}),
//         const SizedBox(height: 15),
//         SizedBox(
//           height: MediaQuery.sizeOf(context).height * 0.2,
//           child: ListView.builder(
//             scrollDirection: Axis.horizontal,
//             itemCount: courses.length,
//             physics: const BouncingScrollPhysics(),
//             itemBuilder: (context, index) => InkWell(
//               onTap: () {
//                 int id = courses[index].id!;
//                 Get.toNamed(CourseScreen.route, arguments: id);
//               },
//               child: Container(
//                 width: MediaQuery.sizeOf(context).width * 0.4,
//                 margin: const EdgeInsets.only(right: 12.0),
//                 padding: const EdgeInsets.all(8),
//                 decoration: BoxDecoration(
//                     borderRadius: BorderRadius.circular(12),
//                     color: Colors.white,
//                     boxShadow: const [
//                       BoxShadow(
//                           color: Colors.grey,
//                           blurRadius: 8,
//                           offset: Offset(3, 3)
//                       )
//                     ]
//                 ),
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Expanded(
//                       child: CachedNetworkImage(
//                         width: double.maxFinite,
//                         fit: BoxFit.contain,
//                         imageUrl: '${courses[index].imageUrl}',
//                       ),
//                     ),
//                     const SizedBox(height: 5),
//                     Text(
//                       '${courses[index].courseName}',
//                       style: const TextStyle(
//                         fontWeight: FontWeight.w700,
//                         fontSize: 16,
//                         color: AppColors.primaryTextColor,
//                       ),
//                       maxLines: 1,
//                       overflow: TextOverflow.ellipsis,
//                     ),
//                     Text(
//                       '${courses[index].scholar}',
//                       style: const TextStyle(
//                         fontWeight: FontWeight.w300,
//                         fontSize: 14,
//                         color: AppColors.secondaryAccent,
//                       ),
//                       maxLines: 1,
//                       overflow: TextOverflow.ellipsis,
//                     ),
//                   ],
//                 ),
//               ),
//             ),
//           ),
//         ),
//       ],
//     );
//   }
// }
