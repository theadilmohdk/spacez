import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:peace_radio/feature/course/core/provider/audi_play_provider.dart';
import 'package:peace_radio/feature/course/core/provider/audio_state.dart';
import 'package:peace_radio/feature/course/core/theme/app_color.dart';
import 'package:peace_radio/feature/course/features/playlist/model/class_playlist_model.dart';
import 'package:peace_radio/feature/course/features/playlist/model/current_play_model.dart';
import 'package:peace_radio/feature/course/features/playlist/viewmodel/current_audio_notifier.dart';
import 'package:peace_radio/feature/course/utils/helper/duration_formatter.dart';

class AudioPlayingScreen extends ConsumerStatefulWidget {
  final int index;
  final String module;
  final String scholar;
  final String description;
  final String thumbnail;
  final List<Module> modules;

  const AudioPlayingScreen({
    super.key,
    required this.index,
    required this.module,
    required this.scholar,
    required this.description,
    required this.thumbnail,
    required this.modules,
  });

  @override
  ConsumerState<AudioPlayingScreen> createState() => _AudioPlayingScreenState();
}

class _AudioPlayingScreenState extends ConsumerState<AudioPlayingScreen> {
  int currentIndex = 0;
  List<Module> modules = [];
  bool isNextTrackLoading = false;


  @override
  void initState() {

    currentIndex = widget.index;
    modules = widget.modules;

    WidgetsBinding.instance.addPostFrameCallback((_) async {
      _setupAutoPlay();
      await _playCurrentAudio();
    });
    super.initState();
  }

  void _setupAutoPlay() {
    final audioController = ref.read(audioPlayerProvider.notifier);

    audioController.setOnTrackCompleted(() {
      _playNextTrack();
    });
  }

  void _playNextTrack() {
    if (isNextTrackLoading) return;
    isNextTrackLoading = true;
    if (currentIndex < modules.length - 1) {
      setState(() {
        currentIndex++;
      });
      _playCurrentAudio().then((_){
        isNextTrackLoading = false;
      });
    } else {
      final audioController = ref.read(audioPlayerProvider.notifier);
      audioController.stop();
      isNextTrackLoading = false;
    }
  }

  Future<void> _playCurrentAudio() async {
    final audioController = ref.read(audioPlayerProvider.notifier);
    await audioController.stop();
    await Future.delayed(const Duration(milliseconds: 300));

    final audioUrl = modules[currentIndex].reference?.classAudioUrl;

    if(audioUrl != null && audioUrl != false){
      await audioController.playAudio(audioUrl, modules[currentIndex].className??'');
      ref.read(currentAudioNotifierProvider.notifier).playAudio(
        CurrentPlayModel(
          module: widget.module,
          referenceId: modules[currentIndex].reference?.referenceId??1,
          classNo: modules[currentIndex].moduleNo??1,
          title: modules[currentIndex].className??'',
          author: widget.scholar,
          thumbnail: widget.thumbnail,
          description: widget.description,
          audioUrl: audioUrl,
        )
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final audioController = ref.read(audioPlayerProvider.notifier);

    return Scaffold(
      backgroundColor: Colors.green.shade50,
      appBar: AppBar(
        title: const Text('Now Playing'),
        backgroundColor: Colors.green.shade50,
        elevation: 0,
        // actions: [
        //   IconButton(
        //     onPressed: () {
        //       shareRadio(
        //         title: "${widget.module} - ${modules[currentIndex].className}",
        //         description: widget.description,
        //         courseId: modules[currentIndex].coursesMasterId.toString()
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
                  "${widget.module} Class-${modules[currentIndex].moduleNo}",
                  style: TextTheme.of(context).titleLarge,
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 30),
                Expanded(
                  child: Container(
                    // height: MediaQuery.sizeOf(context).width * 0.5,
                    // width: MediaQuery.sizeOf(context).width * 0.5,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      image: DecorationImage(
                        fit: BoxFit.fitHeight,
                        image: NetworkImage(widget.thumbnail),
                      ),
                    ),
                  ),
                ),
                Text(
                  '${modules[currentIndex].className}',
                  style: TextTheme.of(context).titleLarge,
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 5),
                Text(
                  widget.scholar,
                  style: TextTheme.of(context).titleMedium,
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 40),
                if (modules[currentIndex].reference?.classAudioUrl == false)
                  const Text(
                    'No Audio Available',
                    style: TextStyle(fontSize: 18, color: Colors.red),
                  ),
                if (modules[currentIndex].reference?.classAudioUrl !=
                    false) ...[
                  Consumer(
                    builder: (context, ref, child) {
                      final audioState = ref.watch(audioPlayerProvider);
                      return Slider(
                        min: 0.0,
                        max: audioState.duration.inMilliseconds.toDouble(),
                        value: audioState.position.inMilliseconds.toDouble(),
                        onChanged: (value) {
                          audioController.seekTo(
                            Duration(milliseconds: value.toInt()),
                          );
                        },
                      );
                    },
                  ),
                  Consumer(
                    builder: (context, ref, child) {
                      final audioState = ref.watch(audioPlayerProvider);
                      return Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(formatDuration(audioState.position)),
                          Text(formatDuration(audioController.duration)),
                        ],
                      );
                    },
                  ),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      // seek 5 second back
                      IconButton(
                        onPressed: () {
                          audioController.seekBackward();
                        },
                        icon: const Icon(Icons.replay_5, size: 30),
                      ),
                      // play previous
                      IconButton(
                        onPressed: () {
                          if (currentIndex > 0) {
                            setState(() => currentIndex--);
                            _playCurrentAudio();
                          }
                        },
                        icon: const Icon(Icons.skip_previous, size: 30),
                      ),
                      // play
                      Consumer(
                        builder: (context, ref, child) {
                          final audioState = ref.watch(audioPlayerProvider);
                          return IconButton(
                            onPressed: () {
                              if (audioState.state == AudioPlayerState.playing) {
                                audioController.pause();
                              } else if (audioState.state == AudioPlayerState.paused) {
                                audioController.resume();
                              } else {
                                print(modules[currentIndex].reference?.classAudioUrl);
                                if (modules[currentIndex].reference?.classAudioUrl != null) {
                                  audioController.playAudio(
                                    modules[currentIndex].reference?.classAudioUrl ?? '',
                                    modules[currentIndex].className ?? '',
                                  );
                                  ref.read(currentAudioNotifierProvider.notifier,)
                                      .playAudio(CurrentPlayModel(
                                          referenceId: modules[currentIndex].reference?.referenceId ?? 1,
                                          module: widget.module,
                                          classNo: modules[currentIndex].moduleNo ?? 1,
                                          title: modules[currentIndex].className ?? '',
                                          author: widget.scholar,
                                          thumbnail: widget.thumbnail,
                                          description: widget.description,
                                          audioUrl: modules[currentIndex].reference?.classAudioUrl ?? '',
                                        ),
                                      );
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
                          );
                        },
                      ),

                      // play next
                      IconButton(
                        onPressed: () {
                          if (currentIndex < modules.length - 1) {
                            setState(() => currentIndex++);
                            _playCurrentAudio();
                          }
                        },
                        icon: const Icon(Icons.skip_next, size: 30),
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

  // void updatePlaylistHistory() async {
  //   final repo = PlaylistRepository(DioClient());
  //   await repo.saveMemberPlaylist(
  //     modules[currentIndex].reference?.referenceId ?? 1,
  //     _lastPosition,
  //   );
  // }

  @override
  void dispose() {
    super.dispose();
  }
}
