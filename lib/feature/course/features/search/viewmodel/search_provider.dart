import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:peace_radio/feature/course/features/search/repository/search_repository.dart';
import 'package:peace_radio/feature/course/features/search/viewmodel/search_state.dart';

final searchNotifierProvider = StateNotifierProvider.autoDispose<SearchNotifier, SearchState>((ref) {
  final repo = ref.watch(searchRepositoryProvider);
  return SearchNotifier(repo);
});


class SearchNotifier extends StateNotifier<SearchState> {
  final SearchRepository repository;

  SearchNotifier(this.repository) : super(SearchState.initial());

  Future<void> search(String text) async {
    state = state.copyWith(
      isLoading: true,
      results: [],
      currentPage: 1,
      hasMore: true,
      searchText: text,
      error: null,
    );

    final result = await repository.searchCourse(text, 1);
    result.when(
      success: (data) {
        state = state.copyWith(
          results: data,
          currentPage: 1,
          isLoading: false,
          hasMore: data.isEmpty,
        );
      },
      failure: (error) {
        state = state.copyWith(isLoading: false, error: error);
      },
    );
  }

  Future<void> loadMore() async {
    if (state.isLoading || !state.hasMore) return;

    state = state.copyWith(isLoading: true);
    final nextPage = state.currentPage + 1;

    final result = await repository.searchCourse(state.searchText, nextPage);
    result.when(
      success: (data) {
        state = state.copyWith(
          results: [...state.results, ...data],
          currentPage: nextPage,
          isLoading: false,
          hasMore: data.isEmpty,
        );
      },
      failure: (error) {
        state = state.copyWith(isLoading: false, error: error);
      },
    );
  }
}
