import 'dart:io';

import 'package:dio/dio.dart';
import 'package:open_file/open_file.dart';
import 'package:path_provider/path_provider.dart';
import 'package:peace_radio/feature/course/utils/helper/helper.dart';
import 'package:permission_handler/permission_handler.dart';

class StorageService {
  static final Dio _dio = Dio();

  static Future<void> downloadPdf(String url,String fileName) async {
    try {
      if(await _requestPermission()){
        final filePath = await _getFilePath(fileName);
        var response = await _dio.download(url, filePath);
        if(response.statusCode==200){
          _openFile(filePath);
        }
      }else{
        Helper.showSheet(
          message: 'Download Failed ',
          failure: true
        );
      }
    } catch (e) {
      Helper.showSheet(
        message: 'Download Failed $e',
        failure: true
      );
    }
  }

  static Future<String> _getFilePath(String fileName) async {
    Directory directory;

    if (Platform.isAndroid) {
      directory = Directory('/storage/emulated/0/Download/PeaceRadio');
    } else {
      final baseDir = await getApplicationDocumentsDirectory();
      directory = Directory('${baseDir.path}/PeaceRadio');
    }

    if (!await directory.exists()) {
      await directory.create(recursive: true);
    }

    return '${directory.path}/$fileName';
  }

  static Future<bool> _requestPermission() async {
    if(Platform.isAndroid){
      await Permission.storage.request();
      PermissionStatus status = await Permission.manageExternalStorage.request();
      return status.isGranted;
    }else{
      return true;
    }
  }

  static _openFile(String filePath){
    OpenFile.open(filePath);
  }
}
