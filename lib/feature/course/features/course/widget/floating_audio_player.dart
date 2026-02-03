// import 'package:flutter/cupertino.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:peace_radio/feature/course/core/provider/audi_play_provider.dart';
// import 'package:peace_radio/feature/course/core/provider/audio_state.dart';
// import 'package:peace_radio/feature/course/core/theme/app_color.dart';
// import 'package:peace_radio/feature/course/utils/helper/duration_formatter.dart';
// class FloatingAudioPlayer extends ConsumerWidget {
//   const FloatingAudioPlayer({super.key});

//   @override
//   Widget build(BuildContext context, WidgetRef ref) {
//     final audioState = ref.watch(audioPlayerProvider);
//     final module = ref.watch(moduleAudioPlayState);
//     final audioController = ref.read(audioPlayerProvider.notifier);

//     if (audioState.state == AudioPlayerState.stopped || audioState.currentUrl == '') {
//       return const SizedBox.shrink();
//     }

//     if(module['class_name'] == 'Class Name'){
//       return const SizedBox.shrink();
//     }

//     return Positioned(
//       bottom: MediaQuery.of(context).viewInsets.bottom+30,
//       right: 10,
//       left: 10,
//       child: GestureDetector(
//         onTap: () {
//           showModalBottomSheet(
//             backgroundColor: Colors.white,
//             context: context,
//             builder: (context) => const _BottomSheet()
//           );
//         },
//         child: Container(
//           decoration: BoxDecoration(
//             color: AppColors.primary,
//             borderRadius: BorderRadius.circular(16),
//             boxShadow: [
//               BoxShadow(
//                 color: Colors.black.withValues(alpha: 0.1),
//                 blurRadius: 10,
//                 spreadRadius: 1,
//               ),
//             ],
//           ),
//           width: MediaQuery.of(context).size.width * 0.85,
//           padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
//           child: Row(
//             mainAxisSize: MainAxisSize.min,
//             children: [
//               // Play/pause button
//               IconButton(
//                 padding: EdgeInsets.zero,
//                 iconSize: 36,
//                 onPressed: () {
//                   if (audioState.state == AudioPlayerState.playing) {
//                     audioController.pause();
//                   } else if (audioState.state == AudioPlayerState.paused) {
//                     audioController.resume();
//                   }
//                 },
//                 icon: Icon(
//                   audioState.state == AudioPlayerState.playing
//                       ? CupertinoIcons.pause_circle_fill
//                       : CupertinoIcons.play_circle_fill,
//                   color: Colors.white,
//                 ),
//               ),
//               const SizedBox(width: 8),
//               // Title and progress
//               Expanded(
//                 child: Column(
//                   mainAxisSize: MainAxisSize.min,
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Text(
//                       "${module['class_no']}",
//                       maxLines: 1,
//                       overflow: TextOverflow.ellipsis,
//                       style: const TextStyle(
//                         fontWeight: FontWeight.bold,
//                         fontSize: 14,
//                         color: AppColors.onPrimary
//                       ),
//                     ),
//                     const SizedBox(height: 4),
//                     LinearProgressIndicator(
//                       value: audioState.duration.inMilliseconds > 0
//                           ? audioState.position.inMilliseconds / audioState.duration.inMilliseconds
//                           : 0.0,
//                       backgroundColor: Colors.grey.shade300,
//                       valueColor: const AlwaysStoppedAnimation<Color>(AppColors.secondaryAccent),
//                     ),
//                     const SizedBox(height: 4),
//                     Text(
//                       "${formatDuration(audioState.position)} / ${formatDuration(audioState.duration)}",
//                       style: const TextStyle(
//                         fontSize: 11,
//                         color: AppColors.onPrimary,
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//               // Close button
//               IconButton(
//                 padding: EdgeInsets.zero,
//                 iconSize: 24,
//                 onPressed: () {
//                   audioController.stop();
//                 },
//                 icon: const Icon(Icons.close, color: Colors.white),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }

// class _BottomSheet extends ConsumerWidget {
//   const _BottomSheet();

//   @override
//   Widget build(BuildContext context, WidgetRef ref) {
//     final audioState = ref.watch(audioPlayerProvider);
//     final module = ref.watch(moduleAudioPlayState);
//     final audioController = ref.read(audioPlayerProvider.notifier);
//     return SafeArea(
//       child: Padding(
//         padding: const EdgeInsets.all(18.0),
//         child: Column(
//           mainAxisSize: MainAxisSize.min,
//           children: [
//             Text(
//               '${module['class_no']}',
//               style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
//               textAlign: TextAlign.center,
//             ),
//             Text(
//               '${module['class_name']}',
//               style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
//               textAlign: TextAlign.center,
//             ),
//             Slider(
//               min: 0.0,
//               max: audioState.duration.inMilliseconds.toDouble(),
//               value: audioState.position.inMilliseconds.toDouble(),
//               onChanged: (value) {
//                 audioController.seekTo(Duration(milliseconds: value.toInt()));
//               },
//             ),
//             Row(
//               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//               children: [
//                 Text(formatDuration(audioState.position)),
//                 Text(formatDuration(audioState.duration)),
//               ],
//             ),
//             Row(
//               mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//               children: [
//                 PopupMenuButton<double>(
//                   icon: const Icon(Icons.speed),
//                   onSelected: (value) {
//                     audioController.setSpeed(value);
//                   },
//                   itemBuilder: (context) => [
//                     _buildMenuItem(0.5),
//                     _buildMenuItem(1.0),
//                     _buildMenuItem(1.5),
//                     _buildMenuItem(2.0),
//                   ],
//                 ),
//                 IconButton(
//                   icon: const Icon(Icons.replay_5, size: 32),
//                   onPressed: () {
//                     audioController.seekBackward();
//                   },
//                 ),
//                 IconButton(
//                   iconSize: 56,
//                   onPressed: () {
//                     if (audioState.state == AudioPlayerState.playing) {
//                       audioController.pause();
//                     } else if (audioState.state == AudioPlayerState.paused) {
//                       audioController.resume();
//                     }
//                   },
//                   icon: Icon(
//                     audioState.state == AudioPlayerState.playing
//                         ? CupertinoIcons.pause_circle_fill
//                         : CupertinoIcons.play_circle_fill,
//                     color: AppColors.secondaryAccent,
//                   ),
//                 ),
//                 IconButton(
//                   icon: const Icon(Icons.forward_5, size: 32),
//                   onPressed: () {
//                     audioController.seekForward();
//                   },
//                 ),
//                 IconButton(
//                   onPressed: null,
//                   icon: Icon(Icons.adaptive.share,size: 20,),
//                 ),
//               ],
//             )
//           ],
//         ),
//       ),
//     );
//   }

//   PopupMenuItem<double> _buildMenuItem(double speed) {
//     return PopupMenuItem(
//       value: speed,
//       child: Text('${speed}x', style: const TextStyle(fontSize: 16),),
//     );
//   }
// }



// class ModuleLayout extends StatelessWidget {
//   final Widget child;
//   const ModuleLayout({super.key, required this.child});


//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: Stack(
//         children: [
//           child, // Your main content
//           const FloatingAudioPlayer()
//         ],
//       ),
//     );
//   }
// }

// final moduleAudioPlayState = StateProvider<Map<String,dynamic>>((ref) => {
//     'class_no' : 'Class', 'class_name' : 'Class Name', 'course_id' :''
// });

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:peace_radio/feature/course/core/provider/audi_play_provider.dart';
import 'package:peace_radio/feature/course/core/provider/audio_state.dart';
import 'package:peace_radio/feature/course/core/theme/app_color.dart';
import 'package:peace_radio/feature/course/utils/helper/duration_formatter.dart';
import 'package:share_plus/share_plus.dart';

class FloatingAudioPlayer extends ConsumerWidget {
  const FloatingAudioPlayer({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final audioState = ref.watch(audioPlayerProvider);
    final module = ref.watch(moduleAudioPlayState);
    final audioController = ref.read(audioPlayerProvider.notifier);

    if (audioState.state == AudioPlayerState.stopped || audioState.currentUrl == '') {
      return const SizedBox.shrink();
    }

    if(module['class_name'] == 'Class Name'){
      return const SizedBox.shrink();
    }

    return Positioned(
      bottom: MediaQuery.of(context).viewInsets.bottom+30,
      right: 10,
      left: 10,
      child: GestureDetector(
        onTap: () {
          showModalBottomSheet(
            backgroundColor: Colors.white,
            context: context,
            builder: (context) => const _BottomSheet()
          );
        },
        child: Container(
          decoration: BoxDecoration(
            color: AppColors.primary,
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.1),
                blurRadius: 10,
                spreadRadius: 1,
              ),
            ],
          ),
          width: MediaQuery.of(context).size.width * 0.85,
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Play/pause button
              IconButton(
                padding: EdgeInsets.zero,
                iconSize: 36,
                onPressed: () {
                  if (audioState.state == AudioPlayerState.playing) {
                    audioController.pause();
                  } else if (audioState.state == AudioPlayerState.paused) {
                    audioController.resume();
                  }
                },
                icon: Icon(
                  audioState.state == AudioPlayerState.playing
                      ? CupertinoIcons.pause_circle_fill
                      : CupertinoIcons.play_circle_fill,
                  color: Colors.white,
                ),
              ),
              const SizedBox(width: 8),
              // Title and progress
              Expanded(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "${module['class_no']}",
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 14,
                        color: AppColors.onPrimary
                      ),
                    ),
                    const SizedBox(height: 4),
                    LinearProgressIndicator(
                      value: audioState.duration.inMilliseconds > 0
                          ? audioState.position.inMilliseconds / audioState.duration.inMilliseconds
                          : 0.0,
                      backgroundColor: Colors.grey.shade300,
                      valueColor: const AlwaysStoppedAnimation<Color>(AppColors.secondaryAccent),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      "${formatDuration(audioState.position)} / ${formatDuration(audioState.duration)}",
                      style: const TextStyle(
                        fontSize: 11,
                        color: AppColors.onPrimary,
                      ),
                    ),
                  ],
                ),
              ),
              // Close button
              IconButton(
                padding: EdgeInsets.zero,
                iconSize: 24,
                onPressed: () {
                  audioController.stop();
                },
                icon: const Icon(Icons.close, color: Colors.white),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _BottomSheet extends ConsumerWidget {
  const _BottomSheet();

  // Function to share audio
  Future<void> _shareAudio(BuildContext context, WidgetRef ref) async {
    final audioState = ref.read(audioPlayerProvider);
    final module = ref.read(moduleAudioPlayState);
    
    final String audioUrl = audioState.currentUrl;
    final String classNo = module['class_no'] ?? 'Class';
    final String className = module['class_name'] ?? 'Class Name';
    final String courseId = module['course_id'] ?? '';

    // Build the share message
    final String shareMessage = '''
പീസ് റേഡിയോയിൽ കേൾക്കാം

$classNo
$className

${courseId.isNotEmpty ? 'Course: https://prmsv2.peaceradio.com/course/$courseId' : ''}

Audio: $audioUrl

__
പീസ് റേഡിയോ
''';

    try {
      await Share.share(shareMessage);
    } catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Failed to share: ${e.toString()}')),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final audioState = ref.watch(audioPlayerProvider);
    final module = ref.watch(moduleAudioPlayState);
    final audioController = ref.read(audioPlayerProvider.notifier);
    
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(18.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              '${module['class_no']}',
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),
            Text(
              '${module['class_name']}',
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),
            Slider(
              min: 0.0,
              max: audioState.duration.inMilliseconds.toDouble(),
              value: audioState.position.inMilliseconds.toDouble(),
              onChanged: (value) {
                audioController.seekTo(Duration(milliseconds: value.toInt()));
              },
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(formatDuration(audioState.position)),
                Text(formatDuration(audioState.duration)),
              ],
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                PopupMenuButton<double>(
                  icon: const Icon(Icons.speed),
                  onSelected: (value) {
                    audioController.setSpeed(value);
                  },
                  itemBuilder: (context) => [
                    _buildMenuItem(0.5),
                    _buildMenuItem(1.0),
                    _buildMenuItem(1.5),
                    _buildMenuItem(2.0),
                  ],
                ),
                IconButton(
                  icon: const Icon(Icons.replay_5, size: 32),
                  onPressed: () {
                    audioController.seekBackward();
                  },
                ),
                IconButton(
                  iconSize: 56,
                  onPressed: () {
                    if (audioState.state == AudioPlayerState.playing) {
                      audioController.pause();
                    } else if (audioState.state == AudioPlayerState.paused) {
                      audioController.resume();
                    }
                  },
                  icon: Icon(
                    audioState.state == AudioPlayerState.playing
                        ? CupertinoIcons.pause_circle_fill
                        : CupertinoIcons.play_circle_fill,
                    color: AppColors.secondaryAccent,
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.forward_5, size: 32),
                  onPressed: () {
                    audioController.seekForward();
                  },
                ),
                IconButton(
                  onPressed: () => _shareAudio(context, ref),
                  icon: Icon(Icons.adaptive.share, size: 20),
                ),
              ],
            )
          ],
        ),
      ),
    );
  }

  PopupMenuItem<double> _buildMenuItem(double speed) {
    return PopupMenuItem(
      value: speed,
      child: Text('${speed}x', style: const TextStyle(fontSize: 16),),
    );
  }
}



class ModuleLayout extends StatelessWidget {
  final Widget child;
  const ModuleLayout({super.key, required this.child});


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          child, // Your main content
          const FloatingAudioPlayer()
        ],
      ),
    );
  }
}

final moduleAudioPlayState = StateProvider<Map<String,dynamic>>((ref) => {
    'class_no' : 'Class', 'class_name' : 'Class Name', 'course_id' :''
});