import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:peace_radio/feature/course/config/api/api_config.dart';
import 'package:peace_radio/feature/course/config/api/error_handling.dart';
import 'package:peace_radio/feature/course/config/dio/dio_client.dart';
import 'package:peace_radio/feature/course/config/dio/dio_errors.dart';
import 'package:peace_radio/feature/course/config/local_database/local_pref.dart';
import 'package:peace_radio/feature/course/features/my_course/model/my_course_base_model.dart';

final myCourseRepositoryProvider = Provider<MyCourseRepository>((ref) {
  return MyCourseRepository(ref.watch(dioProvider));
});

class MyCourseRepository {
  final DioClient _dioClient;

  MyCourseRepository(this._dioClient);

  Future<Either<List<MyCourseBaseModel>>> fetchOnGoingCourses() async {
    try {
      final candidateId = await LocalPref.getCandidateId();
      final res = await _dioClient.get(path: ApiConfig.onGoingCourses('$candidateId'));
      if (res.statusCode == 200) {
        final list = res.data['data']['data'] as List;
        List<MyCourseBaseModel> courses = List<MyCourseBaseModel>.from(
          list.map((e) => MyCourseBaseModel.fromJson(e)),
        );
        return Either.success(courses);
      } else {
        throw res;
      }
    } catch (e) {
      return Either.failure(dioErrorHandler(e));
    }
  }

  Future<Either<List<MyCourseBaseModel>>> fetchCompletedCourses() async {
    try {
      final candidateId = await LocalPref.getCandidateId();
      final res = await _dioClient.get(path: ApiConfig.completedCourses(candidateId??''));
      if (res.statusCode == 200) {
        final list = res.data['data']['data'] as List;
        List<MyCourseBaseModel> courses = List<MyCourseBaseModel>.from(
          list.map((e) => MyCourseBaseModel.fromJson(e)),
        );
        return Either.success(courses);
      } else {
        throw res;
      }
    } catch (e) {
      return Either.failure(dioErrorHandler(e));
    }
  }
}
