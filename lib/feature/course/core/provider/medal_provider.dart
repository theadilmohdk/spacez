import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:peace_radio/feature/course/config/api/api_config.dart';
import 'package:peace_radio/feature/course/config/dio/dio_client.dart';

final medalImageProvider = FutureProvider.autoDispose.family<String,String>((ref,type) {
  final dio = ref.watch(dioProvider);
  Future<String> getMedal() async {
    final response = await dio.get(path: '${ApiConfig.getMedal}/$type');
    if(response.statusCode == 200){
      return response.data['data']['file_url'];
    } else{
      throw response.data['message'];
    }
  }
  return getMedal();
});