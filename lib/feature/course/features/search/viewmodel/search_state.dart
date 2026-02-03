import 'package:peace_radio/feature/course/features/search/model/search_model.dart';

class SearchState {
  final List<SearchModel> results;
  final int currentPage;
  final bool isLoading;
  final bool hasMore;
  final String searchText;
  final String? error;

  SearchState({
    required this.results,
    required this.currentPage,
    required this.isLoading,
    required this.hasMore,
    required this.searchText,
    this.error,
  });

  SearchState copyWith({
    List<SearchModel>? results,
    int? currentPage,
    bool? isLoading,
    bool? hasMore,
    String? searchText,
    String? error,
  }) {
    return SearchState(
      results: results ?? this.results,
      currentPage: currentPage ?? this.currentPage,
      isLoading: isLoading ?? this.isLoading,
      hasMore: hasMore ?? this.hasMore,
      searchText: searchText ?? this.searchText,
      error: error,
    );
  }

  factory SearchState.initial() => SearchState(
    results: [],
    currentPage: 1,
    isLoading: false,
    hasMore: true,
    searchText: '',
    error: null,
  );
}
