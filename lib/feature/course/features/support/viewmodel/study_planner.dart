import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:peace_radio/feature/course/features/support/model/study_planner_type_model.dart';
import 'package:peace_radio/feature/course/features/support/repository/support_repository.dart';

import '../model/my_active_course_list_model.dart';
import '../model/study_planner_model.dart';

final myActiveCourseProvider =
    FutureProvider.autoDispose<List<MyActiveCourseListModel>>((ref) async {
      final repo = ref.watch(supportRepositoryProvider);
      final result = await repo.getActiveCourseList();
      return result.when(
        success: (data) => data,
        failure: (error) => throw error,
      );
    });

final getStudyPlannersProvider = FutureProvider<List<StudyPlannerModel>>((
  ref,
) async {
  final repo = ref.watch(supportRepositoryProvider);
  final result = await repo.getSavedStudyPlanner();
  return result.when(success: (data) => data, failure: (error) => throw error);
});

final getStudyPlannerTypeProvider = FutureProvider<List<StudyPlannerTypeModel>>(
  (ref) async {
    final repo = ref.watch(supportRepositoryProvider);
    final result = await repo.getStudyPlannerType();
    return result.when(
      success: (data) => data,
      failure: (error) => throw error,
    );
  },
);
