import 'package:dio/dio.dart';
import 'package:get/get.dart';
import 'package:peace_radio/feature/course/config/local_database/local_pref.dart';
import 'package:peace_radio/feature/course/features/auth/view/login_screen.dart';

class
AuthInterceptor extends Interceptor {


  @override
  Future<void> onRequest(
      RequestOptions options,
      RequestInterceptorHandler handler,
      ) async {
    String? token = await LocalPref.getAuthToken();
    if (token != null) {
      options.headers['Authorization'] = 'Bearer $token';
    }
    return handler.next(options);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    if (err.response?.statusCode == 401) {
      // unauthorized
      Get.offAll(()=> const LoginScreen());
    }
    return handler.next(err);
  }
}
