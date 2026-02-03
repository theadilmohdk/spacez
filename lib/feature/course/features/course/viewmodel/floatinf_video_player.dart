import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:youtube_player_flutter/youtube_player_flutter.dart';

// Provider to manage floating video state
final floatingVideoProvider = StateNotifierProvider<FloatingVideoNotifier, FloatingVideoState>((ref) {
  return FloatingVideoNotifier();
});

class FloatingVideoState {
  final bool isVisible;
  final bool isMinimized;
  final YoutubePlayerController? controller;
  final String? videoUrl;
  final Offset position;

  const FloatingVideoState({
    this.isVisible = false,
    this.isMinimized = false,
    this.controller,
    this.videoUrl,
    this.position = const Offset(20, 100),
  });

  FloatingVideoState copyWith({
    bool? isVisible,
    bool? isMinimized,
    YoutubePlayerController? controller,
    String? videoUrl,
    Offset? position,
  }) {
    return FloatingVideoState(
      isVisible: isVisible ?? this.isVisible,
      isMinimized: isMinimized ?? this.isMinimized,
      controller: controller ?? this.controller,
      videoUrl: videoUrl ?? this.videoUrl,
      position: position ?? this.position,
    );
  }
}

class FloatingVideoNotifier extends StateNotifier<FloatingVideoState> {
  FloatingVideoNotifier() : super(const FloatingVideoState());

  void showFloatingVideo(String videoUrl) {
    final videoId = YoutubePlayer.convertUrlToId(videoUrl);
    if (videoId != null) {
      final controller = YoutubePlayerController(
        initialVideoId: videoId,
        flags: const YoutubePlayerFlags(
          autoPlay: true,
          mute: false,
          enableCaption: false,
        ),
      );

      state = state.copyWith(
        isVisible: true,
        isMinimized: false,
        controller: controller,
        videoUrl: videoUrl,
      );
    }
  }

  void hideFloatingVideo() {
    state.controller?.dispose();
    state = const FloatingVideoState();
  }

  void minimizeVideo() {
    state = state.copyWith(isMinimized: true);
  }

  void maximizeVideo() {
    state = state.copyWith(isMinimized: false);
  }

  void updatePosition(Offset newPosition) {
    state = state.copyWith(position: newPosition);
  }

  void togglePlayPause() {
    final controller = state.controller;
    if (controller != null) {
      if (controller.value.isPlaying) {
        controller.pause();
      } else {
        controller.play();
      }
    }
  }
}