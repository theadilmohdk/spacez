import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:http/http.dart' as http;

class HttpHelper {
  final http.Client _client = http.Client();

  Future<ApiResponse> get({required String url}) async {
    try {
      final response = await http.get(Uri.parse(url));
      return _handleResponse(response);
    } on SocketException {
      return ApiResponse.error('No Internet Connection');
    } on TimeoutException {
      return ApiResponse.error('Request Timeout');
    } catch (e) {
      return ApiResponse.error('Something went wrong: $e');
    }
  }

  Future<ApiResponse> post({required String url, Object? body}) async {
    try {
      final response = await http.post(Uri.parse(url), body: jsonEncode(body));
      return _handleResponse(response);
    } on SocketException {
      return ApiResponse.error('No Internet Connection');
    } on TimeoutException {
      return ApiResponse.error('Request Timeout');
    } catch (e) {
      return ApiResponse.error('Something went wrong: $e');
    }
  }

  Future<ApiResponse> delete({required String url}) async {
    try {
      final response = await http.delete(Uri.parse(url));
      return _handleResponse(response);
    } on SocketException {
      return ApiResponse.error('No Internet Connection');
    } on TimeoutException {
      return ApiResponse.error('Request Timeout');
    } catch (e) {
      return ApiResponse.error('Something went wrong: $e');
    }
  }

  Future<ApiResponse> multipart({
    required String url,
    required Map<String, String> fields,
    File? file,
    String fieldName = 'file',
  }) async {
    try {
      final request = http.MultipartRequest('POST', Uri.parse(url));
      // Add fields
      request.fields.addAll(fields);

      // Attach file
      if (file != null) {
        request.files.add(
          await http.MultipartFile.fromPath(fieldName, file.path),
        );
      }

      final streamResponse = await request.send();
      final response = await http.Response.fromStream(streamResponse);

      return _handleResponse(response);
    } on SocketException {
      return ApiResponse.error('No Internet Connection');
    } on TimeoutException {
      return ApiResponse.error('Request Timeout');
    } catch (e) {
      return ApiResponse.error('Something went wrong: $e');
    }
  }

  Future<ApiResponse> downloadFile({
    required String url,
    required void Function(int recieved, int total) onProgress,
    required String savePath,
    required String fileName,
  }) async {
    try {
      final request = http.Request('GET', Uri.parse(url));
      final response = await _client.send(request);

      if (response.statusCode != 200) {
        throw 'Failed to download file ${response.statusCode}';
      }

      final contentLength = response.contentLength ?? 0;
      final file = File(savePath);
      final sink = file.openWrite();
      int received = 0;

      await response.stream
          .listen(
            (value) {
              received += value.length;
              sink.add(value);
              if (contentLength != 0) {
                onProgress(received, contentLength);
              }
            },
            onDone: () async {
              await sink.flush();
              await sink.close();
            },
            onError: (error) {
              throw error;
            },
            cancelOnError: true,
          )
          .asFuture();
      return ApiResponse.success(file.path);
    } on SocketException {
      return ApiResponse.error('No Internet Connection');
    } on TimeoutException {
      return ApiResponse.error('Request Timeout');
    } catch (e) {
      return ApiResponse.error('Something went wrong: $e');
    }
  }

  ApiResponse _handleResponse(http.Response response) {
    try {
      final json = jsonDecode(response.body);
      if (response.statusCode == 200 || response.statusCode == 201) {
        return ApiResponse.success(json);
      } else {
        final msg = json is Map && json['message'] != null
            ? json['message']
            : "Server error (${response.statusCode})";
        return ApiResponse.error(msg, statusCode: response.statusCode);
      }
    } catch (e) {
      return ApiResponse.error("Failed to parse server response");
    }
  }
}

class ApiResponse {
  final bool success;
  final dynamic data;
  final String? message;
  final int? statusCode;

  ApiResponse._({
    required this.success,
    this.data,
    this.message,
    this.statusCode,
  });

  factory ApiResponse.success(dynamic data) =>
      ApiResponse._(success: true, data: data);

  factory ApiResponse.error(String message, {int? statusCode}) =>
      ApiResponse._(success: false, message: message, statusCode: statusCode);
}
