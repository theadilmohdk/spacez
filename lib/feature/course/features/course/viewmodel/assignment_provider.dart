import 'dart:io';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:peace_radio/feature/course/features/course/repository/assignment_repository.dart';


final assignmentProvider = StateNotifierProvider.autoDispose<AssignmentNotifier, double>((
  ref,
) {
  final repo = ref.watch(assignmentRepositoryProvider);
  return AssignmentNotifier(repo);
});

class AssignmentNotifier extends StateNotifier<double> {
  AssignmentNotifier(this._repo) : super(0.0);

  final AssignmentRepository _repo;

  Future<void> uploadAssignment({
    required int helperId,
    required int courseId,
    required List<File> files,
  }) async {
    state = 0;
    await _repo.uploadAssignment(
      helperId: helperId,
      courseId: courseId,
      files: files,
      onSendProgress: (sent, total) {
        state = sent / total;
      },
    );
  }

  Future<bool> deleteAssignment(int id, int index,String file) async {
    return _repo.deleteAssignment(id, index,file);
  }
}
