import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:peace_radio/feature/course/config/api/api_config.dart';
import 'package:peace_radio/feature/course/config/dio/dio_client.dart';
import 'package:peace_radio/feature/course/config/dio/dio_errors.dart';
import 'package:peace_radio/feature/course/config/local_database/local_pref.dart';

final courseResetRepositoryProvider = Provider<CourseResetRepository>((ref) {
  final dio = ref.watch(dioProvider);
  return CourseResetRepository(dio);
});

class CourseResetRepository {
  final DioClient _dioClient;

  CourseResetRepository(this._dioClient);

  Future<String> resetCourse(int courseId) async {
    try {
      final candidateId = await LocalPref.getCandidateId();
      final body = {
        "course_candidate_id": candidateId,
        "course_master_id": courseId,
      };
      final response = await _dioClient.post(
        path: ApiConfig.courseReset,
        data: body,
      );
      if (response.statusCode == 200) {
        return response.data['message'];
      } else {
        throw response;
      }
    } catch (e) {
      throw dioErrorHandler(e);
    }
  }
}
