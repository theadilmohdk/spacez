import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:open_file/open_file.dart';
import 'package:path_provider/path_provider.dart';
import 'package:permission_handler/permission_handler.dart';

final downloadProvider = StateNotifierProvider.autoDispose<DownloadNotifier, DownloadState>(
      (ref) => DownloadNotifier(),
);

class DownloadNotifier extends StateNotifier<DownloadState> {
  DownloadNotifier() : super(DownloadInitial());

  final Dio _dio = Dio();

  Future<void> downloadFile({
    required String url,
    required String fileName,
  }) async {
    try {
      state = DownloadProgress(0);

      if (!await _requestPermission()) {
        state = DownloadFailure("Permission Denied");
        return;
      }

      final filePath = await _getFilePath(fileName);
      final file = File(filePath);

      if (await file.exists()) {
        state = DownloadSuccess(filePath);
        // await OpenFile.open(filePath);
        return;
      }

      await _dio.download(
        url,
        filePath,
        onReceiveProgress: (received, total) {
          if (total != -1) {
            state = DownloadProgress(received / total);
          }
        },
      );

      state = DownloadSuccess(filePath);
      await OpenFile.open(filePath);
    } catch (e) {
      state = DownloadFailure(e.toString());
    }
  }

  Future<String> _getFilePath(String fileName) async {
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

  Future<bool> _requestPermission() async {
    await Permission.storage.request();
    if (Platform.isAndroid && await _isAndroid10OrBelow()) {
      var status = await Permission.storage.request();
      return status.isGranted;
    }
    var status = await Permission.manageExternalStorage.status;
    if (status.isGranted) return true;

    status = await Permission.manageExternalStorage.request();
    if (status.isGranted) return true;

    await openAppSettings();
    return false;
  }

  Future<bool> _isAndroid10OrBelow() async {
    String osVersion = Platform.operatingSystemVersion;
    final match = RegExp(r'Android\s+(\d+)').firstMatch(osVersion);
    if (match != null) {
      int version = int.parse(match.group(1)!);
      return version <= 10;
    }
    return false;
  }
}

abstract class DownloadState {}

class DownloadInitial extends DownloadState {}

class DownloadProgress extends DownloadState {
  final double progress;
  DownloadProgress(this.progress);
}

class DownloadSuccess extends DownloadState {
  final String filePath;
  DownloadSuccess(this.filePath);
}

class DownloadFailure extends DownloadState {
  final String error;
  DownloadFailure(this.error);
}