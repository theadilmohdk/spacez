import 'dart:developer';

import 'package:dio/dio.dart';

String dioErrorHandler(Object e) {
  if (e is DioException) {
    log('==============DIO ERROR  ${e.response?.data.toString()}===============');

    // Handle connection-related errors
    if (e.type == DioExceptionType.connectionTimeout) {
      return 'Connection timed out. Please try again.';
    } else if (e.type == DioExceptionType.receiveTimeout) {
      return 'Server took too long to respond. Please try again later.';
    } else if (e.type == DioExceptionType.sendTimeout) {
      return 'Request timed out. Please check your connection and try again.';
    } else if (e.type == DioExceptionType.cancel) {
      return 'Request was cancelled.';
    } else if (e.type == DioExceptionType.unknown) {
      if (e.message != null && e.message!.contains('SocketException')) {
        return 'No internet connection. Please check your connection.';
      } else {
        return 'Connection error. Please check your internet connection.';
      }
    } else if (e.type == DioExceptionType.badResponse) {
      // Handle specific HTTP status codes
      final statusCode = e.response?.statusCode;
      final responseData = e.response?.data;

      // Try to extract error message from response
      String? serverMessage;
      if (responseData != null) {
        if (responseData is Map) {
          serverMessage = responseData['message']?.toString() ??
              responseData['error']?.toString() ??
              responseData['detail']?.toString();
        } else if (responseData is String) {
          serverMessage = responseData;
        }
      }

      switch (statusCode) {
      // Client errors (4xx)
        case 400:
          return serverMessage ?? 'Bad request. Please check your input and try again.';
        case 401:
          return serverMessage ?? 'Authentication failed. Please log in again.';
        case 403:
          return serverMessage ?? 'Access denied. You don\'t have permission to perform this action.';
        case 404:
          return serverMessage ?? 'The requested resource was not found.';
        case 405:
          return serverMessage ?? 'Method not allowed for this request.';
        case 406:
          return serverMessage ?? 'Request format not acceptable.';
        case 408:
          return serverMessage ?? 'Request timeout. Please try again.';
        case 409:
          return serverMessage ?? 'Conflict occurred. Please refresh and try again.';
        case 410:
          return serverMessage ?? 'The requested resource is no longer available.';
        case 413:
          return serverMessage ?? 'Request entity too large. Please reduce the size and try again.';
        case 414:
          return serverMessage ?? 'Request URI too long.';
        case 415:
          return serverMessage ?? 'Unsupported media type.';
        case 422:
          return serverMessage ?? 'Unable to process the request. Please check your input.';
        case 429:
          return serverMessage ?? 'Too many requests. Please try again later.';

      // Server errors (5xx)
        case 500:
          return serverMessage ?? 'Internal server error. Please try again later.';
        case 501:
          return serverMessage ?? 'Feature not implemented on the server.';
        case 502:
          return serverMessage ?? 'Bad gateway. The server is temporarily unavailable.';
        case 503:
          return serverMessage ?? 'Service unavailable. Please try again later.';
        case 504:
          return serverMessage ?? 'Gateway timeout. The server took too long to respond.';
        case 505:
          return serverMessage ?? 'HTTP version not supported.';
        case 507:
          return serverMessage ?? 'Insufficient storage on the server.';
        case 508:
          return serverMessage ?? 'Server detected an infinite loop while processing the request.';
        case 510:
          return serverMessage ?? 'Further extensions to the request are required.';
        case 511:
          return serverMessage ?? 'Network authentication required.';

      // Default cases
        default:
          if (statusCode != null && statusCode >= 400 && statusCode < 500) {
            return serverMessage ?? 'Client error occurred. Please check your request.';
          } else if (statusCode != null && statusCode >= 500) {
            return serverMessage ?? 'Server error occurred. Please try again later.';
          } else {
            return serverMessage ?? 'An unexpected error occurred. Please try again.';
          }
      }
    } else {
      return e.message ?? 'An unexpected error occurred. Please try again.';
    }
  }

  // Handle non-Dio exceptions
  return 'An unexpected error occurred: ${e.toString()}';
}
