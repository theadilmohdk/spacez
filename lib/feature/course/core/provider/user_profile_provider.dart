import 'dart:convert';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:peace_radio/feature/course/config/local_database/local_pref.dart';
import 'package:peace_radio/feature/course/core/model/login_user_model.dart';

final userProfileProvider = FutureProvider.autoDispose<LoginUserModel>((ref) async {
  final json = await LocalPref.getUserProfile();
  return LoginUserModel.fromJson(jsonDecode(json ?? ''));
});

