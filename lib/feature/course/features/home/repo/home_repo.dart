import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:peace_radio/feature/course/config/api/api_config.dart';
import 'package:peace_radio/feature/course/config/api/error_handling.dart';
import 'package:peace_radio/feature/course/config/dio/dio_client.dart';
import 'package:peace_radio/feature/course/config/dio/dio_errors.dart';
import 'package:peace_radio/feature/course/config/local_database/local_pref.dart';

final homeRepositoryProvider = Provider<HomeRepository>((ref) {
  return HomeRepository(ref.watch(dioProvider));
});

class HomeRepository{
  final DioClient _dioClient;

  HomeRepository(this._dioClient);

  Future<Either<Map<String,dynamic>>> fetchHomeData() async {
    try{
      final candidateId = await LocalPref.getCandidateId();
      final res = await _dioClient.get(path: '${ApiConfig.homeDetails}/$candidateId');
      if(res.statusCode==200){
        return Either.success(Map.from(res.data['data']));
      }else{
        throw res;
      }
    }catch(e){
      return Either.failure(dioErrorHandler(e));
    }
  }
  
  Future<Either<List<String>>> fetchHomeSlider() async {
    try{
      final res = await _dioClient.get(path: ApiConfig.getSliders);
      if(res.statusCode==200){
        List<Map<String,dynamic>> data = List<Map<String,dynamic>>.from(res.data['data']);
        List<String> sliders = data.map((e) => "${e['file_url']}").toList();
        return Either.success(sliders);
      }else{
        throw res;
      }
    }catch(e){
      return Either.failure(dioErrorHandler(e));
    }
  }
}