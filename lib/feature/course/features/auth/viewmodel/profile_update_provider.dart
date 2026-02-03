import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:peace_radio/feature/course/features/auth/repository/auth_repo.dart';

final panchayathNotifierProvider = AsyncNotifierProviderFamily<PanchayathNotifier, List<Map<String, dynamic>>?, String>(() => PanchayathNotifier());

class PanchayathNotifier extends FamilyAsyncNotifier<List<Map<String, dynamic>>?, String> {
  late final AuthRepository _authRepository;

  @override
  FutureOr<List<Map<String, dynamic>>?> build(String id) {
    _authRepository = ref.watch(authRepositoryProvider);
    return fetchPanchayath(id);
  }

  fetchPanchayath(String id) async {
    state = const AsyncValue.loading();
    final result = await _authRepository.fetchPanchayath(id);
    result.when(
      success: (data) => state = AsyncValue.data(data),
      failure: (error) => state = AsyncValue.error(error, StackTrace.current),
    );
  }
}

final districtNotifierProvider = AsyncNotifierProvider<DistrictNotifier, List<Map<String, dynamic>>?>(() => DistrictNotifier());

class DistrictNotifier extends AsyncNotifier<List<Map<String, dynamic>>?> {
  late final AuthRepository _authRepository;

  @override
  FutureOr<List<Map<String, dynamic>>?> build() {
    _authRepository = ref.watch(authRepositoryProvider);
    return fetchDistricts();
  }

  fetchDistricts() async {
    state = const AsyncValue.loading();
    final result = await _authRepository.fetchDistricts();
    result.when(
      success: (data) => state = AsyncValue.data(data),
      failure: (error) => state = AsyncValue.error(error, StackTrace.current),
    );
  }
}
