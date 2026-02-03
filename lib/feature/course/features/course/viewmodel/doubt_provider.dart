import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:peace_radio/feature/course/features/course/model/doubt.dart';
import 'package:peace_radio/feature/course/features/course/repository/course_repository.dart';
import 'package:peace_radio/feature/course/utils/helper/helper.dart';

final courseDoubtProvider = StateNotifierProvider.autoDispose
    .family<DoubtNotifier, List<CourseDoubtModel>, int>((ref, courseId) {
      final repo = ref.watch(courseRepositoryProvider);
      return DoubtNotifier(repo, courseId);
    });

class DoubtNotifier extends StateNotifier<List<CourseDoubtModel>> {
  final CourseRepository _repository;
  final int courseId;

  DoubtNotifier(this._repository, this.courseId) : super([]){
    fetchDoubts();
  }

  Future<void> fetchDoubts() async {
    final result = await _repository.fetchCourseDoubts(courseId);
    result.when(
      success: (data) {
        state = data;
      },
      failure: (error) => Helper.showSheet(message: error,failure: true)
    );
  }

  Future<String> askDoubt(String doubt) async {
    final result = await _repository.askDoubt(doubt, courseId);
    return result.when(success: (data) {
      fetchDoubts();
      return data;
    }, failure: (error) => error);
  }
}
