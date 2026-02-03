import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:peace_radio/feature/course/features/my_course/model/my_course_base_model.dart';
import 'package:peace_radio/feature/course/features/my_course/repository/course_repository.dart';

final myOnGoingCourseProvider =
    FutureProvider.autoDispose<List<MyCourseBaseModel>>((ref) async {
      final repo = ref.watch(myCourseRepositoryProvider);
      final result = await repo.fetchOnGoingCourses();
      return result.when(
        success: (data) => data,
        failure: (error) => throw error,
      );
    });
final myCompletedCourseProvider =
    FutureProvider.autoDispose<List<MyCourseBaseModel>>((ref) async {
      final repo = ref.watch(myCourseRepositoryProvider);
      final result = await repo.fetchCompletedCourses();
      return result.when(
        success: (data) => data,
        failure: (error) => throw error,
      );
    });
