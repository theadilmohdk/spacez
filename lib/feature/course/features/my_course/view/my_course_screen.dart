import 'package:flutter/material.dart';
import 'package:peace_radio/feature/course/core/theme/app_color.dart';
import 'package:peace_radio/feature/course/features/my_course/widget/my_course_completed_tab_view.dart';
import 'package:peace_radio/feature/course/features/my_course/widget/my_course_enrolled_tab_view.dart';
import 'package:peace_radio/feature/course/utils/constant/default.dart';

class MyCourseScreen extends StatelessWidget {
  const MyCourseScreen({super.key});

  static const String route = '/my-course-screen';

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        backgroundColor: Colors.grey.shade50,
        appBar: AppBar(
          title: const Text(
            'My Courses',
            style: TextStyle(
              fontWeight: FontWeight.w600,
              fontSize: 20,
            ),
          ),
          backgroundColor: AppColors.primary,
          foregroundColor: AppColors.onPrimary,
          centerTitle: true,
          elevation: 0,
          shape: const RoundedRectangleBorder(
            borderRadius: BorderRadius.vertical(
              bottom: Radius.circular(20),
            ),
          ),
        ),
        body: Column(
          children: [
            // Tab Bar Section
            Container(
              margin: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: Default.borderRadius8,
                boxShadow: [
                  const BoxShadow(
                    color: Colors.black12,
                    blurRadius: 10,
                    offset: Offset(0, 2),
                  ),
                ],
              ),
              child: TabBar(
                dividerHeight: 0,
                indicatorSize: TabBarIndicatorSize.tab,
                labelColor: AppColors.onPrimary,
                unselectedLabelColor: AppColors.primary,
                labelStyle: const TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                ),
                unselectedLabelStyle: const TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w500,
                ),
                indicator: BoxDecoration(
                  borderRadius: Default.borderRadius8,
                  color: AppColors.primary,
                  boxShadow: [
                    BoxShadow(
                      color: AppColors.primary.withAlpha(60),
                      blurRadius: 8,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                splashBorderRadius: Default.borderRadius8,
                tabs: const [
                  Tab(
                    height: 45,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.school_outlined, size: 18),
                        SizedBox(width: 8),
                        Text('Enrolled'),
                      ],
                    ),
                  ),
                  Tab(
                    height: 45,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.check_circle_outline, size: 18),
                        SizedBox(width: 8),
                        Text('Completed'),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            // Tab Bar View Section
            const Expanded(
              child: Padding(
                padding: EdgeInsets.all(12.0),
                child: TabBarView(
                  children: [
                    MyCourseEnrolledTabView(),
                    MyCourseCompletedTabView(),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}