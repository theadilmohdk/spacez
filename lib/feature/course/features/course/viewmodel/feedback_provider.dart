import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:peace_radio/feature/course/features/course/model/feedback.dart';
import 'package:peace_radio/feature/course/features/course/repository/course_repository.dart';

final courseFeedbackProvider = StateNotifierProvider.autoDispose.family<CourseFeedbackNotifier,List<CourseFeedBackModel>,int>((ref,courseId){
  final repo = ref.watch(courseRepositoryProvider);
  return CourseFeedbackNotifier(repo,courseId);
});


class CourseFeedbackNotifier extends StateNotifier<List<CourseFeedBackModel>>{
  final CourseRepository _repository;
  final int courseId;

  CourseFeedbackNotifier(this._repository, this.courseId) : super([]){
    fetchFeedbacks();
  }

  Future<void> fetchFeedbacks() async {
    final result = await _repository.fetchCourseFeedbacks(courseId);
    result.when(
      success: (data) => state = data,
      failure: (error) => throw error,
    );
  }

  Future<String> submitFeedback(String feedback, int rating) async {
    final result = await _repository.submitFeedback(feedback, rating, courseId);
    return result.when(success: (data) {
      fetchFeedbacks();

      return data;
    }, failure: (error) => error);
  }
}