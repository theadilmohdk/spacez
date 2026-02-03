import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:peace_radio/feature/course/features/paid_course/repository/paid_course_repository.dart';
import 'package:peace_radio/feature/course/features/paid_course/viewmodel/paid_course_state.dart';

final paidCourseProvider =
    StateNotifierProvider.autoDispose<PaidCourseNotifier, PaidCourseState>((
      ref,
    ) {
      return PaidCourseNotifier(ref.watch(paidCourseRepositoryProvider));
    });

class PaidCourseNotifier extends StateNotifier<PaidCourseState> {
  final PaidCourseRepository _repository;

  PaidCourseNotifier(this._repository)
    : super(
        PaidCourseState(
          courseList: [],
          isLoading: false,
          hasError: false,
          hasMore: true,
          page: 1,
        ),
      );

  Future<void> fetchPaidCourse({bool isRefresh = false}) async {
    if (state.isLoading || !state.hasMore) return;

    if (isRefresh) {
      state = state.copyWith(courseList: [], page: 1, hasError: true);
    }

    state = state.copyWith(isLoading: true, hasError: false);
    final result = await _repository.fetchPaidCourses(state.page);

    result.when(
      success: (data) {
        state = state.copyWith(
          courseList: [...state.courseList, ...data],
          isLoading: false,
          page: state.page + 1,
          hasMore: data.isNotEmpty,
        );
      },
      failure: (error) {
        state = state.copyWith(isLoading: false, hasError: true);
      },
    );
  }
}
