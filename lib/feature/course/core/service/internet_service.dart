// import 'dart:async';
// import 'package:connectivity_plus/connectivity_plus.dart';
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:peace_radio/feature/course/config/local_database/local_pref.dart';
// import 'package:peace_radio/feature/course/utils/constant/assets.dart';

// class ConnectivityController extends GetxController {
//   final Connectivity _connectivity = Connectivity();

//   @override
//   void onInit() {
//     _connectivity.onConnectivityChanged.listen(
//       (event) => event.map((e) => _updateConnectionStatus(e)).toList(),
//     );
//     super.onInit();
//   }

//   Future<void> _updateConnectionStatus(ConnectivityResult result) async {
//     if (result == ConnectivityResult.none) {
//       await Future.delayed(const Duration(microseconds: 200));
//       Get.bottomSheet(
//         Container(
//           padding: const EdgeInsets.all(20),
//           decoration: const BoxDecoration(
//             color: Colors.white,
//             borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
//           ),
//           child: Image.asset(AppAssets.noInternet),
//         ),
//         isDismissible: false,
//       );
//     } else {
//       if (Get.isBottomSheetOpen == true) {
//         final token = await LocalPref.getAuthToken();
//         Get.back();
//         if (token != null) {
//           await Future.delayed(const Duration(seconds: 1));
//           Get.back();
//         }
//       }
//       Get.isBottomSheetOpen == true ? Get.back() : null;
//     }
//   }
// }


import 'dart:async';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:peace_radio/feature/course/config/local_database/local_pref.dart';
import 'package:peace_radio/feature/course/core/theme/app_color.dart';
import 'package:peace_radio/feature/course/utils/constant/assets.dart';

class ConnectivityController extends GetxController {
  final Connectivity _connectivity = Connectivity();
  final RxBool isRetrying = false.obs;

  @override
  void onInit() {
    _connectivity.onConnectivityChanged.listen(
      (event) => event.map((e) => _updateConnectionStatus(e)).toList(),
    );
    super.onInit();
  }

  Future<void> _updateConnectionStatus(ConnectivityResult result) async {
    if (result == ConnectivityResult.none) {
      await Future.delayed(const Duration(milliseconds: 200));
      _showNoInternetBottomSheet();
    } else {
      if (Get.isBottomSheetOpen == true) {
        final token = await LocalPref.getAuthToken();
        Get.back();
        if (token != null) {
          await Future.delayed(const Duration(seconds: 1));
          Get.back();
        }
      }
    }
  }

  void _showNoInternetBottomSheet() {
    if (Get.isBottomSheetOpen == true) return;

    Get.bottomSheet(
      WillPopScope(
        onWillPop: () async => false,
        child: Container(
          padding: const EdgeInsets.all(20),
          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Image.asset(AppAssets.noInternet),
              const SizedBox(height: 20),
              const Text(
                'No Internet Connection',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 10),
              const Text(
                'Please check your internet connection and try again',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.grey,
                ),
              ),
              const SizedBox(height: 20),
              Obx(
                () => ElevatedButton(
                  
                  // backgroundColor: isRetrying.value ? Colors.grey : Colors.blue,
                  onPressed: isRetrying.value ? null : _retryConnection,
                  style: ElevatedButton.styleFrom(
                     backgroundColor: AppColors.primary,
                    minimumSize: const Size(double.infinity, 45),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  child: isRetrying.value
                      ? const Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            SizedBox(
                              width: 20,
                              height: 20,
                              child: CircularProgressIndicator(
                                strokeWidth: 2,
                                valueColor: AlwaysStoppedAnimation<Color>(
                                  Colors.white,
                                ),
                              ),
                            ),
                            SizedBox(width: 10),
                            Text('Checking...'),
                          ],
                        )
                      : const Text('Retry',style: TextStyle(color: Colors.black),),
                ),
              ),
            ],
          ),
        ),
      ),
      isDismissible: false,
      enableDrag: false,
    );
  }

  Future<void> _retryConnection() async {
    isRetrying.value = true;

    try {
      final result = await _connectivity.checkConnectivity();
      
      await Future.delayed(const Duration(seconds: 1));

      if (result.first != ConnectivityResult.none) {
        // Connection is back
        if (Get.isBottomSheetOpen == true) {
          final token = await LocalPref.getAuthToken();
          Get.back();
          if (token != null) {
            await Future.delayed(const Duration(seconds: 1));
            Get.back();
          }
        }
      } else {
        // Still no connection, show message
        Get.showSnackbar(
          const GetSnackBar(
            message: 'Still no internet connection. Please try again.',
            duration: Duration(seconds: 2),
            backgroundColor: Colors.red,
          ),
        );
      }
    } finally {
      isRetrying.value = false;
    }
  }
}