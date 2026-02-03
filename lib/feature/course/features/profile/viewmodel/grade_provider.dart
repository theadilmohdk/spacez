import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:peace_radio/feature/course/features/profile/model/grade_model.dart';
import 'package:peace_radio/feature/course/features/profile/model/grade_view_model.dart';
import 'package:peace_radio/feature/course/features/profile/repository/profile_repository.dart';

class GradeState {
  final List<GradeModel> grades;
  final int page;
  final bool isLoading;
  final bool isError;
  final bool isMore;

  GradeState({
    required this.grades,
    required this.page,
    required this.isLoading,
    required this.isError,
    required this.isMore,
  });

  GradeState copyWith({
    List<GradeModel>? grades,
    int? page,
    bool? isLoading,
    bool? isError,
    bool? isMore,
  }) {
    return GradeState(
      grades: grades ?? this.grades,
      page: page ?? this.page,
      isLoading: isLoading ?? this.isLoading,
      isError: isError ?? this.isError,
      isMore: isMore ?? this.isMore,
    );
  }
}

class GradeNotifier extends StateNotifier<GradeState>{
  final ProfileRepository _repository;

  GradeNotifier(this._repository):super(GradeState(grades: [], page: 1, isLoading: false, isError: false, isMore: true));

  Future<void> fetchGrades() async {
    if (state.isLoading || !state.isMore) return;
    state = state.copyWith(isLoading: true, isError: false);

    final result = await _repository.getGrades(state.page);
    result.when(
      success: (data) {
        state = state.copyWith(
          grades: [...state.grades, ...data],
          isLoading: false,
          page: state.page + 1,
          isMore: data.isNotEmpty,
        );
      },
      failure: (error) {
        state = state.copyWith(
          isLoading: false,
          isError: true,
        );
      },
    );
  }
}

final gradeNotifierProvider = StateNotifierProvider.autoDispose<GradeNotifier, GradeState>((ref) {
  final repository = ref.watch(profileRepositoryProvider);
  return GradeNotifier(repository);
});


final gradeDetailsViewProvider = FutureProvider.family.autoDispose<GradeViewModel,int>((ref,courseId) async {
  final repository = ref.watch(profileRepositoryProvider);
  final result = await repository.getGradeDetails(courseId);
  return result.when(success: (data) => data, failure: (error) => throw error);
});