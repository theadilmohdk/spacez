import 'package:flutter_riverpod/flutter_riverpod.dart';

final youtubePlayerProvider =
    StateNotifierProvider<YoutubePlayerNotifier, String?>(
      (ref) => YoutubePlayerNotifier(),
    );

class YoutubePlayerNotifier extends StateNotifier<String?> {
  YoutubePlayerNotifier() : super(null);

  void changeVideo(String? videoLink) {
    if (videoLink == null) return;
    state = videoLink;
  }

  void clearVideo() {
    state = null;
  }
}

// final videoControllerProvider = ChangeNotifierProvider<VideoController>(
//   (ref) => VideoController(),
// );
//
// class VideoController extends ChangeNotifier {
//   YoutubePlayerController? youtubePlayerController;
//   String? currentUrl;
//
//   initializeVideo(String? url) async {
//     if (url == null || currentUrl == url) return;
//     print('================CURRENT VIDEO LINK $url =================');
//     youtubePlayerController?.dispose();
//     youtubePlayerController = YoutubePlayerController(
//       initialVideoId: YoutubePlayer.convertUrlToId(url)!,
//       flags: const YoutubePlayerFlags(autoPlay: false, mute: false),
//     );
//     currentUrl = url;
//     notifyListeners();
//   }
//
//   @override
//   void dispose() {
//     youtubePlayerController?.dispose();
//     super.dispose();
//   }
// }
