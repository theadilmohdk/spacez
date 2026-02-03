import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:peace_radio/feature/course/features/course/model/faculty.dart';
import 'package:peace_radio/feature/course/features/support/repository/support_repository.dart';

final facultyListProvider =
    StateNotifierProvider<FacultyListNotifier, FacultyListState>((ref) {
      final repository = ref.watch(supportRepositoryProvider);
      return FacultyListNotifier(repository);
    });

class FacultyListNotifier extends StateNotifier<FacultyListState> {
  final SupportRepository _repository;

  FacultyListNotifier(this._repository)
    : super(
        FacultyListState(
          faculties: [],
          error: false,
          isMore: true,
          page: 1,
          isLoading: false,
        ),
      );

  Future<void> fetchFaculties({bool isRefresh = false}) async {
    if (state.isLoading || !state.isMore) return;

    if (isRefresh) {
      state = state.copyWith(
        faculties: [],
        page: 1,
        error: false,
        isMore: true,
      );
    }

    state = state.copyWith(isLoading: true, error: false);

    final result = await _repository.getFaculties(state.page);

    result.when(
      success: (data) {
        state = state.copyWith(
          faculties: [...state.faculties, ...data],
          isMore: data.isNotEmpty,
          page: state.page + 1,
          isLoading: false,
        );
      },
      failure: (error) {
        state = state.copyWith(isLoading: false, error: true);
      },
    );
  }
}

class FacultyListState {
  final List<FacultyModel> faculties;
  final bool error;
  final bool isMore;
  final bool isLoading;
  final int page;

  FacultyListState({
    required this.faculties,
    required this.error,
    required this.isMore,
    required this.isLoading,
    required this.page,
  });

  FacultyListState copyWith({
    List<FacultyModel>? faculties,
    bool? error,
    bool? isMore,
    bool? isLoading,
    int? page,
  }) {
    return FacultyListState(
      faculties: faculties ?? this.faculties,
      error: error ?? this.error,
      isMore: isMore ?? this.isMore,
      isLoading: isLoading ?? this.isLoading,
      page: page ?? this.page,
    );
  }
}
