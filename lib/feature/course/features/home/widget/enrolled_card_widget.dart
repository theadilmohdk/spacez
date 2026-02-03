import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'package:peace_radio/feature/course/core/theme/app_color.dart';
import 'package:peace_radio/feature/course/features/course/view/course_screen.dart';
import 'package:peace_radio/feature/course/features/home/model/home_model.dart';
import 'package:peace_radio/feature/course/features/home/widget/live_course_alert.dart';
import 'package:peace_radio/feature/course/utils/constant/default.dart';

class EnrolledCardWidget extends StatelessWidget {
  final HomeEnrolledCourseModel course;

  const EnrolledCardWidget({super.key, required this.course});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        int id = course.id ?? 0;
        Get.toNamed(
          CourseScreen.route,
          arguments: {
            "course_id":id
          },
        );
      },
      child: Card(
        child: Padding(
          padding: const EdgeInsets.all(10.0),
          child: Row(
            children: [
              Container(
                height: MediaQuery.sizeOf(context).width * 0.16,
                width: MediaQuery.sizeOf(context).width * 0.16,
                decoration: BoxDecoration(
                  borderRadius: Default.borderRadius5,
                  image: DecorationImage(
                    fit: BoxFit.cover,
                    image: CachedNetworkImageProvider('${course.imageUrl}'),
                  ),
                ),
              ),
              const SizedBox(width: 15),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            '${course.courseName}',
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(fontSize: 16),
                          ),
                        ),
                        if(course.isChecked ==0) const LiveBlinkingAlert()
                      ],
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          getCourseStatus(course),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontSize: 14,
                            color: AppColors.secondaryTextColor,
                          ),
                        ),
                        Text(
                          '${course.percentage}%',
                          style: const TextStyle(
                            fontSize: 12,
                            color: AppColors.secondaryTextColor,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 5),
                    Container(
                      height: 5,
                      width: 250,
                      decoration: BoxDecoration(
                        borderRadius: Default.borderRadius8,
                        color: AppColors.secondaryAccentGrey,
                      ),
                      child: Stack(
                        children: [
                          AnimatedContainer(
                            duration: const Duration(milliseconds: 300),
                            width: (course.percentage! / 100) * 300,
                            decoration: BoxDecoration(
                              color: AppColors.primary,
                              borderRadius: Default.borderRadius8,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  String getCourseStatus(HomeEnrolledCourseModel course){
    int total = course.totalModules ?? 0;
    int completed = course.completedModules ?? 0;
    int pending = total - completed;
    if(course.isChecked == 0){
      if(pending > 1){
        return '$pending classes to go';
      } else if(pending == 1){
        return 'Final Exam Pending';
      } else if(isDateIsPassed(course.certificateDate)){
        return 'Certificate Published';
      } else if(isDateIsPassed(course.resultDate)){
        return 'Result Published';
      } else if(pending <= 0){
        return 'Result Awaiting';
      } else{
        return '$pending classes to go';
      }
    } else{
      if(course.nextModule?.moduleType == "Class"){
        return '$pending classes to go';
      } else{
        if(course.nextModule?.moduleType != null) {
          if(course.nextModule?.moduleType == 'Model' || course.nextModule?.moduleType == 'Final'){
            return "${course.nextModule?.moduleType ?? ""} Exam Pending";
          }else{
            return "${course.nextModule?.moduleType ?? ""} $pending Pending";
          }
        } else if(pending <=0){
          return "Course Completed";
        } else if(pending < 2){
          return 'Final Exam Pending';
        } else{
          return '$pending classes to go';
        }

      }
    }
  }

  bool isDateIsPassed(DateTime? date) {
    if (date == null) return false;
    final now = DateTime.now();
    return now.isAfter(date) || now.isAtSameMomentAs(date);
  }
}
