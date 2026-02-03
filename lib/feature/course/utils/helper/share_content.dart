import 'package:dio/dio.dart';
import 'package:path_provider/path_provider.dart';
import 'package:peace_radio/feature/course/config/dio/dio_errors.dart';
import 'package:peace_radio/feature/course/utils/helper/helper.dart';
import 'package:share_plus/share_plus.dart';

// void shareRadio({
//   required String title,
//   required String description,
//   String? link,
//   String? courseId,
// }) {
//   Share.share('''
//   പീസ് റേഡിയോയിൽ കേൾക്കാം
//   $title
//   $description
//   ${courseId != null ? 'https://prmsv2.peaceradio.com/course/$courseId':''}
//   ${link ?? ''}
//   __
//   പീസ് റേഡിയോ
//   ''');
// }
Future<void> shareCertificate(String url) async {
  try{
    final Dio dio = Dio();
    final tempDir = await getTemporaryDirectory();
    final tempPath = '${tempDir.path}/certificate.png';

    await dio.download(url, tempPath);

    await Share.shareXFiles(
      [XFile(tempPath)]
    );
  }catch(e){
    Helper.showSheet(
      message: dioErrorHandler(e),
      failure: true
    );
  }
}