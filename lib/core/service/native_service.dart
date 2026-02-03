import 'package:flutter/services.dart' show MethodChannel;

class NativeService {
  static const platform = MethodChannel('com.peace_radio/helper');

  static Future<String?> getDeviceId() async {
    try {
      final deviceId = await platform.invokeMethod('getDeviceId');
      return deviceId;
    } catch (e) {
      print(e);
      return null;
    }
  }
}
