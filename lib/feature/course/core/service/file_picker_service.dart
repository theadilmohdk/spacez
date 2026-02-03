import 'dart:io';

import 'package:file_picker/file_picker.dart';

class FilePickerService {
  static Future<List<File>> pickFiles() async {

    try {
      FilePickerResult? result = await FilePicker.platform.pickFiles(
        allowMultiple: true,
        type: FileType.any,
      );

      if (result != null && result.files.isNotEmpty) {
        final files =
            result.files
                .where((file) => file.path != null)
                .map((file) => File(file.path!))
                .toList();
        return files;
      } else {
        return [];
      }
    } catch (e) {
      return [];
    }
  }
}
