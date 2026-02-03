import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:peace_radio/feature/course/features/support/model/contact_model.dart';
import 'package:peace_radio/feature/course/features/support/model/faq_model.dart';
import 'package:peace_radio/feature/course/features/support/repository/support_repository.dart';
import 'package:peace_radio/feature/course/features/support/viewmodel/testmonial_state.dart';

final faqProvider = FutureProvider<List<FAQModel>>((ref) async {
  final repo = ref.watch(supportRepositoryProvider);
  final result = await repo.fetchFaqs();
  return result.when(success: (data) => data, failure: (error) => throw error);
});

final whatsAppHelplineProvider = FutureProvider<List<Map<String,dynamic>>>((ref) async {
  final repo = ref.watch(supportRepositoryProvider);
  final result = await repo.getWhatsappHelpline();
  return result.when(success: (data) => data, failure: (error) => throw error);
});

final facebookProvider = FutureProvider<List<ContactModel>>((ref) async {
  final repo = ref.watch(supportRepositoryProvider);
  final result = await repo.contactUs();
  return result.when(success: (data) => data, failure: (error) => throw error);
});

final testimonialNotifierProvider =
    StateNotifierProvider.autoDispose<TestimonialNotifier, TestmonialState>((ref) {
      return TestimonialNotifier(ref.watch(supportRepositoryProvider));
    });

class TestimonialNotifier extends StateNotifier<TestmonialState> {
  final SupportRepository _repo;

  TestimonialNotifier(this._repo)
    : super(
        TestmonialState(
          data: [],
          page: 1,
          hasMore: true,
          isLoading: false,
          hadError: false,
        ),
      );

  Future<void> fetchTestimonials({bool isRefresh = false}) async {
    if (state.isLoading || !state.hasMore) return;

    if (isRefresh) {
      state = state.copyWith(
        data: [],
        page: 1,
        hasMore: true,
      );
    }

    state = state.copyWith(isLoading: true, hasMore: false);
    final result = await _repo.fetchTestimonials(state.page);
    result.when(
      success: (data) {
        state = state.copyWith(
          data: [...state.data, ...data],
          isLoading: false,
          page: state.page + 1,
          hasMore: data.isNotEmpty,
        );
      },
      failure: (error) {
        state = state.copyWith(isLoading: false, hadError: true);
      },
    );
  }

  Future<void> submitTestimonial(String text)async {
    await _repo.submitTestimonials(text);
    fetchTestimonials(isRefresh: true);
  }

  Future<void> editTestimonial(String text,int id)async {
    await _repo.editTestimonials(text, id);
    fetchTestimonials(isRefresh: true);
  }
}
