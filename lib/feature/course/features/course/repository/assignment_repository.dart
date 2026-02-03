import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:peace_radio/feature/course/config/api/api_config.dart';
import 'package:peace_radio/feature/course/config/dio/dio_client.dart';
import 'package:peace_radio/feature/course/config/dio/dio_errors.dart';
import 'package:peace_radio/feature/course/config/local_database/local_pref.dart';

final assignmentRepositoryProvider = Provider<AssignmentRepository>((ref) {
  final dio = ref.watch(dioProvider);
  return AssignmentRepository(dio);
});

class AssignmentRepository {
  final DioClient _dioClient;

  AssignmentRepository(this._dioClient);

  Future<void> uploadAssignment({
    required int helperId,
    required int courseId,
    required List<File> files,
    required void Function(int sent, int total) onSendProgress,
  }) async {
    final candidateId = await LocalPref.getCandidateId();
    try {
      final formData = FormData.fromMap({
        'course_help_id': helperId,
        'course_master_id': courseId,
        'course_candidate_id': candidateId,
        'files[]': [
          for (var file in files)
            await MultipartFile.fromFile(
              file.path,
              filename: file.path.split('/').last,
            ),
        ],
      });

      await _dioClient.dio.post(
        ApiConfig.submitAssignment,
        data: formData,
        onSendProgress: onSendProgress,
      );
    } catch (e) {
      throw dioErrorHandler(e);
    }
  }

  Future<bool> deleteAssignment(int id, int index, String file) async {
    try {
      final data = {
        'assignment_id': id,
        'delete_type': 'file',
        'file_index': index,
        'file_name': file,
      };
      final response = await _dioClient.dio.delete(
        ApiConfig.deleteAssignment,
        data: data,
      );
      return response.statusCode == 200;
    } catch (e) {
      throw dioErrorHandler(e);
    }
  }
}
