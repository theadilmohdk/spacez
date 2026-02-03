import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:peace_radio/feature/course/config/api/api_config.dart';
import 'package:peace_radio/feature/course/config/api/error_handling.dart';
import 'package:peace_radio/feature/course/config/dio/dio_client.dart';
import 'package:peace_radio/feature/course/config/local_database/local_pref.dart';
import 'package:peace_radio/feature/course/core/provider/user_profile_provider.dart';
import 'package:peace_radio/feature/course/features/profile/model/family_model.dart';
import 'package:peace_radio/feature/course/features/profile/repository/profile_repository.dart';
import 'package:peace_radio/feature/course/utils/helper/helper.dart';

import '../model/acheivement_model.dart';
import '../model/my_point_model.dart';
import '../model/rank_model.dart';


final membersProvider = FutureProvider<List<FamilyMemberModel>>((ref) async {
  final repo = ref.watch(profileRepositoryProvider);
  final result = await repo.getMembersList();
  return result.when(
    success: (data) => data,
    failure: (error) => throw error,
  );
});

class MemberNotifier extends ChangeNotifier {
  final Ref _ref;
  final ProfileRepository _repository;
  final DioClient _dioClient;

  MemberNotifier(this._repository, this._ref, this._dioClient);

  Future<void> addMember(FamilyMemberModel family) async {
    final result = await _repository.addMember(family);
    if (result) _ref.invalidate(membersProvider);
  }

  Future<bool> deleteMember(int id) async {
    final res = await _repository.deleteMember(id);
    if (res) {
      _ref.invalidate(membersProvider);
    }
    return res;
  }

  Future<void> updateMember(FamilyMemberModel family) async {
    await _repository.updateFamilyMember(family);
    _ref.invalidate(membersProvider);
  }

  Future<void> updateUserProfile(Map<String,dynamic> data)async{
    await _repository.updateProfile(data);
     _ref.invalidate(userProfileProvider);
  }

  Future<void> changeCandidate(int candidateId) async {
    try{
      final response = await _dioClient.get(path: ApiConfig.getProfile);
      if(response.statusCode == 200){
        List members = response.data['data']['members'];
        final user = members.where((element) => element['id'] == candidateId).first;
        await LocalPref.saveUserProfile(jsonEncode(user));
        await LocalPref.saveCandidateId(candidateId.toString());
      }else{
        throw response;
      }
    }catch(e){
      Helper.showSheet(message: e.toString(),failure: true);
    }
  }

  Future<bool> changeMobileNumber({required String countryCode,required String mobileNumber}) async{
    return await _repository.updateMobileNumber(countryCode, mobileNumber);
  }

  Future<bool> changeMobileNumberVerify({required String countryCode, required String mobileNumber, required String otp}) async{
    final result = await _repository.updateMobileNumberVerify(countryCode, mobileNumber, otp);
    if(result){
      await _repository.me();
      _ref.invalidate(userProfileProvider);
    }
    return result;
  }

  Future<String> detachMember(String memberId, String countryCode,String mobileNo) async {
    return await _repository.detachMember(memberId, countryCode, mobileNo);
  }

  Future<Either<bool>> detachMemberVerify(String memberId, String countryCode,String mobileNo,String otp) async {
    return await _repository.detachMemberVerification(memberId, countryCode, mobileNo, otp);
  }

}

final memberNotifierProvider = ChangeNotifierProvider.autoDispose<MemberNotifier>((ref) {
  final repo = ref.watch(profileRepositoryProvider);
  final dio = ref.watch(dioProvider);
  return MemberNotifier(repo, ref, dio);
});

final achievementProvider = FutureProvider.autoDispose<AchievementsModel>((ref) async {
  final repo = ref.watch(profileRepositoryProvider);
  final result = await repo.getMyAchievements();
  return result.when(success: (data) => data, failure: (error) => throw error);
});

final topRankProvider = FutureProvider.autoDispose.family< List<RankModel>, String?>((ref,date) async {
  final repo = ref.watch(profileRepositoryProvider);
  final result = await repo.getRanks(date: date);
  return result.when(success: (data) => data, failure: (error) => throw error);
});

final myPointProvider = FutureProvider.autoDispose< MyPointModel>((ref) async {
  final repo = ref.watch(profileRepositoryProvider);
  final result = await repo.getMyPoint();
  return result.when(success: (data) => data, failure: (error) => throw error);
});


