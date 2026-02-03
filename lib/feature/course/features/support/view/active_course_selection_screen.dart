import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:peace_radio/feature/course/core/theme/app_color.dart';
import 'package:peace_radio/feature/course/core/widget/error_widget.dart';
import 'package:peace_radio/feature/course/core/widget/loader.dart';
import 'package:peace_radio/feature/course/features/support/model/study_planner_type_model.dart';
import 'package:peace_radio/feature/course/features/support/viewmodel/study_planner.dart';
import 'package:peace_radio/feature/course/features/support/widget/alarm_bottom_sheet.dart';
import 'package:peace_radio/feature/course/utils/constant/default.dart';

class ActiveCourseSelectionScreen extends ConsumerWidget {
  final List<StudyPlannerTypeModel> type;
  const ActiveCourseSelectionScreen({super.key, required this.type});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final course = ref.watch(myActiveCourseProvider);
    return Scaffold(
      appBar: AppBar(
        title: const Text('Active Course'),
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
      ),
      body: course.when(
        data: (data) {
          return SafeArea(
            child: ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: data.length,
              itemBuilder: (context, index) {
                final course = data[index];
                return Container(
                  margin: const EdgeInsets.only(bottom: 12),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.grey.withAlpha(55),
                        blurRadius: 8,
                        offset: const Offset(0, 2),
                      ),
                    ],
                  ),
                  child: ListTile(
                    contentPadding: const EdgeInsets.all(16),
                    leading: ClipRRect(
                      borderRadius: BorderRadius.circular(10),
                      child: Image.network(
                        course.imageUrl ?? '',
                        width: 50,
                        height: 50,
                        fit: BoxFit.cover,
                        errorBuilder:
                            (context, error, stackTrace) => Container(
                              width: 50,
                              height: 50,
                              decoration: BoxDecoration(
                                color: AppColors.primary.withAlpha(55),
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: const Icon(
                                Icons.book,
                                color: AppColors.primary,
                                size: 24,
                              ),
                            ),
                      ),
                    ),
                    title: Text(
                      course.courseName ?? '',
                      style: const TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize: 16,
                      ),
                    ),
                    trailing: const Icon(
                      Icons.arrow_forward_ios,
                      color: AppColors.primary,
                      size: 16,
                    ),
                    onTap: () {
                      Default.defaultBottomSheet(
                        context: context,
                        initial: 0.9,
                        child: AlarmBottomSheet(
                          courseId: course.id ?? 0,
                          courseName: course.courseName ?? '',
                          type: type,
                        ),
                      );
                    },
                  ),
                );
              },
            ),
          );
        },
        error: (error, stackTrace) => MyErrorWidget(height: 250,error: error.toString(), onRetry: (){
          ref.invalidate(myActiveCourseProvider);
        },),
        loading: () => const Loader(),
      ),
    );
  }
}
