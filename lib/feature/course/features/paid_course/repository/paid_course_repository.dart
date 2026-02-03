import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:peace_radio/feature/course/config/api/api_config.dart';
import 'package:peace_radio/feature/course/config/api/error_handling.dart';
import 'package:peace_radio/feature/course/config/dio/dio_client.dart';
import 'package:peace_radio/feature/course/config/dio/dio_errors.dart';
import 'package:peace_radio/feature/course/config/local_database/local_pref.dart';
import 'package:peace_radio/feature/course/features/paid_course/model/paid_course_model.dart';

final paidCourseRepositoryProvider = Provider<PaidCourseRepository>((ref) {
  return PaidCourseRepository(ref.watch(dioProvider));
});

class PaidCourseRepository {
  final DioClient _dioClient;

  PaidCourseRepository(this._dioClient);

  Future<Either<List<PaidCourseModel>>> fetchPaidCourses(int page) async {
    try {
      final candidateId = await LocalPref.getCandidateId();
      final res = await _dioClient.get(
        path: ApiConfig.getPaidCourses('$candidateId', page),
      );
      if (res.statusCode == 200) {
        List list = res.data['data']['Paid Course'];
        return Either.success(
          list.map((e) => PaidCourseModel.fromJson(e)).toList(),
        );
      } else {
        throw res;
      }
    } catch (e) {
      return Either.failure(dioErrorHandler(e));
    }
  }
}
