import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:peace_radio/feature/course/config/api/api_config.dart';
import 'package:peace_radio/feature/course/config/dio/dio_client.dart';

final courseHelperProvider = FutureProvider.autoDispose.family((ref, arg) {
  final dio = ref.watch(dioProvider);
  Future<Map<String, dynamic>> getMedal() async {
    final response = await dio.get(path: '${ApiConfig.getMedal}/$arg');
    if (response.statusCode == 200) {
      return Map<String, dynamic>.from(response.data['data']);
    } else {
      throw response.data['message'];
    }
  }

  return getMedal();
});
