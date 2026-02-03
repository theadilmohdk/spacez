import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:get/get.dart';

import 'package:peace_radio/feature/course/core/theme/app_color.dart';
import 'package:peace_radio/feature/course/core/widget/error_widget.dart';
import 'package:peace_radio/feature/course/core/widget/loader.dart';
import 'package:peace_radio/feature/course/features/course/view/course_screen.dart';
import 'package:peace_radio/feature/course/features/paid_course/viewmodel/paid_course_provder.dart';
import 'package:peace_radio/feature/course/features/paid_course/viewmodel/paid_course_state.dart';
import 'package:peace_radio/feature/course/features/playlist/widget/shimmer.dart';
import 'package:peace_radio/feature/course/utils/constant/app_strings.dart';
import 'package:peace_radio/feature/course/utils/constant/default.dart';

class PaidCourseScreen extends ConsumerStatefulWidget {
  const PaidCourseScreen({super.key});

  static const String route = '/paid-course-screen';

  @override
  ConsumerState<ConsumerStatefulWidget> createState() =>
      _PaidCourseScreenState();
}

class _PaidCourseScreenState extends ConsumerState<PaidCourseScreen> {
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    _scrollController.addListener(_scrollListener);
    Future.microtask(() {
      ref.read(paidCourseProvider.notifier).fetchPaidCourse();
    });
    super.initState();
  }

  void _scrollListener() {
    if (_scrollController.position.pixels ==
        _scrollController.position.maxScrollExtent) {
      ref.read(paidCourseProvider.notifier).fetchPaidCourse();
    }
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(paidCourseProvider);
    return Scaffold(
      appBar: AppBar(title: const Text('Premium Course')),
      body: SafeArea(
        child: _buildBody(state),
      ),
    );
  }

  Widget _buildBody(PaidCourseState state) {
    if(state.isLoading && state.courseList.isEmpty){
      return const PlaylistTabViewShimmer();
    }
    if(state.hasError){
      return  MyErrorWidget(height: 250,error: AppStrings.defaultErrorMessage,
      onRetry: (){
        ref.read(paidCourseProvider.notifier).fetchPaidCourse();
      },
      );
    }
    if(state.courseList.isEmpty){
      return  const Center(
        child: Text('No Paid Course available for this moment'),
      );
    }
    else{
      return ListView.separated(
        itemCount: state.courseList.length,
        padding: const EdgeInsets.symmetric(horizontal: 12),
        separatorBuilder: (context, index) => const SizedBox(height: 10),
        itemBuilder: (context, index) {
          if (index < state.courseList.length) {
            final course = state.courseList[index];
            return InkWell(
              onTap: () {
                Get.toNamed(
                  CourseScreen.route,
                  arguments: {
                    "course_id":course.id
                  },
                );
              },
              child: Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  borderRadius: Default.borderRadius8,
                  color: Colors.white,
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      height: MediaQuery.sizeOf(context).width*0.25,
                      width: MediaQuery.sizeOf(context).width*0.25,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(8),
                        image: DecorationImage(
                          fit: BoxFit.cover,
                          image: CachedNetworkImageProvider(course.imageUrl ?? '')
                        )
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Column(
                        spacing: 5,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            '${course.courseName}',
                            style: TextTheme.of(context).titleMedium,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),

                          Text(
                            '${course.scholar}',
                            style: const TextStyle(fontSize: 14),
                          ),

                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 2),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(5),
                              color: const Color(0XFFFAF4E1),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                const Icon(
                                  Icons.star,
                                  color: Color(0XFFFFC403),
                                  size: 14,
                                ),
                                Text(
                                  '${course.averageRating?.toStringAsFixed(1)}',
                                  style: const TextStyle(
                                    color: Color(0XFFFFC403),
                                    fontSize: 14,
                                  ),
                                ),
                              ],
                            ),
                          ),

                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 2),
                            decoration: BoxDecoration(
                              borderRadius: Default.borderRadius5,
                              color: AppColors.primary,
                            ),
                            child: Center(
                              child: Text(
                                '₹ ${course.price}/-',
                                style: const TextStyle(
                                  color: AppColors.onPrimary,
                                  fontSize: 14,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            );
          } else {
            return const Loader();
          }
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
