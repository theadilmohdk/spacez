import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:peace_radio/feature/course/core/routes/app_routes.dart';
import 'package:peace_radio/feature/course/features/course/view/course_screen.dart';

class NativeHelper {
  static const _channel = MethodChannel('com.peace_radio_module/helper');

  // GET FCM TOKEN
  static Future<String?> getFcmToken() async {
    try {
      final token = await _channel.invokeMethod<String>('getFcmToken');
      return token;
    } catch (e) {
      print("Error getting FCM Token: $e");
      return null;
    }
  }

  // GET UUID
  static Future<String?> getUuid() async {
    try {
      final uuid = await _channel.invokeMethod<String>('getUuid');
      return uuid;
    } catch (e) {
      print("Error getting UUID: $e");
      return null;
    }
  }

  // GET UUID
  static Future<String?> getPrmsId() async {
    try {
      final uuid = await _channel.invokeMethod<String>('getPrmsId');
      return uuid;
    } catch (e) {
      print("Error getting UUID: $e");
      return null;
    }
  }

  /// Share Audio Deep Link
  static Future<String?> shareAudio(String url) async {
    try {
      final result = await _channel.invokeMethod<String>('shareAudio', {
        "url": url,
      });
      return result;
    } catch (e) {
      print("Error sharing audio: $e");
      return null;
    }
  }

  /// set reminder
  static Future<void> setReminder({
    required String moduleId,
    required String reminderTime,
    required String title,
    required String description,
    required List<int> days,
  }) async {
    try {
      await _channel.invokeMethod('setLearningReminder', {
        'moduleId': moduleId,
        'reminderTime': reminderTime,
        'title': title,
        'description': description,
        'days': days,
      });
    } catch (e) {
      print('Error set reminder $e');
    }
  }

  //share file

  /// Share File (PDF, Certificate, Documents, etc.)
/// Returns true if share was successful, false otherwise
static Future<bool> shareFile(String filePath) async {
  try {
    final result = await _channel.invokeMethod<bool>('shareFile', {
      "filePath": filePath
    });
    return result ?? false;  // Return false if result is null
  } catch (e) {
    print("Error sharing file: $e");
    return false;
  }
}

  // static Future<String?> shareBinaryFile({
  //   required Uint8List fileBytes,
  //   required String fileName,
  //   required String mimeType,
  // }) async {
  //   try {
  //     final result = await _channel.invokeMethod<String>('shareBinaryFile', {
  //       "fileBytes": fileBytes,
  //       "fileName": fileName,
  //       "mimeType": mimeType,
  //     });
  //     return result;
  //   } catch (e) {
  //     print("Error sharing binary file: $e");
  //     return null;
  //   }
  // }

  /// remove reminder
  static Future<void> removeReminder(String moduleId) async {
    try {
      await _channel.invokeMethod('removeLearningReminder', {
        'moduleId': moduleId,
      });
    } catch (e) {
      print("Error removing reminder: $e");
    }
  }

  /// open module
  static Future<void> setupMethodChannelHandler() async {
    try {
      final moduleId = await _channel.invokeMethod<Map<String, dynamic>>(
        'getOpenLearningModule',
      );
      if (moduleId != null) {
        await Future.delayed(const Duration(milliseconds: 500));
        final int courseId = int.parse("${moduleId['moduleId']}");
        Get.offAll(() => CourseScreen(courseId: courseId));
        clearModuleId();
      } else {
        Get.offAllNamed(AppRoutes.dashboard);
      }
    } catch (e) {
      Get.offAllNamed(AppRoutes.dashboard);
    }
  }

  /// clear module
  static Future<void> clearModuleId() async {
    try {
      await _channel.invokeMethod('clearOpenLearningModule');
    } catch (e) {
      print("Error clear module Id: $e");
    }
  }
}
