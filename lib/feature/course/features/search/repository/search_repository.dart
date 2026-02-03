import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:peace_radio/feature/course/config/api/api_config.dart';
import 'package:peace_radio/feature/course/config/api/error_handling.dart';
import 'package:peace_radio/feature/course/config/dio/dio_client.dart';
import 'package:peace_radio/feature/course/config/dio/dio_errors.dart';
import 'package:peace_radio/feature/course/config/local_database/local_pref.dart';
import 'package:peace_radio/feature/course/features/search/model/search_model.dart';

final searchRepositoryProvider = Provider<SearchRepository>((ref) {
  final dio = ref.watch(dioProvider);
  return SearchRepository(dio);
});

class SearchRepository{
  final DioClient _dioClient;

  SearchRepository(this._dioClient);

  Future<Either<List<SearchModel>>> searchCourse(String text,int page) async {
    final candidateId = await LocalPref.getCandidateId();
    try{
      final response = await _dioClient.get(path: ApiConfig.searchCourse("$candidateId", text, page));
      if(response.statusCode == 200){
        List list = response.data['data']['courses'];
        return Either.success(list.map((e) => SearchModel.fromJson(e)).toList());
      } else{
        throw response;
      }
    }catch(e){
      return Either.failure(dioErrorHandler(e));
    }
  }
}