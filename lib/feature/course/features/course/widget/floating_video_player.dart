import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:peace_radio/feature/course/features/course/viewmodel/floatinf_video_player.dart';
import 'package:youtube_player_flutter/youtube_player_flutter.dart';

class FloatingVideoOverlay extends ConsumerStatefulWidget {
  const FloatingVideoOverlay({super.key});

  @override
  ConsumerState<FloatingVideoOverlay> createState() => _FloatingVideoOverlayState();
}

class _FloatingVideoOverlayState extends ConsumerState<FloatingVideoOverlay> {
  @override
  Widget build(BuildContext context) {
    final floatingVideoState = ref.watch(floatingVideoProvider);

    if (!floatingVideoState.isVisible || floatingVideoState.controller == null) {
      return const SizedBox.shrink();
    }

    return Positioned(
      left: floatingVideoState.position.dx,
      top: floatingVideoState.position.dy,
      child: Draggable(
        feedback: _buildVideoPlayer(floatingVideoState, isDragging: true),
        childWhenDragging: Container(),
        onDragEnd: (details) {
          ref.read(floatingVideoProvider.notifier).updatePosition(details.offset);
        },
        child: _buildVideoPlayer(floatingVideoState),
      ),
    );
  }

  Widget _buildVideoPlayer(FloatingVideoState state, {bool isDragging = false}) {
    final size = state.isMinimized
        ? const Size(160, 90)  // Minimized size
        : const Size(320, 180); // Normal floating size

    return Material(
      elevation: isDragging ? 8 : 6,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        width: size.width,
        height: size.height,
        decoration: BoxDecoration(
          color: Colors.black,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Stack(
          children: [
            // Video Player
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: YoutubePlayer(
                controller: state.controller!,
                showVideoProgressIndicator: !state.isMinimized,
                progressIndicatorColor: Colors.amber,
                progressColors: const ProgressBarColors(
                  playedColor: Colors.amber,
                  handleColor: Colors.amberAccent,
                ),
              ),
            ),

            // Controls overlay
            if (state.isMinimized)
              _buildMinimizedControls(state)
            else
              _buildNormalControls(state),
          ],
        ),
      ),
    );
  }

  Widget _buildMinimizedControls(FloatingVideoState state) {
    return Positioned.fill(
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Colors.transparent,
              Colors.black.withValues(alpha: 0.7),
            ],
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            IconButton(
              onPressed: () {
                ref.read(floatingVideoProvider.notifier).togglePlayPause();
              },
              icon: Icon(
                state.controller!.value.isPlaying ? Icons.pause : Icons.play_arrow,
                color: Colors.white,
                size: 20,
              ),
            ),
            IconButton(
              onPressed: () {
                ref.read(floatingVideoProvider.notifier).maximizeVideo();
              },
              icon: const Icon(
                Icons.fullscreen,
                color: Colors.white,
                size: 20,
              ),
            ),
            IconButton(
              onPressed: () {
                ref.read(floatingVideoProvider.notifier).hideFloatingVideo();
              },
              icon: const Icon(
                Icons.close,
                color: Colors.white,
                size: 20,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildNormalControls(FloatingVideoState state) {
    return Positioned(
      top: 8,
      right: 8,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          IconButton(
            onPressed: () {
              ref.read(floatingVideoProvider.notifier).minimizeVideo();
            },
            icon: const Icon(
              Icons.minimize,
              color: Colors.white,
              size: 20,
            ),
          ),
          IconButton(
            onPressed: () {
              ref.read(floatingVideoProvider.notifier).hideFloatingVideo();
            },
            icon: const Icon(
              Icons.close,
              color: Colors.white,
              size: 20,
            ),
          ),
        ],
      ),
    );
  }
}
