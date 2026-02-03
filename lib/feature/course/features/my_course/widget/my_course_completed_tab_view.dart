import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:get/get.dart';

import 'package:peace_radio/feature/course/core/theme/app_color.dart';
import 'package:peace_radio/feature/course/core/widget/error_widget.dart';
import 'package:peace_radio/feature/course/features/course/view/course_screen.dart';
import 'package:peace_radio/feature/course/features/my_course/viewmodel/my_course_provider.dart';
import 'package:peace_radio/feature/course/utils/constant/default.dart';
import 'package:peace_radio/feature/course/utils/helper/shimmer.dart';

class MyCourseCompletedTabView extends ConsumerWidget {
  const MyCourseCompletedTabView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final provider = ref.watch(myCompletedCourseProvider);
    return SafeArea(
      child: provider.when(
        data: (data) {
          if(data.isEmpty){
            return const Center(
              child: Text('No Completed Course'),
            );
          }
          return ListView.builder(
            itemCount: data.length,
            itemBuilder: (context, index) {
              return InkWell(
                onTap: () {
                  Get.toNamed(CourseScreen.route, arguments: {
                    "course_id": data[index].id ?? 1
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
                                ],
                              ),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  const Text(
                                    'Course Completed',
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: TextStyle(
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
        error:
            (error, stackTrace) => MyErrorWidget(
              error: error.toString(),
              height: 250,
              onRetry: () {
                ref.invalidate(myCompletedCourseProvider);
              },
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
}
