import 'dart:convert' show jsonEncode, jsonDecode;

import 'package:hive_flutter/adapters.dart' show Hive;

class BaseUserStorage {
  static const String _box = 'app_settings';
  static const String _key = 'app_settings';

  static Future<void> save(Map<String, dynamic> json) async {
    final data = jsonEncode(json);
    await Hive.box(_box).put(_key, data);
  }

  static Future<Map<String, dynamic>?> load() async {
    final data = await Hive.box(_box).get(_key);
    if (data == null) return null;
    return jsonDecode(data);
  }

  static Future<void> clear() async {
    await Hive.box(_box).delete(_key);
  }
}
