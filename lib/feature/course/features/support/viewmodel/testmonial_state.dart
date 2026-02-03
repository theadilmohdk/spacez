import 'package:peace_radio/feature/course/features/support/model/testimonial_model.dart';

class TestmonialState {
  final List<TestmonialModel> data;
  final int page;
  final bool hasMore;
  final bool isLoading;
  final bool hadError;

  TestmonialState copyWith({
    List<TestmonialModel>? data,
    int? page,
    bool? hasMore,
    bool? isLoading,
    bool? hadError,
  }) {
    return TestmonialState(
      data: data ?? this.data,
      page: page ?? this.page,
      hasMore: hasMore ?? this.hasMore,
      isLoading: isLoading ?? this.isLoading,
      hadError: hadError ?? this.hadError,
    );
  }

  TestmonialState({
    required this.data,
    required this.page,
    required this.hasMore,
    required this.isLoading,
    required this.hadError,
  });
}
