import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:get/get.dart';
import 'package:peace_radio/feature/course/core/theme/app_color.dart';
import 'package:peace_radio/feature/course/core/widget/error_widget.dart';
import 'package:peace_radio/feature/course/core/widget/loader.dart';
import 'package:peace_radio/feature/course/features/support/model/study_planner_type_model.dart';
import 'package:peace_radio/feature/course/features/support/view/active_course_selection_screen.dart';
import 'package:peace_radio/feature/course/features/support/viewmodel/study_planner.dart';
import 'package:peace_radio/feature/course/features/support/widget/alarm_card.dart';

class StudyPlannerScreen extends ConsumerWidget {
  final List<StudyPlannerTypeModel> type;

  const StudyPlannerScreen({super.key, required this.type});

  static const String route = '/study-planner-screen';

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final planner = ref.watch(getStudyPlannersProvider);

    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
        centerTitle: true,
        title: const Text('Study Planner'),
      ),
      body: planner.when(
        data: (data) {
          if (data.isEmpty) {
            return Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.alarm, size: 64, color: Colors.grey[400]),
                  const SizedBox(height: 16),
                  Text(
                    'No  set yet',
                    style: TextStyle(
                      fontSize: 18,
                      color: Colors.grey[600],
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Tap the + button to create your first study planner',
                    style: TextStyle(fontSize: 14, color: Colors.grey[500]),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            );
          } else {
            return ListView.builder(
              shrinkWrap: true,
              padding: const EdgeInsets.all(16),
              itemCount: data.length,
              itemBuilder: (context, index) {
                final alarm = data[index];
                return AlarmCard(alarm: alarm, type: type);
              },
            );
          }
        },
        error: (error, stackTrace) {
          return MyErrorWidget(height: 250,error: error.toString(), onRetry: (){
            ref.invalidate(getStudyPlannersProvider);
          },);
        },
        loading: () => const Center(child: Loader()),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Get.to(() => ActiveCourseSelectionScreen(type: type));
        },
        backgroundColor: AppColors.primary,
        child: const Icon(Icons.add, color: Colors.white),
      ),
    );
  }
}
