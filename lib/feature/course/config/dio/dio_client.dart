import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:peace_radio/feature/course/config/api/api_config.dart';
import 'package:peace_radio/feature/course/config/dio/auth_interceptor.dart';

final dioProvider = Provider<DioClient>((ref) => DioClient());

class DioClient {
  final Dio _dio = Dio();

  Dio get dio => _dio;

  DioClient() {
    _dio.options = BaseOptions(
      baseUrl: ApiConfig.baseUrl,
      headers: {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
      },
    );
    _dio.interceptors.addAll([
      AuthInterceptor(),
      LogInterceptor(
        request: true,
        error: true,
        requestBody: true,
        responseBody: true,
        requestHeader: true,
        responseHeader: false
      ),
    ]);
  }

  Future<Response> get({
    required String path,
    Map<String, dynamic>? queryParameters,
  }) async {
    return _dio.get(path, queryParameters: queryParameters);
  }

  Future<Response> post({required String path, Object? data}) async {
    return _dio.post(path, data: data);
  }
}
