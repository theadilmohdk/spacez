import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:peace_radio/feature/course/config/api/api_config.dart';
import 'package:peace_radio/feature/course/config/api/error_handling.dart';
import 'package:peace_radio/feature/course/config/dio/dio_client.dart';
import 'package:peace_radio/feature/course/config/dio/dio_errors.dart';
import 'package:peace_radio/feature/course/core/model/course_type_model.dart';

final courseTypeProvider = FutureProvider.autoDispose<List<CourseTypeModel>>((ref) async {
  final dio = ref.watch(dioProvider);
  final result = await _fetchCourseTypes(dio);
  return result.when(success: (data) => data, failure: (error) => throw error,);

});

Future<Either<List<CourseTypeModel>>> _fetchCourseTypes(DioClient dio)async {
  try{
    final response = await dio.get(path: ApiConfig.courseType);
    if(response.statusCode == 200){
      List data = response.data['data'];
      return Either.success(List<CourseTypeModel>.from(data.map((e) => CourseTypeModel.fromJson(e),)));

    }else{
      throw response;
    }
  }catch(e){
    return Either.failure(dioErrorHandler(e));
  }
}