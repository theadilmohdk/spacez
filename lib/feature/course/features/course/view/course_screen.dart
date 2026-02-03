import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:get/get.dart';
import 'package:peace_radio/feature/course/core/routes/app_routes.dart';
import 'package:peace_radio/feature/course/core/widget/error_widget.dart';
import 'package:peace_radio/feature/course/features/course/view/course_screen_view.dart';
import 'package:peace_radio/feature/course/features/course/viewmodel/course_provider.dart';
import 'package:peace_radio/feature/course/features/course/widget/shimmer.dart';

class CourseScreen extends ConsumerWidget {
  final int courseId;

  const CourseScreen({super.key, required this.courseId});

  static const String route = '/course-screen';

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    debugPrint('==================COURSE ID =$courseId ============ ');

    final provider = ref.watch(courseProvider(courseId.toString()));

    return WillPopScope(
      onWillPop: () async {
        if (Navigator.canPop(context)) {
          return true;
        } else {
          Get.offAllNamed(AppRoutes.dashboard);
          return false;
        }
      },
      child: Scaffold(
        body: provider.when(
          data: (data) {
            return CourseScreenView(
              isExclusive: data['is_checked'] == 1,
              isEnrolled: data['is_enrolled'] != "0",
              course: data,
              isLive: data['is_checked'] == 0,
              isOnGoing: data['user_course_status'] == 'ongoing',
              isPaid: data['group_type'] == 'paid',
              isCompleted: data['user_course_status'] == 'completed',
            );
          },
          error: (error, stackTrace) {
            Future.delayed(const Duration(seconds: 3), () {
              if (Navigator.canPop(context)) {
                Navigator.pop(context);
              }
            });
            return ListView(
              physics: const AlwaysScrollableScrollPhysics(),
              children: [
                SizedBox(height: MediaQuery.of(context).size.height * 0.2),
                MyErrorWidget(error: error.toString(), height: 250, onRetry: (){
                  ref.invalidate(courseProvider(courseId.toString()));
                },),
              ],
            );
          },
          loading: () => const SafeArea(child: CourseScreenShimmer()),
        ),
      ),
    );
  }
}
