import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:get/get.dart';

import 'package:peace_radio/feature/course/core/theme/app_color.dart';
import 'package:peace_radio/feature/course/core/widget/error_widget.dart';
import 'package:peace_radio/feature/course/features/course/view/course_screen.dart';
import 'package:peace_radio/feature/course/features/home/widget/live_course_alert.dart';
import 'package:peace_radio/feature/course/features/my_course/model/my_course_base_model.dart';
import 'package:peace_radio/feature/course/features/my_course/viewmodel/my_course_provider.dart';
import 'package:peace_radio/feature/course/utils/constant/default.dart';
import 'package:peace_radio/feature/course/utils/helper/shimmer.dart';

class MyCourseEnrolledTabView extends ConsumerWidget {
  const MyCourseEnrolledTabView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final provider = ref.watch(myOnGoingCourseProvider);
    return SafeArea(
      child: provider.when(
        data: (data) {
          return ListView.builder(
            itemCount: data.length,
            itemBuilder: (context, index) {
              return InkWell(
                onTap: () {
                  Get.toNamed(CourseScreen.route, arguments: {
                    "course_id":data[index].id ?? 1
                  });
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
                              image: CachedNetworkImageProvider(
                                '${data[index].imageUrl}',
                              ),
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
                                      '${data[index].courseName}',
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      style: const TextStyle(fontSize: 16),
                                    ),
                                  ),
                                  if(data[index].isChecked ==0) const LiveBlinkingAlert()
                                ],
                              ),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    getCourseStatus(data[index]),
                                    // '${(data[index].totalModules??0) - (data[index].completedModules??0)} classes to go',
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: const TextStyle(
                                      fontSize: 14,
                                      color: AppColors.secondaryTextColor,
                                    ),
                                  ),
                                  Text(
                                    '${data[index].percentage}%',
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
                                      width:
                                          (data[index].percentage! / 100) * 300,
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
            },
          );
        },
        error: (error, stackTrace) => MyErrorWidget(height: 250,error: error.toString(),
          onRetry: (){
            ref.invalidate(myOnGoingCourseProvider);
          }
        ),
        loading:
            () => ListView.builder(
              itemCount: 5,
              itemBuilder:
                  (context, index) => const Padding(
                    padding: EdgeInsets.all(10.0),
                    child: BoxPlaceHolder(height: 100, width: double.maxFinite),
                  ),
            ),
      ),
    );
  }

  String getCourseStatus(MyCourseBaseModel course){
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
      if(pending <=0){
        return "Course Completed";
      } else if(pending < 2){
        return 'Final Exam Pending';
      } else{
        return '$pending classes to go';
      }
    }
    // if((course.totalModules ?? 0) - (course.completedModules ?? 0) <= 0 && course.isChecked == 0 && getDifference(course.endDate)){
    //   return 'Result Published';
    // } else if((course.totalModules ?? 0) - (course.completedModules ?? 0) <= 0 && course.isChecked == 0){
    //   return 'Result awaiting';
    // } else if((course.totalModules ?? 0) - (course.completedModules ?? 0) < 2){
    //   return 'Final Exam Pending';
    // } else{
    //   return '${(course.totalModules??0) - (course.completedModules??0)} classes to go';
    // }
  }

  bool isDateIsPassed(DateTime? date) {
    if (date == null) return false;
    final now = DateTime.now();
    return now.isAfter(date) || now.isAtSameMomentAs(date);
  }

  // bool getDifference(DateTime? date){
  //   if(date == null) {
  //     return false;
  //   }else{
  //     return date.difference(DateTime.now()).isNegative;
  //   }
  // }
}
