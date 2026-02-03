import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:peace_radio/feature/course/features/exclusive_course/repository/exclusive_course_repository.dart';
import 'package:peace_radio/feature/course/features/exclusive_course/viewmodel/exclusive_course_state.dart';
import 'package:peace_radio/feature/course/features/playlist/model/playlist_course_type.dart';

final exclusiveCourseTypeProvider =
    FutureProvider.autoDispose<List<PlaylistCourseType>>((ref) async {
      final repo = ref.watch(exclusiveCourseRepositoryProvider);
      final result = await repo.fetchCourseType();
      return result.when(
        success: (data) => data,
        failure: (error) => throw error,
      );
    });

final exclusiveCourseProvider = StateNotifierProvider.family.autoDispose<ExclusiveNotifier, ExclusiveCourseState, String>(
      (ref, type) {
    final repository = ref.watch(exclusiveCourseRepositoryProvider);
    return ExclusiveNotifier(repository, type);
  },
);


class ExclusiveNotifier extends StateNotifier<ExclusiveCourseState> {
  final ExclusiveCourseRepository _repository;
  final String type;

  ExclusiveNotifier(this._repository, this.type)
    : super(
        ExclusiveCourseState(
          courseList: [],
          isLoading: false,
          hasError: false,
          hasMore: true,
          page: 1,
        ),
      );

  Future<void> fetchCourseList({bool isRefresh = false}) async {
    if (state.isLoading || !state.hasMore) return;

    if (isRefresh) {
      state = state.copyWith(
        courseList: [],
        page: 1,
        hasMore: true,
      );
    }

    state = state.copyWith(isLoading: true, hasError: false);

    final result = await _repository.fetchCourseList(type, state.page);

    result.when(
      success: (list) {
        state = state.copyWith(
          courseList: [...state.courseList, ...list],
          isLoading: false,
          page: state.page + 1,
          hasMore: list.isNotEmpty,
        );
      },
      failure: (error) {
        state = state.copyWith(
          isLoading: false,
          hasError: true,
        );
      },
    );
  }
}
