import 'dart:convert';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:peace_radio/feature/course/config/api/api_config.dart';
import 'package:peace_radio/feature/course/config/api/error_handling.dart';
import 'package:peace_radio/feature/course/config/dio/dio_client.dart';
import 'package:peace_radio/feature/course/config/dio/dio_errors.dart';
import 'package:peace_radio/feature/course/config/local_database/local_pref.dart';
import 'package:peace_radio/feature/course/features/auth/model/user_register_model.dart';
import 'package:peace_radio/feature/course/utils/helper/helper.dart';

final authRepositoryProvider = Provider<AuthRepository>((ref) {
  return AuthRepository(ref.watch(dioProvider));
});

class AuthRepository {
  final DioClient _dioClient;

  AuthRepository(this._dioClient);

  Future<Either<bool>> submitNumber(String number, String countryCode) async {
    try {
      final response = await _dioClient.post(
        path: ApiConfig.verifyNumber,
        data: {'mobile': number, 'country_code': countryCode},
      );
      if (response.statusCode == 200) {
        if (response.data['data']['is_user_exist'] == true) {
          return Either.success(true);
        } else {
          return Either.success(false);
        }
      } else {
        throw response;
      }
    } catch (e) {
      return Either.failure(dioErrorHandler(e));
    }
  }

  Future<Either<bool>> verifyOtp({
    required String number,
    required String countryCode,
    required String otp,
    String? uuid,
    String? fcmToken,
    String? prmsId,
  }) async {
    try {
      final response = await _dioClient.post(
        path: ApiConfig.verifyOtp,
        data: {
          'mobile': number,
          'country_code': countryCode,
          'password': otp,
          'uuid': uuid,
          'fcm_token': fcmToken,
          'prms_id': prmsId,
        },
      );
      if (response.statusCode == 200) {
        await LocalPref.saveAuthToken(response.data['data']['token']);
        await LocalPref.saveCandidateId(
          response.data['data']['members_list'][0]['id'].toString(),
        );
        await getUserData(
          response.data['data']['members_list'][0]['id'].toString(),
        );
        return Either.success(true);
      } else {
        throw response;
      }
    } catch (e) {
      return Either.failure(dioErrorHandler(e));
    }
  }

  Future<void> getUserData(String candidateId) async {
    try {
      final response = await _dioClient.get(path: ApiConfig.getProfile);
      if (response.statusCode == 200) {
        Map user = response.data['data']['members'][0];
        await LocalPref.saveUserProfile(jsonEncode(user));
      }
    } catch (e) {
      rethrow;
    }
  }

  Future<Either<bool>> resendOtp(String number, String countryCode) async {
    try {
      final response = await _dioClient.post(
        path: ApiConfig.resendOtp,
        data: {'mobile': number, 'country_code': countryCode},
      );
      if (response.statusCode == 200) {
        Helper.showSheet(message: response.data['message'], success: true);
        return Either.success(true);
      } else {
        throw response;
      }
    } catch (e) {
      return Either.failure(dioErrorHandler(e));
    }
  }

  Future<Either<List<Map<String, dynamic>>>> fetchDistricts() async {
    try {
      final response = await _dioClient.get(path: ApiConfig.getDistrict);
      if (response.statusCode == 200) {
        List<Map<String, dynamic>> list = List<Map<String, dynamic>>.from(
          response.data['data'],
        );
        return Either.success(list);
      } else {
        throw response;
      }
    } catch (e) {
      return Either.failure(dioErrorHandler(e));
    }
  }

  Future<Either<List<Map<String, dynamic>>>> fetchPanchayath(String id) async {
    try {
      final response = await _dioClient.get(
        path: '${ApiConfig.getPanchayat}/$id',
      );
      if (response.statusCode == 200) {
        List<Map<String, dynamic>> list = List<Map<String, dynamic>>.from(
          response.data['data'],
        );
        return Either.success(list);
      } else {
        throw response;
      }
    } catch (e) {
      return Either.failure(dioErrorHandler(e));
    }
  }

  Future<Either<bool>> registerUser(UserRegisterModel user) async {
    try {
      final response = await _dioClient.post(
        path: ApiConfig.registerProfile,
        data: user.toJson(),
      );
      if (response.statusCode == 200 || response.statusCode == 201) {
        return Either.success(true);
      } else {
        throw response;
      }
    } catch (e) {
      return Either.failure(dioErrorHandler(e));
    }
  }

  Future<Either<List<String>>> getLoginSliders() async {
    try {
      final response = await _dioClient.get(path: ApiConfig.getHomeSliders);
      if (response.statusCode == 200) {
        List slider = response.data['data'];
        return Either.success(
          slider.map((e) => e['file_url'].toString()).toList(),
        );
      } else {
        throw response;
      }
    } catch (e) {
      return Either.failure(dioErrorHandler(e));
    }
  }

  Future<Either<bool>> logoutUser() async {
    try {
      final response = await _dioClient.post(path: ApiConfig.logout);
      if (response.statusCode == 200) {
        return Either.success(true);
      } else {
        throw response;
      }
    } catch (e) {
      return Either.failure(dioErrorHandler(e));
    }
  }
}
