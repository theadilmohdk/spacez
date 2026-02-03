import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:peace_radio/feature/course/features/course/repository/course_repository.dart';
import 'package:peace_radio/feature/course/features/home/viewmodel/home_provider.dart';

final courseProvider = FutureProvider.autoDispose.family<Map<String,dynamic>, String>((ref, id,) async {
  final repo = ref.watch(courseRepositoryProvider);
  final result = await repo.fetchCourseData(id);
  return result.when(success: (data) => data, failure: (error) => throw error);
});

final moduleQuestionProvider = FutureProvider.autoDispose.family<Map<String,dynamic>,int>((ref,id) async {
  final repo = ref.watch(courseRepositoryProvider);
  final result = await repo.getParticularModuleQuestion(id);
  return result.when(success: (data) => data, failure: (error) => throw error);
},);

final courseDropProvider = FutureProvider.autoDispose.family<bool,int>((ref,courseId) async {
  final repo = ref.watch(courseRepositoryProvider);
  final result = await repo.dropCourse(courseId);
  return result.when(
    success: (data) {
      ref.invalidate(homeProvider);
      return data;
    },
    failure: (error) => throw error,
  );
});

final fetchMyCourseCertificateProvider = FutureProvider.autoDispose.family<String,int>((ref,id) async {
  final repo = ref.watch(courseRepositoryProvider);
  final result = await repo.getCourseCertificate(id);
  return result.when(success: (data) => data, failure: (error) => throw error);
},);