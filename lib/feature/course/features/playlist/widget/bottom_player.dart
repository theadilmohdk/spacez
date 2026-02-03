import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:peace_radio/feature/course/core/provider/audi_play_provider.dart';
import 'package:peace_radio/feature/course/core/provider/audio_state.dart';
import 'package:peace_radio/feature/course/core/theme/app_color.dart';
import 'package:peace_radio/feature/course/core/widget/loader.dart';
import 'package:peace_radio/feature/course/features/playlist/model/class_playlist_model.dart';
import 'package:peace_radio/feature/course/features/playlist/model/current_play_model.dart';
import 'package:peace_radio/feature/course/features/playlist/view/audio_playing_screen.dart';
import 'package:peace_radio/feature/course/features/playlist/viewmodel/current_audio_notifier.dart';
import 'package:peace_radio/feature/course/features/playlist/viewmodel/playlist_provider.dart';

class BottomPlayer extends ConsumerWidget {
  const BottomPlayer({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {

    final audioState = ref.watch(audioPlayerProvider);
    final audioController = ref.read(audioPlayerProvider.notifier);
    final currentAudio = ref.watch(currentAudioNotifierProvider);

    // if (currentAudio != null && audioState.state == AudioPlayerState.playing) {
    if ((audioState.state == AudioPlayerState.playing || audioState.state == AudioPlayerState.paused) && currentAudio != null) {
      return InkWell(
        onTap: () {
          Navigator.push(context, MaterialPageRoute(
            builder: (context) => AudioPlayingScreen(
              modules: [
                Module(
                  moduleId: 1,
                  className: currentAudio.title,
                  coursesMasterId: 1,
                  moduleNo: currentAudio.classNo,
                  moduleType: 'A',
                  reference: Reference(
                    moduleId: '1',
                    classAudioUrl: audioState.currentUrl,
                    classYoutubeLink: '',
                    coursesMasterId: 1,
                    referenceId: currentAudio.referenceId
                  )
                )
              ],
              index: 0,
              module: currentAudio.module,
              scholar: currentAudio.author,
              description: currentAudio.description,
              thumbnail: currentAudio.thumbnail,
            ),
          ));
        },
        child: Container(
          width: MediaQuery.sizeOf(context).width,
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(3),
            color: AppColors.primary,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                children: [
                  Container(
                    height: 40,
                    width: 40,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(5),
                      image: DecorationImage(
                        image: NetworkImage(currentAudio.thumbnail),
                      ),
                    ),
                  ),
                  const SizedBox(width: 20),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          "${currentAudio.module} class-${currentAudio.classNo}",
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 16,
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                        Text(
                          currentAudio.title,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  IconButton(
                    onPressed: () {
                      audioController.seekBackward();
                    },
                    icon: const Icon(Icons.replay_5, color: Colors.white),
                  ),
                  IconButton(
                    onPressed: () {
                      if (audioState.state == AudioPlayerState.playing) {
                        audioController.pause();
                      } else {
                        audioController.resume();
                      }
                    },
                    icon: Icon(
                      audioState.state == AudioPlayerState.playing
                          ? Icons.pause_circle_outline
                          : Icons.play_circle_outline,
                      color: Colors.white,
                      size: 30,
                    ),
                  ),
                  IconButton(
                    onPressed: () {
                      audioController.seekForward();
                    },
                    icon: const Icon(Icons.forward_5, color: Colors.white),
                  ),
                ],
              ),
              SizedBox(
                width: MediaQuery.sizeOf(context).width,
                height: 3,
                child: Stack(
                  children: [
                    Container(
                      width: MediaQuery.sizeOf(context).width,
                      height: 3,
                      color: Colors.grey.shade50,
                    ),
                    AnimatedContainer(
                      duration: const Duration(milliseconds: 200),
                      width: audioController.duration.inSeconds > 0
                          ? (audioState.position.inSeconds / audioController.duration.inSeconds) * MediaQuery.sizeOf(context).width
                          : 0,
                      height: 3,
                      color: Colors.amberAccent,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      );
    } else {
      return Consumer(
        builder: (context, ref, child) {
          final last = ref.watch(lastPlayedCourseProvider);
          return last.when(
            data: (data) {
              return InkWell(
                onTap: () {
                  final reference = data.reference;
                  Navigator.push(context, MaterialPageRoute(
                    builder: (context) => AudioPlayingScreen(
                      modules: [
                        Module(
                          moduleId: data.moduleId,
                          moduleNo: data.reference?.module?.moduleNo ?? 1,
                          moduleType: reference?.module?.master?.type,
                          className: reference?.module?.className,
                          coursesMasterId: reference?.module?.coursesMasterId,
                          reference: Reference(
                            referenceId: reference?.id,
                            coursesMasterId: reference?.module?.coursesMasterId,
                            moduleId: reference?.moduleId,
                            classAudioUrl: reference?.classAudioUrl,
                            classYoutubeLink: null,
                          ),
                        )
                      ],
                      index: 0,
                      module: data.reference?.module?.master?.courseName ??'',
                      scholar: '',
                      description: '',
                      thumbnail: data.reference?.module?.master?.imageUrl ?? '',
                    ),
                  ));
                },
                child: Container(
                  width: MediaQuery.sizeOf(context).width,
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(3),
                    color: AppColors.primary,
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Row(
                        children: [
                          Container(
                            height: 40,
                            width: 40,
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(5),
                              image: DecorationImage(
                                image: NetworkImage(
                                  '${data.reference?.module?.master?.imageUrl}',
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(width: 20),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text(
                                  "${data.reference?.module?.master?.courseName} Class-${data.reference?.module?.moduleNo.toString()}",
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 16,
                                  ),
                                  overflow: TextOverflow.ellipsis,
                                ),
                                Text(
                                  "${data.reference?.module?.className}",
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                  ),
                                  overflow: TextOverflow.ellipsis,
                                ),

                              ],
                            ),
                          ),
                        ],
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          IconButton(
                            onPressed: () {
                              audioController.seekBackward();
                            },
                            icon: const Icon(Icons.replay_5, color: Colors.white),
                          ),
                          IconButton(
                            onPressed: () async {

                              await audioController.playAudio(
                                data.reference?.classAudioUrl ?? "",
                                "class Name",
                              );
                              audioController.seekTo(Duration(seconds: int.parse(data.time??'')));
                              ref.read(currentAudioNotifierProvider.notifier).playAudio(
                                  CurrentPlayModel(
                                    referenceId: data.reference?.id ?? 1,
                                    module: data.reference?.module?.master?.courseName ?? '',
                                    classNo: data.reference?.module?.moduleNo ?? 1,
                                    title: data.reference?.module?.className ?? '',
                                    author: "",
                                    thumbnail: data.reference?.module?.master?.imageUrl ?? '',
                                    description: '',
                                    audioUrl: data.reference?.classAudioUrl ?? "",
                                  )
                              );
                              // if (audioState.state == AudioPlayerState.playing) {
                              //   audioController.pause();
                              // }
                              // else if (audioState.state == AudioPlayerState.paused) {
                              //   audioController.resume();
                              // }
                              // else {
                              //   await audioController.playAudio(
                              //     data.reference?.classAudioUrl ?? "",
                              //     "class Name",
                              //   );
                              // }
                            },
                            icon: Icon(
                              audioState.state == AudioPlayerState.playing
                                  ? Icons.pause_circle_outline
                                  : Icons.play_circle_outline,
                              color: Colors.white,
                              size: 30,
                            ),
                          ),
                          IconButton(
                            onPressed: () {
                              audioController.seekForward();
                            },
                            icon: const Icon(
                              Icons.forward_5,
                              color: Colors.white,
                            ),
                          ),
                        ],
                      ),
                      SizedBox(
                        width: MediaQuery.sizeOf(context).width,
                        height: 3,
                        child: Stack(
                          children: [
                            Container(
                              width: MediaQuery.sizeOf(context).width,
                              height: 3,
                              color: Colors.grey.shade50,
                            ),
                            AnimatedContainer(
                              duration: const Duration(milliseconds: 200),
                              width: audioController.duration.inSeconds > 0
                                  ? (audioState.position.inSeconds / audioController.duration.inSeconds) * MediaQuery.sizeOf(context).width
                                  : 0,
                              height: 3,
                              color: Colors.amberAccent,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
            error: (error, stackTrace) =>  const SizedBox.shrink(),
            loading: () => const Loader(),
          );
        },
      );
    }
  }
}
