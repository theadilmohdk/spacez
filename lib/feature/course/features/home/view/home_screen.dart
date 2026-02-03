import 'dart:io';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

import 'package:peace_radio/feature/course/core/provider/user_profile_provider.dart';
import 'package:peace_radio/feature/course/core/theme/app_color.dart';
import 'package:peace_radio/feature/course/core/widget/error_widget.dart';
import 'package:peace_radio/feature/course/core/widget/loader.dart';
import 'package:peace_radio/feature/course/core/widget/my_carousel_slider.dart';
import 'package:peace_radio/feature/course/core/widget/see_all_widget.dart';
import 'package:peace_radio/feature/course/features/exclusive_course/view/exclusive_course_screen.dart';
import 'package:peace_radio/feature/course/features/home/model/home_model.dart';
import 'package:peace_radio/feature/course/features/home/viewmodel/home_provider.dart';
import 'package:peace_radio/feature/course/features/home/widget/home_enrolled_course.dart';
import 'package:peace_radio/feature/course/features/home/widget/home_exclusive_course.dart';
import 'package:peace_radio/feature/course/features/home/widget/shimmer.dart';
import 'package:peace_radio/feature/course/features/paid_course/view/paid_course_screen.dart';
import 'package:peace_radio/feature/course/features/profile/view/profile_screen.dart';
import 'package:peace_radio/feature/course/features/search/view/search_screen.dart';
import 'package:peace_radio/feature/course/utils/extension/string.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  // For dimissing flutter view in iOS
  static const _platform = MethodChannel('com.peace_radio_module/helper');

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // NotificationService.requestPermission();
    final provider = ref.watch(homeProvider);
    return Scaffold(
      // appBar: _buildAppBar(context),
      body: RefreshIndicator(
        onRefresh: () async {
          ref.invalidate(homeProvider);
        },
        child: Column(
          children: [
            _buildAppBar(context),
            provider.when(
              data: (data) {
                // List<String> name = data.keys.toList();
                final values = data.values.toList();
                List<Widget> sections = [];

                data.forEach((key, value) {
                  if (key == 'Entrolled course') return;
                  if (value is List) {
                    if (value.isEmpty) return;
                    sections.add(newSection(key, value));
                  }
                });
                return Expanded(
                  child: SingleChildScrollView(
                    child: Column(
                      children: [
                        if ((values.first is List) && values.first.isEmpty)
                          const Padding(
                            padding: EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 10,
                            ),
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                SeeAllWidget(
                                  title: 'Enrolled Courses',
                                  showMore: false,
                                ),
                                SizedBox(height: 20),
                                Text(
                                  'You haven\'t enrolled in any courses yet.',
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                    fontSize: 16,
                                    color: Colors.grey,
                                  ),
                                ),
                                SizedBox(height: 20),
                              ],
                            ),
                          ),
                        if ((values.first is List) && values.first.isNotEmpty)
                          Padding(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 10,
                            ),
                            child: HomeEnrolledCourse(
                              enrolledCourse:
                                  List<HomeEnrolledCourseModel>.from(
                                    values.first.map(
                                      (e) =>
                                          HomeEnrolledCourseModel.fromJson(e),
                                    ),
                                  ),
                            ),
                          ),
                        Consumer(
                          builder: (context, ref, child) {
                            final sliders = ref.watch(homeSliderProvider);
                            return sliders.when(
                              data: (data) => MyCarouselSlider(images: data),
                              error:
                                  (error, stackTrace) => Text(error.toString()),
                              loading: () => const SizedBox.shrink(),
                            );
                          },
                        ),
                        ...sections,
                      ],
                    ),
                  ),
                );
              },
              error: (error, stackTrace) {
                return ListView(
                  physics: const AlwaysScrollableScrollPhysics(),
                  children: [
                    SizedBox(height: MediaQuery.of(context).size.height * 0.2),
                    MyErrorWidget(height: 250, error: error.toString(),
                      onRetry: () {
                        ref.invalidate(homeProvider);
                      },
                    ),
                  ],
                );
              },
              loading: () => const HomeShimmer(),
            ),
          ],
        ),
      ),
    );
  }

  Widget newSection(String categoryName, List<dynamic> courses) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      child: HomeExclusiveCourse(
        courses: List<Map<String, dynamic>>.from(courses),
        title: categoryName,
        onTap: buildTapFunction(categoryName),
      ),
    );
  }

  VoidCallback? buildTapFunction(String title) {
    if (title == 'Courses') {
      return () => Get.toNamed(ExclusiveCourseScreen.route);
    } else if (title == 'Premium course') {
      return () => Get.toNamed(PaidCourseScreen.route);
    } else {
      return null;
    }
  }

  Widget _profilePhoto() {
    return Consumer(
      builder: (context, ref, child) {
        final user = ref.watch(userProfileProvider);
        return user.when(
          data:
              (data) => Padding(
                padding: const EdgeInsets.only(left: 10.0),
                child: CircleAvatar(
                  backgroundImage: NetworkImage(
                    data.photoUrl != false
                        ? data.photoUrl
                        : 'https://img.freepik.com/free-vector/blue-circle-with-white-user_78370-4707.jpg',
                  ),
                ),
              ),
          error: (error, stackTrace) => const SizedBox.shrink(),
          loading: () => const Loader(),
        );
      },
    );
  }

  Widget _welcomeText() {
    return Consumer(
      builder: (context, ref, child) {
        final user = ref.watch(userProfileProvider);
        return user.when(
          data:
              (data) => Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '${data.name}'.capitalizeFist(),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 3),
                  Text(
                    '# ${data.rollNumber}',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(fontSize: 14, color: Colors.white),
                  ),
                ],
              ),
          error: (error, stackTrace) => const SizedBox.shrink(),
          loading: () => const Loader(),
        );
      },
    );
  }

  Widget _buildAppBar(BuildContext context) {
    if (Platform.isAndroid) {
      return Container(
        width: double.maxFinite,
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          borderRadius: const BorderRadius.vertical(
            bottom: Radius.circular(25),
          ),
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              AppColors.primary,
              AppColors.primary.withValues(alpha: 0.8),
            ],
          ),
        ),
        child: SafeArea(
          bottom: false,
          child: Row(
            children: [
              GestureDetector(
                onTap: () {
                  Get.toNamed(ProfileScreen.route);
                },
                child: _profilePhoto(),
              ),
              const SizedBox(width: 10),
              _welcomeText(),
              const Spacer(),
              Padding(
                padding: const EdgeInsets.only(right: 15.0),
                child: IconButton(
                  onPressed: () {
                    Get.toNamed(SearchScreen.route);
                  },
                  icon: const Icon(Icons.search, size: 28, color: Colors.white),
                ),
              ),
            ],
          ),
        ),
      );
    } else {
      return Container(
        width: double.maxFinite,
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          borderRadius: const BorderRadius.vertical(
            bottom: Radius.circular(25),
          ),
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              AppColors.primary,
              AppColors.primary.withValues(alpha: 0.8),
            ],
          ),
        ),
        child: SafeArea(
          bottom: false,
          child: Row(
            children: [
              InkWell(
                onTap: () {
                  // For dimissing flutter view in iOS
                  _platform.invokeMethod('dismissFlutter');
                },
                child: const Icon(CupertinoIcons.back, size: 28),
              ),
              const SizedBox(width: 10),
              GestureDetector(
                onTap: () {
                  Get.toNamed(ProfileScreen.route);
                },
                child: _profilePhoto(),
              ),
              const SizedBox(width: 10),
              _welcomeText(),
              const Spacer(),
              Padding(
                padding: const EdgeInsets.only(right: 15.0),
                child: IconButton(
                  onPressed: () {
                    Get.toNamed(SearchScreen.route);
                  },
                  icon: const Icon(Icons.search, size: 28, color: Colors.white),
                ),
              ),
            ],
          ),
        ),
      );
    }
  }
}
