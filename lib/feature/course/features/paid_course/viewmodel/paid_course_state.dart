import 'package:peace_radio/feature/course/features/paid_course/model/paid_course_model.dart';

class PaidCourseState {
  final List<PaidCourseModel> courseList;
  final bool isLoading;
  final bool hasError;
  final bool hasMore;
  final int page;

  PaidCourseState({
    required this.courseList,
    required this.isLoading,
    required this.hasError,
    required this.hasMore,
    required this.page,
  });

  PaidCourseState copyWith({
    List<PaidCourseModel>? courseList,
    bool? isLoading,
    bool? hasError,
    bool? hasMore,
    int? page,
  }) {
    return PaidCourseState(
      courseList: courseList ?? this.courseList,
      isLoading: isLoading ?? this.isLoading,
      hasError: hasError ?? this.hasError,
      hasMore: hasMore ?? this.hasMore,
      page: page ?? this.page,
    );
  }
}
