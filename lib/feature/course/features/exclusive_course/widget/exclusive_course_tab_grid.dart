import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:get/get.dart';

import 'package:peace_radio/feature/course/core/theme/app_color.dart';
import 'package:peace_radio/feature/course/core/widget/error_widget.dart';
import 'package:peace_radio/feature/course/core/widget/shimmer.dart';
import 'package:peace_radio/feature/course/features/course/view/course_screen.dart';
import 'package:peace_radio/feature/course/features/exclusive_course/viewmodel/exclusive_course_provider.dart';
import 'package:peace_radio/feature/course/utils/constant/app_strings.dart';
import 'package:peace_radio/feature/course/utils/constant/default.dart';

class ExclusiveCourseTabGrid extends ConsumerStatefulWidget {
  final String value;

  const ExclusiveCourseTabGrid({super.key, required this.value});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() =>
      _ExclusiveCourseTabGridState();
}

class _ExclusiveCourseTabGridState
    extends ConsumerState<ExclusiveCourseTabGrid> {
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_scrollListener);
    Future.microtask(() => ref.read(exclusiveCourseProvider(widget.value).notifier).fetchCourseList());
  }

  void _scrollListener() {
    if (_scrollController.position.pixels == _scrollController.position.maxScrollExtent) {
      ref.read(exclusiveCourseProvider(widget.value).notifier).fetchCourseList();
    }
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(exclusiveCourseProvider(widget.value));

    if(state.isLoading && state.courseList.isEmpty){
      return const GridShimmer();
    }
    if(state.hasError){
      return ListView(
        children: [
          SizedBox(height: MediaQuery.of(context).size.height*0.1),
           MyErrorWidget(height: 200,error: AppStrings.defaultErrorMessage,
          onRetry: (){
            ref.read(exclusiveCourseProvider(widget.value).notifier).fetchCourseList();
          },
          )
        ],
      );
    }
    if(state.courseList.isEmpty){
      return const Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.school_outlined,
              size: 50,
              color: AppColors.secondaryGrey,
            ),
            SizedBox(height: 10),
            Text('No Courses available'),
          ],
        ),
      );
    }
    else{
      return GridView.builder(
        padding: const EdgeInsets.all(12),
        shrinkWrap: true,
        controller: _scrollController,
        itemCount: state.courseList.length,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          mainAxisSpacing: 5,
          crossAxisSpacing: 5,
          childAspectRatio: 0.75,
        ),
        itemBuilder: (context, index) {
          final course = state.courseList[index];
          return InkWell(
              onTap: () {
                int id= course.id ?? 0;
                Get.toNamed(CourseScreen.route, arguments: {
                  "course_id":id
                });
              },
              child: Card(
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Stack(
                    children: [
                      Column(
                        spacing: 3,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                            child: Container(
                              width: double.maxFinite,
                              height: double.maxFinite,
                              decoration: BoxDecoration(
                                  borderRadius: Default.borderRadius8,
                                  image: DecorationImage(
                                      fit: BoxFit.cover,
                                      image: CachedNetworkImageProvider(course.imageUrl??'https://prmsv2.peaceradio.com/course/course_master/1741521039.jpg'))
                              ),
                            ),
                          ),
                          Row(
                            children: [
                              const Icon(
                                Icons.star_half_outlined,
                                color: Colors.amber,
                                size: 16,
                              ),
                              const SizedBox(width: 5),
                              Text(course.averageRating! <=0.0 ? '5.0': course.averageRating!.toStringAsFixed(1)),
                              const Spacer(),
                              Text(
                                '${course.totalModules} Classes',
                                style: const TextStyle(
                                  color: AppColors.subtitleColor,
                                ),
                              ),
                            ],
                          ),
                          Text(
                            '${course.courseName}',
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          Text(
                            '${course.scholar}',
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w300,
                            ),
                          ),
                        ],
                      ),
                      if(course.isChecked == 0) Align(
                        alignment: Alignment.topRight,
                        child:  Container(
                          padding: const EdgeInsets.symmetric(horizontal: 5,vertical: 2),
                          decoration: BoxDecoration(
                            color: Colors.red,
                            borderRadius: BorderRadius.circular(5),
                          ),
                          child: const Text(
                            'LIVE',
                            style: TextStyle(
                                fontSize: 12,
                                color: Colors.white,
                                fontWeight: FontWeight.w600
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
        },
      );
    }
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }
}
