import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:peace_radio/feature/course/features/course/model/module.dart';

final referenceNotifier = StateProvider.autoDispose<CourseModuleModel?>((ref) => null);

