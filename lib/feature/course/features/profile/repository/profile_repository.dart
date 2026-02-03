import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:get/get.dart' as g;
import 'package:peace_radio/feature/course/config/api/api_config.dart';
import 'package:peace_radio/feature/course/config/api/error_handling.dart';
import 'package:peace_radio/feature/course/config/dio/dio_client.dart';
import 'package:peace_radio/feature/course/config/dio/dio_errors.dart';
import 'package:peace_radio/feature/course/config/local_database/local_pref.dart';
import 'package:peace_radio/feature/course/features/profile/model/acheivement_model.dart';
import 'package:peace_radio/feature/course/features/profile/model/certificate_model.dart';
import 'package:peace_radio/feature/course/features/profile/model/family_model.dart';
import 'package:peace_radio/feature/course/features/profile/model/feedback.dart';
import 'package:peace_radio/feature/course/features/profile/model/grade_model.dart';
import 'package:peace_radio/feature/course/features/profile/model/grade_view_model.dart';
import 'package:peace_radio/feature/course/features/profile/model/my_point_model.dart';
import 'package:peace_radio/feature/course/features/profile/model/rank_model.dart';
import 'package:peace_radio/feature/course/utils/helper/helper.dart';

final profileRepositoryProvider = Provider<ProfileRepository>(
  (ref) => ProfileRepository(ref.watch(dioProvider)),
);

class ProfileRepository {
  final DioClient _dioClient;

  ProfileRepository(this._dioClient);

  Future<Either<List<CertificateModel>>> getCertificate(
    String type,
    int page,
  ) async {
    try {
      final candidateId = await LocalPref.getCandidateId();

      final response = await _dioClient.get(
        path: ApiConfig.getMyCertificate("$candidateId", type, page),
      );
      if (response.statusCode == 200) {
        List list = response.data['data']['data'];
        return Either.success(
          List<CertificateModel>.from(
            list.map((e) => CertificateModel.fromJson(e)),
          ),
        );
      } else {
        throw response;
      }
    } catch (e) {
      return Either.failure(dioErrorHandler(e));
    }
  }

  Future<Either<List<FamilyMemberModel>>> getMembersList() async {
    try {
      final response = await _dioClient.get(path: ApiConfig.getMembersList);
      if (response.statusCode == 200) {
        List data = response.data['data'];
        return Either.success(
          List<FamilyMemberModel>.from(
            data.map((e) => FamilyMemberModel.fromJson(e)),
          ),
        );
      } else {
        throw response;
      }
    } catch (e) {
      return Either.failure(dioErrorHandler(e));
    }
  }

  Future<Either<bool>> detachMemberVerification(
    String memberId,
    String countryCode,
    String mobile,
    String otp,
  ) async {
    try {
      var body = {
        'country_code': countryCode,
        'mobile': mobile,
        'course_candidate_id': memberId,
        'otp': otp,
      };
      final response = await _dioClient.post(
        path: ApiConfig.detachMemberVerify,
        data: body,
      );
      return response.statusCode == 200 ? Either.success(true) : throw response;
    } catch (e) {
      return Either.failure(dioErrorHandler(e));
    }
  }

  Future<String> detachMember(
    String memberId,
    String countryCode,
    String mobile,
  ) async {
    try {
      var body = {
        'country_code': countryCode,
        'mobile': mobile,
        'course_candidate_id': memberId,
      };
      final response = await _dioClient.post(
        path: ApiConfig.detachMember,
        data: jsonEncode(body),
      );
      if (response.statusCode == 200 || response.data['status'] == true) {
        return response.data['message']??'Member Detach Successfully';
      } else {
        throw response;
      }
    } catch (e) {
      throw dioErrorHandler(e);
    }
  }

  Future<bool> addMember(FamilyMemberModel family) async {
    try {
      final body = family.toJson();
      final res = await _dioClient.post(path: ApiConfig.addMember, data: body);
      if (res.statusCode == 200 || res.statusCode == 201) {
        return true;
      } else {
        return false;
      }
    } catch (e) {
      throw dioErrorHandler(e);
    }
  }

  Future<bool> deleteMember(int id) async {
    try {
      final response = await _dioClient.get(
        path: '${ApiConfig.deleteMember}/$id',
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

  Future<bool> updateProfile(Map<String, dynamic> data) async {
    try {
      FormData formData = FormData.fromMap({
        'name': data['name'],
        'age': data['age'],
        'sex': data['sex'],
        'email': data['email'],
        'qualification': data['qualification'],
        'defect_eye': data['defect_eye'],
        'photo':
            data['photo'] != null
                ? await MultipartFile.fromFile(
                  data['photo'].path,
                  filename: data['photo'].path.split('/').last,
                )
                : null,
        'district_id': data['district_id'],
        'panchayat_id': data['panchayat_id'],
        'ward': data['ward'],
        'pin': data['pin'],
        'address': data['address'],
        'present_address': data['present_address'],
      });

      final candidateId = await LocalPref.getCandidateId();
      final response = await _dioClient.post(
        path: '${ApiConfig.addMember}/$candidateId',
        data: formData,
      );
      if (response.statusCode == 200) {
        await me();
        return true;
      }
      throw response;
    } catch (e) {
      Helper.showSheet(message: dioErrorHandler(e), failure: true);
      return false;
    }
  }

  Future<void> updateFamilyMember(FamilyMemberModel family) async {
    try {
      final response = await _dioClient.post(
        path: '${ApiConfig.addMember}/${family.id}',
        data: family.toJson(),
      );
      if (response.statusCode != 200) throw response;
    } catch (e) {
      Helper.showSheet(message: dioErrorHandler(e), failure: true);
    }
  }

  Future<void> getProfile() async {
    try {
      final response = await _dioClient.get(path: ApiConfig.getProfile);
      if (response.statusCode == 200) {
        Map user = response.data['data']['members'][0];
        await LocalPref.saveUserProfile(jsonEncode(user));
        Helper.showSheet(message: 'Profile Updated Successfully', success: true,showButton: true,onBack: () {
          g.Get.back();
          g.Get.back();
        },);
        
      } else {
        throw response;
      }
    } catch (e) {
      Helper.showSheet(message: dioErrorHandler(e), failure: true);
    }
  }

  Future<void> me() async {
    try {
      final response = await _dioClient.get(path: ApiConfig.getProfile);
      final candidateId = await LocalPref.getCandidateId();
      if (response.statusCode == 200) {
        List members = response.data['data']['members'];
        Map user = members.firstWhere((element) => "${element['id']}"==candidateId);
        await LocalPref.saveUserProfile(jsonEncode(user));
        Helper.showSheet(message: 'Profile Updated Successfully', success: true,showButton: true,onBack: () {
          g.Get.back();
          g.Get.back();
        },);

      } else {
        throw response;
      }
    } catch (e) {
      Helper.showSheet(message: dioErrorHandler(e), failure: true);
    }
  }

  Future<Either<List<FeedbackModel>>> getFeedbacks(int page) async {
    try {
      final response = await _dioClient.get(
        path: '${ApiConfig.generalFeedback}$page',
      );
      if (response.statusCode == 200) {
        final List list = response.data['data']['feedback'];
        return Either.success(
          List<FeedbackModel>.from(list.map((e) => FeedbackModel.fromJson(e))),
        );
      } else {
        throw response;
      }
    } catch (e) {
      return Either.failure(dioErrorHandler(e));
    }
  }

  Future<bool> submitFeedback(String text, String rate, String courseId) async {
    try {
      final candidateId = await LocalPref.getCandidateId();
      var body = {
        'course_candidate_id': candidateId,
        'comment': text,
        'course_master_id': courseId,
        'star': rate,
      };
      final response = await _dioClient.post(
        path: ApiConfig.submitFeedback,
        data: body,
      );
      if (response.statusCode == 200) {
        return true;
      } else {
        throw response;
      }
    } catch (e) {
      return false;
    }
  }

  Future<Either<List<GradeModel>>> getGrades(int page) async {
    try {
      final candidateId = await LocalPref.getCandidateId();
      final response = await _dioClient.get(
        path: ApiConfig.getGrades(candidateId!, page),
      );
      if (response.statusCode == 200) {
        List list = response.data['data']['guides'];
        return Either.success(
          List<GradeModel>.from(list.map((e) => GradeModel.fromJson(e))),
        );
      } else {
        throw response;
      }
    } catch (e) {
      return Either.failure(dioErrorHandler(e));
    }
  }

  Future<Either<GradeViewModel>> getGradeDetails(int courseId) async {
    try {
      final candidateId = await LocalPref.getCandidateId();
      final response = await _dioClient.get(
        path: ApiConfig.getGradeDetails("$candidateId", courseId),
      );
      if (response.statusCode == 200) {
        return Either.success(GradeViewModel.fromJson(response.data['data']));
      } else {
        throw response;
      }
    } catch (e) {
      return Either.failure(dioErrorHandler(e));
    }
  }

  Future<Either<List<Map<String, dynamic>>>> fetchSystemData() async {
    try {
      final response = await _dioClient.get(path: ApiConfig.getSystemDetails);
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

  Future<bool> updateMobileNumber(
    String countryCode,
    String mobileNumber,
  ) async {
    try {
      final body = {'country_code': countryCode, 'mobile': mobileNumber};
      final response = await _dioClient.post(
        path: ApiConfig.changePhoneNumber,
        data: body,
      );
      if (response.statusCode == 200) {
        Helper.showSheet(message: response.data['message'], success: true);
        return true;
      } else {
        throw response;
      }
    } catch (e) {
      Helper.showSheet(message: dioErrorHandler(e), failure: true);
      return false;
    }
  }

  Future<bool> updateMobileNumberVerify(
    String countryCode,
    String mobileNumber,
    String otp,
  ) async {
    try {
      final body = {
        'country_code': countryCode,
        'mobile': mobileNumber,
        'otp': otp,
      };
      final response = await _dioClient.post(
        path: ApiConfig.changePhoneNumberVerify,
        data: body,
      );
      if (response.statusCode == 200) {
        Helper.showSheet(message: response.data['message'],success: true);
        return true;
      } else {
        throw response;
      }
    } catch (e) {
      Helper.showSheet(message: dioErrorHandler(e), failure: true);
      return false;
    }
  }

  Future<Either<AchievementsModel>> getMyAchievements() async {
    try {
      final candidateId = await LocalPref.getCandidateId();
      final response = await _dioClient.get(
        path: '${ApiConfig.achievements}/$candidateId',
      );
      if (response.statusCode == 200) {
        return Either.success(
          AchievementsModel.fromJson(response.data['data']),
        );
      } else {
        throw response;
      }
    } catch (e) {
      return Either.failure(dioErrorHandler(e));
    }
  }

  Future<Either<List<RankModel>>> getRanks({String? date}) async {
    try {
      final response = await _dioClient.get(
        path: ApiConfig.getTopCandidates,
        queryParameters: {"end_date": date, "start_date": date},
      );
      if (response.statusCode == 200) {
        List data = response.data['data'];
        return Either.success(data.map((e) => RankModel.fromJson(e)).toList());
      } else {
        throw response;
      }
    } catch (e) {
      return Either.failure(dioErrorHandler(e));
    }
  }

  Future<Either<MyPointModel>> getMyPoint() async {
    try {
      final candidateId = await LocalPref.getCandidateId();
      final response = await _dioClient.get(
        path: '${ApiConfig.getMyPoints}/$candidateId',
      );
      if (response.statusCode == 200) {
        final data = Map<String, dynamic>.from(response.data['data']);
        return Either.success(MyPointModel.fromJson(data));
      } else {
        throw response;
      }
    } catch (e) {
      return Either.failure(dioErrorHandler(e));
    }
  }
}
