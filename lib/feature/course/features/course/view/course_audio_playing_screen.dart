import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:peace_radio/feature/course/core/provider/audi_play_provider.dart';
import 'package:peace_radio/feature/course/core/provider/audio_state.dart';
import 'package:peace_radio/feature/course/core/theme/app_color.dart';
import 'package:peace_radio/feature/course/utils/helper/duration_formatter.dart';

class CourseAudioPlayingScreen extends ConsumerStatefulWidget {
  final String className;
  final String moduleName;
  final dynamic image;
  final String? desc;
  final dynamic audio;
  final String? scholar;
  final int moduleId;
  final int classNo;

  const CourseAudioPlayingScreen({
    super.key,
    required this.className,
    this.desc,
    required this.moduleId,
    required this.moduleName,
    required this.classNo,
    required this.image,
    required this.audio,
    this.scholar,
  });

  @override
  ConsumerState<CourseAudioPlayingScreen> createState() =>
      _CourseAudioPlayingScreenState();
}

class _CourseAudioPlayingScreenState
    extends ConsumerState<CourseAudioPlayingScreen> {
  @override
  Widget build(BuildContext context) {
    final audioState = ref.watch(audioPlayerProvider);
    final audioController = ref.read(audioPlayerProvider.notifier);
    return Scaffold(
      backgroundColor: Colors.green.shade50,
      appBar: AppBar(
        backgroundColor: Colors.green.shade50,
        title: const Text('Now Playing'),
        elevation: 0,
        // actions: [
        //   IconButton(
        //     onPressed: () {
        //       shareRadio(
        //         title: widget.moduleName,
        //         description: widget.desc ?? '',
        //         courseId: widget.moduleId.toString(),
        //       );
        //     },
        //     icon: Icon(Icons.adaptive.share),
        //   ),
        //   const SizedBox(width: 10),
        // ],
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(12.0),
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SizedBox(height: MediaQuery.sizeOf(context).height * 0.05),
                Text(
                  "${widget.moduleName} Class-${widget.classNo}",
                  style: TextTheme.of(context).titleLarge,
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 20),

                Expanded(
                  child: Container(
                    // height: MediaQuery.sizeOf(context).width * 0.5,
                    // width: MediaQuery.sizeOf(context).width * 0.5,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      image:
                          widget.image != null && widget.image != false
                              ? DecorationImage(
                                fit: BoxFit.fitHeight,
                                image: NetworkImage(widget.image),
                              )
                              : null,
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  widget.className,
                  style: TextTheme.of(context).titleLarge,
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 5),
                Text(
                  widget.scholar ?? '',
                  style: TextTheme.of(context).titleMedium,
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 40),
                if (widget.audio == null || widget.audio == false)
                  const Text(
                    'No Audio Available',
                    style: TextStyle(fontSize: 18, color: Colors.red),
                  ),
                if (widget.audio != null && widget.audio != false) ...[
                  Slider(
                    min: 0.0,
                    max: audioState.duration.inMilliseconds.toDouble(),
                    value: audioState.position.inMilliseconds.toDouble(),
                    onChanged: (value) {
                      audioController.seekTo(
                        Duration(milliseconds: value.toInt()),
                      );
                    },
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(formatDuration(audioState.position)),
                      Text(formatDuration(audioController.duration)),
                    ],
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      const SizedBox(width: 10,),
                      // seek 5 second back
                      IconButton(
                        onPressed: () {
                          audioController.seekBackward();
                        },
                        icon: const Icon(Icons.replay_5, size: 30),
                      ),
                      // play
                      IconButton(
                        onPressed: () {
                          if (audioState.state == AudioPlayerState.playing) {
                            audioController.pause();
                          } else if (audioState.state ==
                              AudioPlayerState.paused) {
                            audioController.resume();
                          } else {
                            if (widget.audio != null && widget.audio != false) {
                              audioController.playAudio(
                                widget.audio ?? '',
                                widget.moduleName,
                              );
                              // ref
                              //     .read(currentAudioNotifierProvider.notifier)
                              //     .playAudio(
                              //       CurrentPlayModel(
                              //         referenceId:
                              //             modules[currentIndex]
                              //                 .reference
                              //                 ?.referenceId ??
                              //             1,
                              //         module: widget.module,
                              //         classNo:
                              //             modules[currentIndex].moduleNo ?? 1,
                              //         title:
                              //             modules[currentIndex].className ?? '',
                              //         author: widget.scholar,
                              //         thumbnail: widget.thumbnail,
                              //         description: widget.description,
                              //         audioUrl:
                              //             modules[currentIndex]
                              //                 .reference
                              //                 ?.classAudioUrl ??
                              //             '',
                              //       ),
                              //     );
                            }
                          }
                        },
                        icon: Icon(
                          audioState.state == AudioPlayerState.playing
                              ? Icons.pause_circle_outline
                              : Icons.play_circle_outline,
                          size: 50,
                          color: AppColors.primary,
                        ),
                      ),
                      // play next
                      IconButton(
                        onPressed: () {
                          audioController.seekForward();
                        },
                        icon: const Icon(Icons.forward_5, size: 30),
                      ),
                      // speed
                      PopupMenuButton<double>(
                        icon: const Icon(Icons.speed, size: 30),
                        onSelected: (value) {
                          audioController.setSpeed(value);
                        },
                        itemBuilder:
                            (context) => [
                              _buildMenuItem(0.5),
                              _buildMenuItem(1.0),
                              _buildMenuItem(1.5),
                              _buildMenuItem(2.0),
                            ],
                      ),
                    ],
                  ),
                ],
                SizedBox(height: MediaQuery.sizeOf(context).height * 0.05),
              ],
            ),
          ),
        ),
      ),
    );
  }

  PopupMenuItem<double> _buildMenuItem(double speed) {
    return PopupMenuItem(
      value: speed,
      child: Text('${speed}x', style: const TextStyle(fontSize: 16)),
    );
  }
}
