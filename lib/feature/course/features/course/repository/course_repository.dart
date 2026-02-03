import 'dart:async';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:peace_radio/feature/course/config/api/api_config.dart';
import 'package:peace_radio/feature/course/config/api/error_handling.dart';
import 'package:peace_radio/feature/course/config/dio/dio_client.dart';
import 'package:peace_radio/feature/course/config/dio/dio_errors.dart';
import 'package:peace_radio/feature/course/config/local_database/local_pref.dart';
import 'package:peace_radio/feature/course/features/course/model/doubt.dart';
import 'package:peace_radio/feature/course/features/course/model/feedback.dart';

final courseRepositoryProvider = Provider<CourseRepository>((ref) {
  final dioClient = ref.watch(dioProvider);
  return CourseRepository(dioClient);
});

class CourseRepository {
  final DioClient _dioClient;
  CourseRepository(this._dioClient);

  Future<Either<Map<String, dynamic>>> fetchCourseData(String id) async {
    try {
      final candId = await LocalPref.getCandidateId();
      final res = await _dioClient.get(
        path: ApiConfig.getCourse(id, candId ?? ''),
      );
      if (res.statusCode == 200) {
        final data = res.data['data'];
        return Either.success(data);
      } else {
        throw res;
      }
    } catch (e) {
      return Either.failure(dioErrorHandler(e));
    }
  }

  Future<String> submitLeaveRequest(
    String reason,
    String startDate,
    String endDate,
    String id,
  ) async {
    final candidateId = await LocalPref.getCandidateId();
    try {
      var data = {
        'course_candidate_id': candidateId,
        'comments': reason,
        'start_date': startDate,
        'end_date': endDate,
        'course_master_id': id,
      };
      final response = await _dioClient.post(
        path: ApiConfig.submitLateExamRequest,
        data: data,
      );
      if (response.statusCode == 200) {
        return response.data['message'] ??
            'Late Exam Request Submitted Successfully';
      } else {
        throw response;
      }
    } catch (e) {
      var error = dioErrorHandler(e);
      throw error;
    }
  }

  Future<Either<Map<String, dynamic>>> getParticularModuleQuestion(
    int moduleId,
  ) async {
    try {
      final candidateId = await LocalPref.getCandidateId();
      final response = await _dioClient.get(
        path: ApiConfig.getModuleWiseQuestion("$moduleId", "$candidateId"),
      );
      if (response.statusCode == 200) {
        final data = Map<String, dynamic>.from(response.data['data']);
        return Either.success(data);
      } else {
        throw response;
      }
    } catch (e) {
      return Either.failure(dioErrorHandler(e));
    }
  }

  Future<Either<Map<String, dynamic>>> submitClassTest({
    required int moduleId,
    required int courseId,
    required String type,
    required List<Map<String, dynamic>> answers,
  }) async {
    try {
      final candidateId = await LocalPref.getCandidateId();
      var body = {
        'module_id': moduleId,
        'course_candidate_id': candidateId,
        'module_type': type,
        'course_id': courseId,
        'answer': answers,
      };
      final res = await _dioClient.post(
        path: ApiConfig.submitModule,
        data: body,
      );
      if (res.statusCode == 200 || res.statusCode == 201) {
        return Either.success({
          'status': true,
          'message': res.data['message'],
          'data': res.data['data'],
        });
      } else {
        throw res;
      }
    } catch (e) {
      return Either.failure(dioErrorHandler(e));
    }
  }

  Future<Map<String, dynamic>> startExam(int moduleId) async {
    try {
      final candidateId = await LocalPref.getCandidateId();
      var body = {"module_id": moduleId, "course_candidate_id": candidateId};
      final res = await _dioClient.post(path: ApiConfig.startExam, data: body);
      if (res.statusCode == 200) {
        return {'status': true, 'duration': res.data['data']['exam_duration']};
      } else {
        throw res;
      }
    } catch (e) {
      throw dioErrorHandler(e);
    }
  }

  Future<Either<String>> askDoubt(String doubt, int courseId) async {
    final candidateId = await LocalPref.getCandidateId();
    try {
      var body = {
        'course_candidate_id': candidateId,
        'doubt': doubt,
        'course_master_id': courseId,
      };
      final res = await _dioClient.post(
        path: ApiConfig.submitDoubt,
        data: body,
      );
      if (res.statusCode == 200) {
        return Either.success(res.data['message']);
      } else {
        throw res;
      }
    } catch (e) {
      return Either.failure(dioErrorHandler(e));
    }
  }

  Future<Either<Map<String, dynamic>>> enrollCourse(int courseId) async {
    try {
      final candidateId = await LocalPref.getCandidateId();
      var body = {
        'course_candidate_id': candidateId,
        'course_master_id': courseId,
      };
      final response = await _dioClient.post(
        path: ApiConfig.enrollCourse,
        data: body,
      );
      if (response.statusCode == 200) {
        return Either.success({
          'status': true,
          'message': response.data['message'],
        });
      } else {
        throw response;
      }
    } catch (e) {
      return Either.failure(dioErrorHandler(e));
    }
  }

  Future<bool> enrollPaidCourse(int courseId, String code) async {
    try {
      final candidateId = await LocalPref.getCandidateId();
      var body = {
        'course_candidate_id': candidateId,
        'course_master_id': courseId,
        'code': code,
      };
      final response = await _dioClient.post(
        path: ApiConfig.enrollCourse,
        data: body,
      );
      if (response.statusCode == 200) {
        return true;
      } else {
        throw response;
      }
    } catch (e) {
      throw dioErrorHandler(e);
    }
  }

  Future<Map<String, dynamic>?> enrollPaidCoursePromo(
    int courseId,
    String code,
  ) async {
    try {
      var body = {'course_master_id': courseId, 'code': code};
      final response = await _dioClient.post(
        path: ApiConfig.enrollPaidCoursePromo,
        data: body,
      );
      if (response.statusCode == 200) {
        return {
          'code': code,
          'amount': response.data['data']['payable_amount'],
          'discount': response.data['data']['code_discount'],
        };
      } else {
        throw response;
      }
    } catch (e) {
      throw dioErrorHandler(e);
    }
  }

  Future<Either<String>> submitFeedback(
    String comment,
    int rating,
    int courseId,
  ) async {
    try {
      final candidateId = await LocalPref.getCandidateId();
      final body = {
        'course_candidate_id': candidateId,
        'comment': comment,
        'course_master_id': courseId,
        'star': rating,
      };
      final response = await _dioClient.post(
        path: ApiConfig.submitFeedback,
        data: body,
      );
      if (response.statusCode == 200) {
        return Either.success(response.data['message']);
      } else {
        throw response;
      }
    } catch (e) {
      return Either.failure(dioErrorHandler(e));
    }
  }

  Future<Either<List<CourseFeedBackModel>>> fetchCourseFeedbacks(
    int courseId,
  ) async {
    try {
      final candidateId = await LocalPref.getCandidateId();
      final response = await _dioClient.get(
        path: ApiConfig.getCourseFeedback("$candidateId", courseId),
      );
      if (response.statusCode == 200) {
        List list = response.data['data'];
        return Either.success(
          List<CourseFeedBackModel>.from(
            list.map((e) => CourseFeedBackModel.fromJson(e)),
          ),
        );
      } else {
        throw response;
      }
    } catch (e) {
      return Either.failure(dioErrorHandler(e));
    }
  }

  Future<Either<List<CourseDoubtModel>>> fetchCourseDoubts(int courseId) async {
    try {
      final candidateId = await LocalPref.getCandidateId();
      final response = await _dioClient.get(
        path: ApiConfig.getCourseDoubt("$candidateId", courseId),
      );
      if (response.statusCode == 200) {
        List list = response.data['data'];
        return Either.success(
          List<CourseDoubtModel>.from(
            list.map((e) => CourseDoubtModel.fromJson(e)),
          ),
        );
      } else {
        throw response;
      }
    } catch (e) {
      return Either.failure(dioErrorHandler(e));
    }
  }

  Future<Either<bool>> dropCourse(int courseId) async {
    try {
      final candidateId = await LocalPref.getCandidateId();
      var body = {
        'course_master_id': courseId,
        'course_candidate_id': candidateId,
      };
      final response = await _dioClient.post(
        path: ApiConfig.courseDrop,
        data: body,
      );
      if (response.statusCode == 200) {
        return Either.success(true);
      } else {
        throw response;
      }
    } catch (e) {
      return Either.failure(dioErrorHandler(e));
    }
  }

  Future<Either<String>> getCourseCertificate(int courseId) async {
    try {
      final candidateId = await LocalPref.getCandidateId();
      final response = await _dioClient.post(
        path: ApiConfig.getCourseCertificate('$candidateId', courseId),
      );
      if (response.statusCode == 200) {
        return Either.success(response.data['data']['url']);
      } else {
        throw response;
      }
    } catch (e) {
      return Either.failure(dioErrorHandler(e));
    }
  }

  Future<void> saveQuestionAnswer({
    required int questionId,
    required int optionId,
    required int moduleId,
    required int courseId,
  }) async {
    try {
      final candidateId = await LocalPref.getCandidateId();
      final body = {
        'course_question_id': questionId,
        'course_candidate_id': candidateId,
        'option_id': optionId,
        'module_id': moduleId,
        'course_id': courseId
      };
      await _dioClient.post(
        path: ApiConfig.saveQuestionAnswer,
        data: body
      );
    } catch (e) {
      return;
    }
  }
}
