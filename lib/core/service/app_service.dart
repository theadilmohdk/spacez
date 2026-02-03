import 'dart:io' show File;

import 'package:image_picker/image_picker.dart';

class AppService {
  static Future<File?> pickImage(ImageSource source) async {
    try {
      final image = await ImagePicker().pickImage(source: source);
      if (image != null) {
        return File(image.path);
      }
      return null;
    } catch (e) {
      print(e);
      return null;
    }
  }

  static Future<List<File>> pickMultipleImage() async {
    try {
      final image = await ImagePicker().pickMultiImage();
      if (image.isNotEmpty) {
        return image.map((e) => File(e.path)).toList();
      }
      return [];
    } catch (e) {
      print(e);
      return [];
    }
  }
}
