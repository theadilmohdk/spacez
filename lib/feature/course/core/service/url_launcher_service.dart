import 'package:peace_radio/feature/course/utils/helper/helper.dart';
import 'package:url_launcher/url_launcher.dart';

class UrlLauncherService {
  static Future<void> launchURL(String url) async {
    try {
      if (!await launchUrl(Uri.parse(url))) {
        Helper.showSheet(
          message: 'Could not launch donation page',
          failure: true
        );
      }
    } catch (e) {
      Helper.showSheet(
        message: 'Error to launch $e',
        failure: true
      );
    }
  }
}
