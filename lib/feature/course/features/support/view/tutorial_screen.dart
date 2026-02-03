import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:peace_radio/feature/course/core/theme/app_color.dart';
import 'package:peace_radio/feature/course/features/support/model/tutorial_model.dart';
import 'package:peace_radio/feature/course/features/support/repository/support_repository.dart';
import 'package:youtube_player_flutter/youtube_player_flutter.dart';

class TutorialScreen extends ConsumerStatefulWidget {
  const TutorialScreen({super.key});

  static const String route = '/tutorial-screen';

  @override
  ConsumerState<TutorialScreen> createState() => _TutorialScreenState();
}

class _TutorialScreenState extends ConsumerState<TutorialScreen> {
  List<TutorialModel> tutorials = [];
  PageController pageController = PageController();
  YoutubePlayerController? youtubePlayerController;
  bool isLoading = true;
  bool hasError = false;
  int currentIndex = 0;
  bool isPlayerReady = false;

  void loadPlayer(String url) {
    try {
      final videoId = YoutubePlayer.convertUrlToId(url);
      if (videoId != null) {
        youtubePlayerController?.dispose();
        youtubePlayerController = YoutubePlayerController(
          initialVideoId: videoId,
          flags: const YoutubePlayerFlags(
            autoPlay: false,
            mute: false,
            enableCaption: true,
            hideControls: false,
            disableDragSeek: false,
            loop: false,
            isLive: false,
            forceHD: false,
            startAt: 0,
          ),
        );

        // Add listener for fullscreen detection
        youtubePlayerController?.addListener(_onPlayerStateChange);
      }
    } catch (e) {
      print('Error loading video: $e');
    }
  }

  void _onPlayerStateChange() {
    if (youtubePlayerController != null) {
      // You can add custom handling here if needed
      if (mounted) {
        setState(() {
          isPlayerReady = true;
        });
      }
    }
  }

  @override
  void initState() {
    super.initState();
    // Set system UI overlay to maintain consistent UI
    SystemChrome.setSystemUIOverlayStyle(
      const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.light,
        systemNavigationBarColor: Colors.white,
        systemNavigationBarIconBrightness: Brightness.dark,
      ),
    );

    // Lock to portrait orientation
    SystemChrome.setPreferredOrientations([
      DeviceOrientation.portraitUp,
    ]);

    loadVideos();
  }

  void loadVideos() async {
    try {
      setState(() {
        isLoading = true;
        hasError = false;
      });

      final result = await ref.read(supportRepositoryProvider).fetchTutorials();
      result.when(
        success: (data) {
          if (data.isNotEmpty) {
            loadPlayer(data.first.youtubeLink ?? '');
            setState(() {
              tutorials = data;
              isLoading = false;
            });
          } else {
            setState(() {
              isLoading = false;
              hasError = true;
            });
          }
        },
        failure: (error) {
          setState(() {
            isLoading = false;
            hasError = true;
          });
        },
      );
    } catch (e) {
      setState(() {
        isLoading = false;
        hasError = true;
      });
    }
  }

  // Method to open video in a modal fullscreen overlay
  void _openVideoModal(String videoUrl) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => _VideoModalPlayer(videoUrl: videoUrl),
    );
  }

  // Alternative method to open in new page
  void _openVideoInNewPage(String videoUrl) {
    Navigator.of(context).push(
      PageRouteBuilder(
        pageBuilder: (context, animation, secondaryAnimation) =>
            _FullScreenVideoPage(videoUrl: videoUrl),
        transitionDuration: const Duration(milliseconds: 300),
        reverseTransitionDuration: const Duration(milliseconds: 300),
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          return SlideTransition(
            position: Tween<Offset>(
              begin: const Offset(0.0, 1.0),
              end: Offset.zero,
            ).animate(CurvedAnimation(
              parent: animation,
              curve: Curves.easeInOut,
            )),
            child: child,
          );
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        // Ensure portrait orientation when navigating back
        SystemChrome.setPreferredOrientations([
          DeviceOrientation.portraitUp,
        ]);
        return true;
      },
      child: Scaffold(
        backgroundColor: const Color(0xFFF8F9FA),
        appBar: AppBar(
          elevation: 0,
          backgroundColor: AppColors.primary,
          foregroundColor: Colors.white,
          centerTitle: true,
          systemOverlayStyle: const SystemUiOverlayStyle(
            statusBarColor: Colors.transparent,
            statusBarIconBrightness: Brightness.light,
          ),
          title: const Text(
            'Learn with Video Guides',
            style: TextStyle(
              color: Colors.white,
              fontSize: 20,
              fontWeight: FontWeight.w600,
            ),
          ),
          actions: [
            if (tutorials.isNotEmpty)
              Container(
                margin: const EdgeInsets.only(right: 16),
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.2),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  '${currentIndex + 1}/${tutorials.length}',
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w600,
                    fontSize: 14,
                  ),
                ),
              ),
          ],
        ),
        body: SafeArea(child: _buildBody()),
      ),
    );
  }

  Widget _buildBody() {
    if (isLoading) {
      return _buildLoadingState();
    }

    if (hasError || tutorials.isEmpty) {
      return _buildErrorState();
    }

    return Column(
      children: [
        // Header section
        Container(
          width: double.maxFinite,
          decoration: BoxDecoration(
            borderRadius: const BorderRadius.vertical(
                bottom: Radius.circular(25)
            ),
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                AppColors.primary,
                AppColors.primary.withValues(alpha: 0.8),
              ],
            ),
          ),
          child: const Padding(
            padding: EdgeInsets.fromLTRB(20, 0, 20, 30),
            child: Column(
              children: [
                Text(
                  'Step-by-step tutorials to help you get started',
                  style: TextStyle(
                    color: Colors.white70,
                    fontSize: 14,
                  ),
                ),
              ],
            ),
          ),
        ),

        // Content section
        Expanded(
          child: Container(
            decoration: const BoxDecoration(
              color: Color(0xFFF8F9FA),
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(25),
                topRight: Radius.circular(25),
              ),
            ),
            child: Column(
              children: [
                // Video and content
                Expanded(
                  child: PageView.builder(
                    controller: pageController,
                    onPageChanged: (value) {
                      setState(() {
                        currentIndex = value;
                        loadPlayer(tutorials[value].youtubeLink ?? '');
                      });
                    },
                    itemCount: tutorials.length,
                    itemBuilder: (context, index) => _buildTutorialPage(index),
                  ),
                ),

                // Navigation controls
                _buildNavigationControls(),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildTutorialPage(int index) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 10),

          // Video Player Container
          Container(
            width: double.infinity,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: Colors.grey.withValues(alpha: 0.1),
                  blurRadius: 15,
                  offset: const Offset(0, 8),
                ),
              ],
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: AspectRatio(
                aspectRatio: 16 / 9,
                child: youtubePlayerController != null
                    ? Stack(
                  children: [
                    YoutubePlayer(
                      showVideoProgressIndicator: true,
                      controller: youtubePlayerController!,
                      progressIndicatorColor: AppColors.primary,
                      progressColors: const ProgressBarColors(
                        playedColor: AppColors.primary,
                        handleColor: AppColors.primary,
                      ),
                      onReady: () {
                        setState(() {
                          isPlayerReady = true;
                        });
                      },
                      onEnded: (metaData) {
                        // Ensure portrait orientation when video ends
                        SystemChrome.setPreferredOrientations([
                          DeviceOrientation.portraitUp,
                        ]);
                      },
                    ),

                    // Custom controls overlay
                    Positioned(
                      bottom: 10,
                      right: 10,
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          // Modal fullscreen button
                          GestureDetector(
                            onTap: () => _openVideoModal(tutorials[index].youtubeLink ?? ''),
                            child: Container(
                              padding: const EdgeInsets.all(8),
                              margin: const EdgeInsets.only(right: 8),
                              decoration: BoxDecoration(
                                color: Colors.black54,
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: const Icon(
                                Icons.open_in_full,
                                color: Colors.white,
                                size: 20,
                              ),
                            ),
                          ),

                          // New page fullscreen button
                          GestureDetector(
                            onTap: () => _openVideoInNewPage(tutorials[index].youtubeLink ?? ''),
                            child: Container(
                              padding: const EdgeInsets.all(8),
                              decoration: BoxDecoration(
                                color: Colors.black54,
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: const Icon(
                                Icons.fullscreen,
                                color: Colors.white,
                                size: 20,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                )
                    : Container(
                  color: Colors.grey[100],
                  child: Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.play_circle_outline,
                          size: 64,
                          color: Colors.grey[400],
                        ),
                        const SizedBox(height: 16),
                        Text(
                          'Loading video...',
                          style: TextStyle(
                            color: Colors.grey[600],
                            fontSize: 16,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),

          const SizedBox(height: 24),

          // Tutorial Content
          if (tutorials[index].html != null && tutorials[index].html!.isNotEmpty)
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.withValues(alpha: 0.08),
                    blurRadius: 12,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Tutorial Title with Number
                  Row(
                    children: [
                      Container(
                        width: 40,
                        height: 40,
                        decoration: BoxDecoration(
                          color: AppColors.primary.withValues(alpha: 0.1),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Center(
                          child: Text(
                            '${index + 1}',
                            style: const TextStyle(
                              color: AppColors.primary,
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          tutorials[index].title ?? 'Tutorial',
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                            color: AppColors.primary,
                          ),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Html(
                    data: tutorials[index].html,
                    style: {
                      "body": Style(
                        margin: Margins.zero,
                        padding: HtmlPaddings.zero,
                        fontSize: FontSize(15),
                        color: Colors.grey[700],
                        lineHeight: const LineHeight(1.6),
                      ),
                      "p": Style(
                        margin: Margins.only(bottom: 12),
                      ),
                      "strong": Style(
                        color: AppColors.primary,
                        fontWeight: FontWeight.w600,
                      ),
                      "h1, h2, h3, h4, h5, h6": Style(
                        color: AppColors.primary,
                        fontWeight: FontWeight.w600,
                      ),
                      "ul, ol": Style(
                        margin: Margins.only(left: 16, bottom: 12),
                      ),
                    },
                  ),
                ],
              ),
            ),

          const SizedBox(height: 100), // Space for navigation
        ],
      ),
    );
  }

  Widget _buildNavigationControls() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(20),
          topRight: Radius.circular(20),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withValues(alpha: 0.1),
            blurRadius: 10,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: Row(
        children: [
          // Previous Button
          Expanded(
            child: ElevatedButton.icon(
              onPressed: currentIndex > 0 ? _goToPrevious : null,
              style: ElevatedButton.styleFrom(
                backgroundColor: currentIndex > 0
                    ? AppColors.primary.withValues(alpha: 0.1)
                    : Colors.grey[200],
                foregroundColor: currentIndex > 0
                    ? AppColors.primary
                    : Colors.grey[400],
                elevation: 0,
                padding: const EdgeInsets.symmetric(vertical: 12),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              icon: const Icon(Icons.arrow_back, size: 20),
              label: const Text(
                'Previous',
                style: TextStyle(fontWeight: FontWeight.w600),
              ),
            ),
          ),

          const SizedBox(width: 16),

          // Page Indicator
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            decoration: BoxDecoration(
              color: AppColors.primary.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              '${currentIndex + 1} of ${tutorials.length}',
              style: const TextStyle(
                color: AppColors.primary,
                fontWeight: FontWeight.w600,
                fontSize: 14,
              ),
            ),
          ),

          const SizedBox(width: 16),

          // Next Button
          Expanded(
            child: ElevatedButton.icon(
              onPressed: currentIndex < tutorials.length - 1 ? _goToNext : null,
              style: ElevatedButton.styleFrom(
                backgroundColor: currentIndex < tutorials.length - 1
                    ? AppColors.primary
                    : Colors.grey[200],
                foregroundColor: currentIndex < tutorials.length - 1
                    ? Colors.white
                    : Colors.grey[400],
                elevation: 0,
                padding: const EdgeInsets.symmetric(vertical: 12),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              iconAlignment: IconAlignment.end,
              icon: const Icon(Icons.arrow_forward, size: 20),
              label: const Text(
                'Next',
                style: TextStyle(fontWeight: FontWeight.w600),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLoadingState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 80,
            height: 80,
            decoration: BoxDecoration(
              color: AppColors.primary.withValues(alpha: 0.1),
              shape: BoxShape.circle,
            ),
            child: const Center(
              child: SizedBox(
                width: 40,
                height: 40,
                child: CircularProgressIndicator(
                  strokeWidth: 3,
                  valueColor: AlwaysStoppedAnimation<Color>(AppColors.primary),
                ),
              ),
            ),
          ),
          const SizedBox(height: 24),
          Text(
            'Loading tutorials...',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w500,
              color: Colors.grey[600],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildErrorState() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(40),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 120,
              height: 120,
              decoration: BoxDecoration(
                color: Colors.red[50],
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.video_library_outlined,
                size: 60,
                color: Colors.red[400],
              ),
            ),
            const SizedBox(height: 24),
            const Text(
              'No Tutorials Available',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w600,
                color: Colors.black87,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Unable to load video tutorials. Please check your connection and try again.',
              style: TextStyle(
                fontSize: 14,
                color: Colors.grey[600],
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 24),
            ElevatedButton.icon(
              onPressed: loadVideos,
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primary,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              icon: const Icon(Icons.refresh, size: 20),
              label: const Text(
                'Retry',
                style: TextStyle(fontWeight: FontWeight.w600),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _goToPrevious() {
    if (currentIndex > 0) {
      pageController.previousPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    }
  }

  void _goToNext() {
    if (currentIndex < tutorials.length - 1) {
      pageController.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    }
  }

  @override
  void dispose() {
    // Ensure portrait orientation when leaving the screen
    SystemChrome.setPreferredOrientations([
      DeviceOrientation.portraitUp,
    ]);

    // Remove listener and dispose controllers
    youtubePlayerController?.removeListener(_onPlayerStateChange);
    pageController.dispose();
    youtubePlayerController?.dispose();
    super.dispose();
  }
}

// Modal Bottom Sheet Video Player
class _VideoModalPlayer extends StatefulWidget {
  final String videoUrl;

  const _VideoModalPlayer({required this.videoUrl});

  @override
  State<_VideoModalPlayer> createState() => _VideoModalPlayerState();
}

class _VideoModalPlayerState extends State<_VideoModalPlayer> {
  YoutubePlayerController? modalController;

  @override
  void initState() {
    super.initState();
    final videoId = YoutubePlayer.convertUrlToId(widget.videoUrl);
    if (videoId != null) {
      modalController = YoutubePlayerController(
        initialVideoId: videoId,
        flags: const YoutubePlayerFlags(
          autoPlay: true,
          mute: false,
          enableCaption: true,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: MediaQuery.of(context).size.height * 0.9,
      decoration: const BoxDecoration(
        color: Colors.black,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(20),
          topRight: Radius.circular(20),
        ),
      ),
      child: Column(
        children: [
          // Handle bar
          Container(
            margin: const EdgeInsets.only(top: 12, bottom: 20),
            width: 40,
            height: 4,
            decoration: BoxDecoration(
              color: Colors.grey[300],
              borderRadius: BorderRadius.circular(2),
            ),
          ),

          // Video player
          Expanded(
            child: modalController != null
                ? YoutubePlayer(
              controller: modalController!,
              showVideoProgressIndicator: true,
              progressIndicatorColor: AppColors.primary,
            )
                : const Center(
              child: CircularProgressIndicator(color: AppColors.primary),
            ),
          ),

          // Close button
          Container(
            padding: const EdgeInsets.all(20),
            child: ElevatedButton(
              onPressed: () => Navigator.of(context).pop(),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primary,
                foregroundColor: Colors.white,
                minimumSize: const Size(double.infinity, 50),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: const Text(
                'Close Video',
                style: TextStyle(fontWeight: FontWeight.w600),
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    modalController?.dispose();
    super.dispose();
  }
}

// Full Screen Video Page
class _FullScreenVideoPage extends StatefulWidget {
  final String videoUrl;

  const _FullScreenVideoPage({required this.videoUrl});

  @override
  State<_FullScreenVideoPage> createState() => _FullScreenVideoPageState();
}

class _FullScreenVideoPageState extends State<_FullScreenVideoPage> {
  YoutubePlayerController? fullscreenController;

  @override
  void initState() {
    super.initState();
    // Allow landscape for this page only
    SystemChrome.setPreferredOrientations([
      DeviceOrientation.landscapeLeft,
      DeviceOrientation.landscapeRight,
      DeviceOrientation.portraitUp,
    ]);

    final videoId = YoutubePlayer.convertUrlToId(widget.videoUrl);
    if (videoId != null) {
      fullscreenController = YoutubePlayerController(
        initialVideoId: videoId,
        flags: const YoutubePlayerFlags(
          autoPlay: true,
          mute: false,
          enableCaption: true,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: Stack(
          children: [
            Center(
              child: fullscreenController != null
                  ? YoutubePlayer(
                controller: fullscreenController!,
                showVideoProgressIndicator: true,
                progressIndicatorColor: AppColors.primary,
              )
                  : const CircularProgressIndicator(color: AppColors.primary),
            ),

            // Back button
            Positioned(
              top: 16,
              left: 16,
              child: GestureDetector(
                onTap: () => Navigator.of(context).pop(),
                child: Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.black54,
                    borderRadius: BorderRadius.circular(25),
                  ),
                  child: const Icon(
                    Icons.arrow_back,
                    color: Colors.white,
                    size: 24,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    // Return to portrait when leaving this page
    SystemChrome.setPreferredOrientations([
      DeviceOrientation.portraitUp,
    ]);
    fullscreenController?.dispose();
    super.dispose();
  }
}

// import 'package:flutter/material.dart';
// import 'package:flutter_html/flutter_html.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:peace_radio/feature/course/core/theme/app_color.dart';
// import 'package:peace_radio/feature/course/core/widget/loader.dart';
// import 'package:peace_radio/feature/course/features/support/model/tutorial_model.dart';
// import 'package:peace_radio/feature/course/features/support/repository/support_repository.dart';
// import 'package:peace_radio/feature/course/utils/constant/default.dart';
// import 'package:youtube_player_flutter/youtube_player_flutter.dart';
//
// class TutorialScreen extends ConsumerStatefulWidget {
//   const TutorialScreen({super.key});
//
//   static const String route = '/tutorial-screen';
//
//   @override
//   ConsumerState<TutorialScreen> createState() => _TutorialScreenState();
// }
//
// class _TutorialScreenState extends ConsumerState<TutorialScreen> {
//   List<TutorialModel> tutorials = [];
//   PageController pageController = PageController();
//   YoutubePlayerController? youtubePlayerController;
//
//   int currentIndex = 0;
//
//   void loadPlayer(String url) {
//     youtubePlayerController = YoutubePlayerController(
//       initialVideoId: YoutubePlayer.convertUrlToId(url)!,
//       flags: const YoutubePlayerFlags(autoPlay: false, mute: false),
//     );
//   }
//
//   @override
//   void initState() {
//     loadVideos();
//     super.initState();
//   }
//
//   void loadVideos() async {
//     final result = await ref.watch(supportRepositoryProvider).fetchTutorials();
//     result.when(
//       success: (data) {
//         loadPlayer(data.first.youtubeLink ?? '');
//         setState(() {
//           tutorials = data;
//         });
//       },
//       failure: (error) => null,
//     );
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(),
//       body:
//           tutorials.isEmpty
//               ? const Loader()
//               : SafeArea(
//                 child: Padding(
//                   padding: const EdgeInsets.all(12),
//                   child: Column(
//                     children: [
//                       SizedBox(
//                         height: MediaQuery.sizeOf(context).height * 0.7,
//                         width: MediaQuery.sizeOf(context).width,
//                         child: PageView.builder(
//                           controller: pageController,
//                           onPageChanged: (value) {
//                             setState(() {
//                               currentIndex = value;
//                               loadPlayer(tutorials[value].youtubeLink ?? '');
//                             });
//                           },
//                           itemCount: tutorials.length,
//                           itemBuilder: (context, index) {
//                             return Column(
//                               children: [
//                                 Container(
//                                   width: double.maxFinite,
//                                   padding: const EdgeInsets.symmetric(horizontal: 10,vertical: 5),
//                                   decoration: BoxDecoration(
//                                     borderRadius: BorderRadius.circular(5),
//                                     color: Colors.green.shade100,
//                                   ),
//                                   child: Row(
//                                     children: [
//                                       Text(
//                                         "${index+1}. ",
//                                         style: const TextStyle(
//                                           fontSize: 18,
//                                           fontWeight: FontWeight.bold,
//                                         ),
//                                       ),
//                                       Expanded(
//                                         child: Text(
//                                           "${tutorials[index].title}",
//                                           style: const TextStyle(
//                                             fontSize: 18,
//                                             fontWeight: FontWeight.bold,
//                                           ),
//                                         ),
//                                       ),
//                                     ],
//                                   ),
//                                 ),
//                                 const SizedBox(height: 10),
//                                 Expanded(
//                                   child: Container(
//                                     decoration: BoxDecoration(
//                                       borderRadius: Default.borderRadius12,
//                                     ),
//                                     child:
//                                         youtubePlayerController != null
//                                             ? YoutubePlayer(
//                                               showVideoProgressIndicator: true,
//                                               controller:
//                                                   youtubePlayerController!,
//                                               progressIndicatorColor:
//                                                   AppColors.primary,
//                                             )
//                                             : const Loader(),
//                                   ),
//                                 ),
//                                 const SizedBox(height: 15),
//                                 Html(
//                                   data: tutorials[index].html,
//                                   style: {
//                                     "body": Style(fontSize: FontSize(15)),
//                                   },
//                                 ),
//                               ],
//                             );
//                           },
//                         ),
//                       ),
//                       const SizedBox(height: 20),
//                       Row(
//                         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                         children: [
//                           IconButton(
//                             onPressed:
//                                 currentIndex > 0
//                                     ? () {
//                                       pageController.previousPage(
//                                         duration: const Duration(
//                                           milliseconds: 600,
//                                         ),
//                                         curve: Curves.easeInOut,
//                                       );
//                                       setState(() {
//                                         currentIndex--;
//                                         loadPlayer(
//                                           tutorials[currentIndex].youtubeLink ??
//                                               '',
//                                         );
//                                       });
//                                     }
//                                     : null,
//                             icon: const Icon(Icons.arrow_back),
//                           ),
//                           Text('${currentIndex + 1}/${tutorials.length}'),
//                           IconButton(
//                             onPressed:
//                                 currentIndex < tutorials.length - 1
//                                     ? () {
//                                       pageController.nextPage(
//                                         duration: const Duration(
//                                           milliseconds: 600,
//                                         ),
//                                         curve: Curves.easeInOut,
//                                       );
//                                       setState(() {
//                                         currentIndex++;
//                                         loadPlayer(
//                                           tutorials[currentIndex].youtubeLink ?? '',
//                                         );
//                                       });
//                                     }
//                                     : null,
//                             icon: const Icon(Icons.arrow_forward),
//                           ),
//                         ],
//                       ),
//                     ],
//                   ),
//                 ),
//               ),
//     );
//   }
//
//   @override
//   void dispose() {
//     pageController.dispose();
//     youtubePlayerController?.dispose();
//     super.dispose();
//   }
// }
