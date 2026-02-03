import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:peace_radio/feature/course/features/profile/model/feedback.dart';
import 'package:peace_radio/feature/course/features/profile/repository/profile_repository.dart';


final feedbackNotifierProvider = StateNotifierProvider.autoDispose<FeedbackNotifier, FeedbackState>((ref) {
    final repository = ref.watch(profileRepositoryProvider);
    return FeedbackNotifier(repository);
  },
);

class FeedbackNotifier extends StateNotifier<FeedbackState>{

  final ProfileRepository _repository;

  FeedbackNotifier(this._repository):super(FeedbackState(feedbacks: [], page: 1, isLoading: false, isError: false, isMore: true));

  Future<void> fetchFeedbacks() async {
    if (state.isLoading || !state.isMore) return;

    state = state.copyWith(isLoading: true, isError: false);

    final result = await _repository.getFeedbacks(state.page);
    result.when(
        success: (data) {
          state = state.copyWith(
            feedbacks: [...state.feedbacks, ...data],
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









class FeedbackState {
  final List<FeedbackModel> feedbacks;
  final int page;
  final bool isLoading;
  final bool isError;
  final bool isMore;

  FeedbackState({
    required this.feedbacks,
    required this.page,
    required this.isLoading,
    required this.isError,
    required this.isMore,
  });

  FeedbackState copyWith({
    List<FeedbackModel>? feedbacks,
    int? page,
    bool? isLoading,
    bool? isError,
    bool? isMore,
  }) {
    return FeedbackState(
      feedbacks: feedbacks ?? this.feedbacks,
      page: page ?? this.page,
      isLoading: isLoading ?? this.isLoading,
      isError: isError ?? this.isError,
      isMore: isMore ?? this.isMore,
    );
  }
}
