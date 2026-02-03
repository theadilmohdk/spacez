import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

import 'package:peace_radio/feature/course/config/local_database/local_pref.dart';
import 'package:peace_radio/feature/course/core/routes/app_routes.dart';
import 'package:peace_radio/feature/course/core/service/internet_service.dart';
import 'package:peace_radio/feature/course/core/service/native_helper.dart';
import 'package:peace_radio/feature/course/core/theme/app_color.dart';
import 'package:peace_radio/feature/course/utils/constant/assets.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    SystemChrome.setPreferredOrientations([
      DeviceOrientation.portraitUp,
      DeviceOrientation.portraitDown,
    ]);
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.manual, overlays: []);
    SystemChrome.setSystemUIOverlayStyle(
      const SystemUiOverlayStyle(statusBarColor: AppColors.primary),
    );
    Future.delayed(const Duration(seconds: 2), () {
      checkStatus();
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Image.asset(
          AppAssets.splash,
          height: 200,
          width: 200,
          fit: BoxFit.cover,
        ),
      ),
    );
  }

  void checkStatus() async {
    final isFirstTime = await LocalPref.getFirstTimeStatus();
    if (isFirstTime == null || isFirstTime == false) {
      Get.offAllNamed(AppRoutes.onBoarding);
    } else {
      final token = await LocalPref.getAuthToken();
      if (token != null) {
        NativeHelper.setupMethodChannelHandler();
      } else {
        Get.offAllNamed(AppRoutes.login);
      }
    }
    Get.put<ConnectivityController>(ConnectivityController());
  }

  @override
  void dispose() {
    SystemChrome.setEnabledSystemUIMode(
      SystemUiMode.manual,
      overlays: [SystemUiOverlay.top, SystemUiOverlay.bottom],
    );
    SystemChrome.setSystemUIOverlayStyle(
      const SystemUiOverlayStyle(
        statusBarColor: AppColors.accentGrey,
        statusBarIconBrightness: Brightness.dark,
      ),
    );
    super.dispose();
  }
}
