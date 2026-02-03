import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:peace_radio/feature/course/features/landing/model/on_boaring_model.dart';
import 'package:peace_radio/feature/course/features/landing/repository/on_boarding_repo.dart';

final landingProvider = FutureProvider.autoDispose<List<OnBoardingModel>>((ref) async {
  final repository = ref.watch(onBoardingRepositoryProvider);
  final result = await repository.getSplashData();
  return result.when(success: (data) => data, failure: (error) => throw error);
});
