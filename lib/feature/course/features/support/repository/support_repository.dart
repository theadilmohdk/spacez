import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:get/get.dart';
import 'package:peace_radio/feature/course/config/api/api_config.dart';
import 'package:peace_radio/feature/course/config/api/error_handling.dart';
import 'package:peace_radio/feature/course/config/dio/dio_client.dart';
import 'package:peace_radio/feature/course/config/dio/dio_errors.dart';
import 'package:peace_radio/feature/course/config/local_database/local_pref.dart';
import 'package:peace_radio/feature/course/features/course/model/faculty.dart';
import 'package:peace_radio/feature/course/features/support/model/contact_model.dart';
import 'package:peace_radio/feature/course/features/support/model/faq_model.dart';
import 'package:peace_radio/feature/course/features/support/model/my_active_course_list_model.dart';
import 'package:peace_radio/feature/course/features/support/model/study_planner_model.dart';
import 'package:peace_radio/feature/course/features/support/model/study_planner_type_model.dart';
import 'package:peace_radio/feature/course/features/support/model/testimonial_model.dart';
import 'package:peace_radio/feature/course/features/support/model/tutorial_model.dart';
import 'package:peace_radio/feature/course/utils/helper/helper.dart';

final supportRepositoryProvider = Provider<SupportRepository>(
  (ref) => SupportRepository(ref.watch(dioProvider)),
);

class SupportRepository {
  final DioClient _dioClient;

  SupportRepository(this._dioClient);

  Future<Either<List<FAQModel>>> fetchFaqs() async {
    try {
      final response = await _dioClient.get(path: ApiConfig.generalFaq);
      if (response.statusCode == 200) {
        List list = response.data['data'];
        return Either.success(
          List<FAQModel>.from(list.map((e) => FAQModel.fromJson(e))),
        );
      } else {
        throw response;
      }
    } catch (e) {
      return Either.failure(dioErrorHandler(e));
    }
  }

  Future<Either<List<Map<String, dynamic>>>> getWhatsappHelpline() async {
    try {
      final response = await _dioClient.get(path: ApiConfig.whatsappHelpline);
      if (response.statusCode == 200) {
        List list = response.data['data'];
        return Either.success(List<Map<String, dynamic>>.from(list));
      } else {
        throw response;
      }
    } catch (e) {
      return Either.failure(dioErrorHandler(e));
    }
  }

  Future<Either<List<TutorialModel>>> fetchTutorials() async {
    try {
      final response = await _dioClient.get(path: ApiConfig.getTutorials);
      if (response.statusCode == 200) {
        List list = response.data['data'];
        return Either.success(
          List<TutorialModel>.from(list.map((e) => TutorialModel.fromJson(e))),
        );
      } else {
        throw response;
      }
    } catch (e) {
      return Either.failure(dioErrorHandler(e));
    }
  }

  Future<Either<List<TestmonialModel>>> fetchTestimonials(int page) async {
    try {
      final response = await _dioClient.get(
        path: '${ApiConfig.testimonials}$page',
      );
      if (response.statusCode == 200) {
        List list = response.data['data']['testimonials'];
        return Either.success(
          List<TestmonialModel>.from(
            list.map((e) => TestmonialModel.fromJson(e)),
          ),
        );
      } else {
        throw response;
      }
    } catch (e) {
      return Either.failure(dioErrorHandler(e));
    }
  }

  Future<bool> submitTestimonials(String text) async {
    try {
      final candidateId = await LocalPref.getCandidateId();
      var body = {'course_candidate_id': candidateId, 'testimonial': text};
      final response = await _dioClient.post(
        path: ApiConfig.submitTestimonial,
        data: body,
      );
      if (response.statusCode == 200) {
        Helper.showSheet(
          message: response.data['message'],
          success: true,
          showButton: true,
          onBack: () {
            Get.back();
            Get.back();
          },
        );
        return true;
      } else {
        throw response;
      }
    } catch (e) {
      Helper.showSheet(message: dioErrorHandler(e),failure: true);
      return false;
    }
  }

  Future<bool> editTestimonials(String text, int id) async {
    try {
      final candidateId = await LocalPref.getCandidateId();
      var body = {'course_candidate_id': candidateId, 'testimonial': text};
      final response = await _dioClient.post(
        path: '${ApiConfig.submitTestimonial}?id=$id',
        data: body,
      );
      if (response.statusCode == 200) {
        Helper.showSheet(
          message: response.data['message'],
          success: true,
          showButton: true,
          onBack: () {
            Get.back();
            Get.back();
          },
        );
        return true;
      } else {
        throw response;
      }
    } catch (e) {
      Helper.showSheet(message: dioErrorHandler(e),failure: true);
      return false;
    }
  }

  Future<Either<List<ContactModel>>> contactUs() async {
    try {
      final response = await _dioClient.get(path: ApiConfig.contactUs);
      if (response.statusCode == 200) {
        List list = response.data['data'];
        return Either.success(
          list.map((e) => ContactModel.fromJson(e)).toList(),
        );
      } else {
        throw response;
      }
    } catch (e) {
      return Either.failure(dioErrorHandler(e));
    }
  }

  Future<Either<List<MyActiveCourseListModel>>> getActiveCourseList() async {
    try {
      final candidateId = await LocalPref.getCandidateId();
      final response = await _dioClient.get(
        path: '${ApiConfig.activeCourse}/$candidateId',
      );
      if (response.statusCode == 200) {
        List list = response.data['data']['data'];
        return Either.success(
          list.map((e) => MyActiveCourseListModel.fromJson(e)).toList(),
        );
      } else {
        throw response;
      }
    } catch (e) {
      return Either.failure(dioErrorHandler(e));
    }
  }

  Future<Either<List<StudyPlannerModel>>> getSavedStudyPlanner() async {
    try {
      final candidateId = await LocalPref.getCandidateId();
      final response = await _dioClient.get(
        path: ApiConfig.getSavedStudyPlanner(candidateId!),
      );
      if (response.statusCode == 200) {
        List list = response.data['data'];
        return Either.success(
          list.map((e) => StudyPlannerModel.fromJson(e)).toList(),
        );
      } else {
        throw response;
      }
    } catch (e) {
      return Either.failure(dioErrorHandler(e));
    }
  }

  Future<bool> createStudyPlanner({
    required String time,
    required int courseMasterId,
    required String type,
    required String days,
  }) async {
    try {
      final candidateId = await LocalPref.getCandidateId();
      final body = {
        'course_candidate_id': candidateId,
        'time': time,
        'course_master_id': courseMasterId,
        'type': type,
        'days': days,
      };

      final response = await _dioClient.post(
        path: ApiConfig.submitStudyPlanner,
        data: body,
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        Helper.showSheet(
          message:
              response.data['message'] ?? 'Study planner created successfully',
          success: true,
          showButton: true,
          onBack: () {
            Get.back();
            Get.back();
          },
        );
        return true;
      } else {
        throw response;
      }
    } catch (e) {
      Helper.showSheet(message: dioErrorHandler(e),failure: true);
      return false;
    }
  }

  Future<bool> deleteStudyPlanner(int id) async {
    try {
      final response = await _dioClient.dio.delete(
        '${ApiConfig.deleteStudyPlanner}/$id',
      );

      if (response.statusCode == 200) {
        Helper.showSheet(
          message:
              response.data['message'] ?? 'Study planner deleted successfully',
          success: true
        );
        return true;
      } else {
        throw response;
      }
    } catch (e) {
      Helper.showSheet(message: dioErrorHandler(e),
      failure: true);
      return false;
    }
  }

  Future<Either<List<StudyPlannerTypeModel>>> getStudyPlannerType() async {
    try{
      final response = await _dioClient.get(path: ApiConfig.getStudyPlannerTypes);
      if(response.statusCode == 200){
        List data = response.data['data'];
        return Either.success(List<StudyPlannerTypeModel>.from(data.map((e) => StudyPlannerTypeModel.fromJson(e))));
      }else{
        throw response;
      }
    }catch(e){
      return Either.failure(dioErrorHandler(e));
    }
  }

  Future<Either<List<FacultyModel>>> getFaculties(int page) async {
    try{
      final response = await _dioClient.get(path: '${ApiConfig.getFacultyList}?page=$page');
      if(response.statusCode == 200){
        List data = response.data['data']['data'];
        return Either.success(List<FacultyModel>.from(data.map((e) => FacultyModel.fromJson(e))));
      }else{
        throw response;
      }
    }catch(e){
      return Either.failure(dioErrorHandler(e));
    }
  }
}
