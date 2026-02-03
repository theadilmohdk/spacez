import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:peace_radio/feature/course/core/provider/user_profile_provider.dart';
import 'package:peace_radio/feature/course/features/home/repo/home_repo.dart';

final homeProvider = FutureProvider.autoDispose<Map<String,dynamic>>((ref) async {
  final repo = ref.watch(homeRepositoryProvider);
  ref.invalidate(userProfileProvider);
  final result = await repo.fetchHomeData();
  return result.when(success: (data) => data, failure: (error) => throw error);
});

final homeSliderProvider = FutureProvider<List<String>>((ref) async {
  final repo = ref.watch(homeRepositoryProvider);
  final result = await repo.fetchHomeSlider();
  return result.when(success: (data) => data, failure: (error) => throw error);
});