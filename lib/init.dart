import 'package:hive_flutter/hive_flutter.dart';

Future<void> init() async {
  await Hive.initFlutter();
  await Hive.openBox('app_settings');
}