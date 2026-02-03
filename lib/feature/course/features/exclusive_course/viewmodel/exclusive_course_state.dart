import 'package:peace_radio/feature/course/features/exclusive_course/model/exclusive_course_model.dart';

class ExclusiveCourseState {
  final List<ExclusiveCourseModel> courseList;
  final bool isLoading;
  final bool hasError;
  final bool hasMore;
  final int page;

  ExclusiveCourseState({
    required this.courseList,
    required this.isLoading,
    required this.hasError,
    required this.hasMore,
    required this.page,
  });

  ExclusiveCourseState copyWith({
    List<ExclusiveCourseModel>? courseList,
    bool? isLoading,
    bool? hasError,
    bool? hasMore,
    int? page,
  }) {
    return ExclusiveCourseState(
      courseList: courseList ?? this.courseList,
      isLoading: isLoading ?? this.isLoading,
      hasError: hasError ?? this.hasError,
      hasMore: hasMore ?? this.hasMore,
      page: page ?? this.page,
    );
  }
}
