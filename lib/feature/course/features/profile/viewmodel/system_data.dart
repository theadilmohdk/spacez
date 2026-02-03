import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:peace_radio/feature/course/features/profile/repository/profile_repository.dart';

final systemDataProvider = FutureProvider<List<Map<String,dynamic>>>((ref) async {
  var repo = ref.watch(profileRepositoryProvider);
  final result = await repo.fetchSystemData();
  return result.when(success: (data) => data, failure: (error) => throw error);
});