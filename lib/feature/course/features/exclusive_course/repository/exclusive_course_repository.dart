import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:peace_radio/feature/course/config/api/api_config.dart';
import 'package:peace_radio/feature/course/config/api/error_handling.dart';
import 'package:peace_radio/feature/course/config/dio/dio_client.dart';
import 'package:peace_radio/feature/course/config/dio/dio_errors.dart';
import 'package:peace_radio/feature/course/config/local_database/local_pref.dart';
import 'package:peace_radio/feature/course/features/exclusive_course/model/exclusive_course_model.dart';
import 'package:peace_radio/feature/course/features/playlist/model/playlist_course_type.dart';


final exclusiveCourseRepositoryProvider = Provider<ExclusiveCourseRepository>(
  (ref) => ExclusiveCourseRepository(ref.watch(dioProvider)),
);

class ExclusiveCourseRepository {
  final DioClient _dioClient;

  ExclusiveCourseRepository(this._dioClient);

  Future<Either<List<ExclusiveCourseModel>>> fetchCourseList(String type, int page) async {
    final candidateId = await LocalPref.getCandidateId();
    try {
      final res = await _dioClient.get(path: ApiConfig.getExclusiveCourseList("$candidateId",type,page));
      if (res.statusCode == 200) {
        List courses = res.data['data']['courses'];
        final playlist = List<ExclusiveCourseModel>.from(
          courses.map((e) => ExclusiveCourseModel.fromJson(e)),
        );
        return Either.success(playlist);
      } else {
        throw res;
      }
    } catch (e) {
      return Either.failure(dioErrorHandler(e));
    }
  }

  Future<Either<List<PlaylistCourseType>>> fetchCourseType() async {
    try {
      final res = await _dioClient.get(path: ApiConfig.courseType);
      if (res.statusCode == 200) {
        var list = res.data['data'];

        final courses = List<PlaylistCourseType>.from(
          list.map((e) => PlaylistCourseType.fromJson(e)),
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
