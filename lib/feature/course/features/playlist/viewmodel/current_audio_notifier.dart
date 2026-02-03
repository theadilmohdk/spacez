
import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:peace_radio/feature/course/core/provider/audi_play_provider.dart';
import 'package:peace_radio/feature/course/core/provider/audio_state.dart';
import 'package:peace_radio/feature/course/features/playlist/model/current_play_model.dart';
import 'package:peace_radio/feature/course/features/playlist/repository/playlist_repository.dart';

final currentAudioNotifierProvider =
StateNotifierProvider<CurrentAudioNotifier, CurrentPlayModel?>((ref) {
  return CurrentAudioNotifier(ref);
});

class CurrentAudioNotifier extends StateNotifier<CurrentPlayModel?> {
  CurrentAudioNotifier(this.ref) : super(null) {
    startListen();
  }

  final Ref ref;
  Timer? _timer;
  Timer? _apiTimer;
  int seconds = 0;
  int startAt = 0;
  int lastSentEndAt = 0;
  bool isTimerRunning = false;
  bool _isStoppingTimer = false;
  String? _lastAudioUrl;

  void playAudio(CurrentPlayModel audio) {
    if (state?.audioUrl != audio.audioUrl) {
      // Reset timer if audio changed
      if (isTimerRunning) {
        stopTimer();
      }
      _lastAudioUrl = audio.audioUrl;
      lastSentEndAt = 0; // Reset last sent position for new audio
    }
    state = audio;
  }

  void clearAudio() {
    if (isTimerRunning) {
      stopTimer();
    }
    _lastAudioUrl = null;
    state = null;
    lastSentEndAt = 0;
  }

  void startListen() {
    ref.listen(audioPlayerProvider, (previous, next) async {
      if (state == null) return;

      final isCurrent = state?.audioUrl == next.currentUrl;

      if (isCurrent) {
        if (next.state == AudioPlayerState.playing && !isTimerRunning) {
          startAt = next.position.inSeconds;
          startTimer();
        } else if (next.state != AudioPlayerState.playing && isTimerRunning) {
          await stopTimer(
            start: startAt,
            end: next.position.inSeconds,
            speed: next.speed,
          );
        }
      } else if (next.currentUrl != _lastAudioUrl &&
          next.currentUrl.isNotEmpty) {
        if (isTimerRunning) {
          await stopTimer(
            start: startAt,
            end: next.position.inSeconds,
            speed: next.speed,
          );
        }
        _lastAudioUrl = next.currentUrl;
      }
    });
  }

  void startTimer() {
    if (!isTimerRunning) {
      seconds = 0;
      _timer = Timer.periodic(const Duration(seconds: 1), (_) => seconds++);
      isTimerRunning = true;
      print('Timer started for: ${state?.title}');

      // Start API timer - send request every 10 seconds
      _startApiTimer();
    }
  }

  void _startApiTimer() {
    _apiTimer?.cancel();
    _apiTimer = Timer.periodic(const Duration(seconds: 10), (_) async {
      if (isTimerRunning && state?.referenceId != null) {
        final currentPosition = await _getCurrentAudioPosition();
        final currentEndAt = currentPosition ?? (startAt + seconds);

        print('Sending 10-second API request for: ${state?.title}');
        print('StartAt: ${lastSentEndAt > 0 ? lastSentEndAt : startAt}, EndAt: $currentEndAt');

        await ref
            .read(playlistRepositoryProvider)
            .saveMemberPlaylist(
          referenceId: state?.referenceId ?? 1,
          duration: 10, // Always 10 seconds for periodic updates
          startAt: lastSentEndAt > 0 ? lastSentEndAt : startAt,
          endAt: currentEndAt,
          speed: await _getCurrentSpeed() ?? 1.0,
        );

        // Update lastSentEndAt to current position for next API call
        lastSentEndAt = currentEndAt;
      }
    });
  }

  Future<int?> _getCurrentAudioPosition() async {
    final audioState = ref.read(audioPlayerProvider);
    return audioState.position.inSeconds;
  }

  Future<double?> _getCurrentSpeed() async {
    final audioState = ref.read(audioPlayerProvider);
    return audioState.speed;
  }

  Future<void> stopTimer({int? start, int? end, double? speed}) async {
    if (!isTimerRunning || _isStoppingTimer) return;

    _isStoppingTimer = true;

    _timer?.cancel();
    _timer = null;
    _apiTimer?.cancel();
    _apiTimer = null;

    print('Stopping timer for: ${state?.title}, seconds: $seconds');

    // Send final API request with remaining time
    if (seconds > 0 && state?.referenceId != null) {
      final finalEndAt = end ?? (startAt + seconds);
      final finalStartAt = lastSentEndAt > 0 ? lastSentEndAt : (start ?? startAt);
      final remainingDuration = finalEndAt - finalStartAt;

      if (remainingDuration > 0) {
        print('Sending final API request - StartAt: $finalStartAt, EndAt: $finalEndAt, Duration: $remainingDuration');

        await ref
            .read(playlistRepositoryProvider)
            .saveMemberPlaylist(
          referenceId: state?.referenceId ?? 1,
          duration: remainingDuration,
          startAt: finalStartAt,
          endAt: finalEndAt,
          speed: speed ?? 1.0,
        );
      }
    }

    // Reset
    seconds = 0;
    startAt = 0;
    lastSentEndAt = 0;
    isTimerRunning = false;
    _isStoppingTimer = false;
  }

  @override
  void dispose() {
    _timer?.cancel();
    _apiTimer?.cancel();
    super.dispose();
  }
}


// import 'dart:async';
//
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:peace_radio/feature/course/core/provider/audi_play_provider.dart';
// import 'package:peace_radio/feature/course/core/provider/audio_state.dart';
// import 'package:peace_radio/feature/course/features/playlist/model/current_play_model.dart';
// import 'package:peace_radio/feature/course/features/playlist/repository/playlist_repository.dart';
//
// final currentAudioNotifierProvider =
//     StateNotifierProvider<CurrentAudioNotifier, CurrentPlayModel?>((ref) {
//       return CurrentAudioNotifier(ref);
//     });
//
// class CurrentAudioNotifier extends StateNotifier<CurrentPlayModel?> {
//   CurrentAudioNotifier(this.ref) : super(null) {
//     startListen();
//   }
//
//   final Ref ref;
//   Timer? _timer;
//   int seconds = 0;
//   int apiCallCounter = 0; // Counter to track when to send API calls
//   int startAt = 0;
//   int lastPosition = 0; // Track last position for end_at
//   bool isTimerRunning = false;
//   bool _isStoppingTimer = false;
//   String? _lastAudioUrl;
//
//   void playAudio(CurrentPlayModel audio) {
//     if (state?.audioUrl != audio.audioUrl) {
//       // Reset timer if audio changed
//       if (isTimerRunning) {
//         stopTimer();
//       }
//       _lastAudioUrl = audio.audioUrl;
//     }
//     state = audio;
//   }
//
//   void clearAudio() {
//     if (isTimerRunning) {
//       stopTimer();
//     }
//     _lastAudioUrl = null;
//     state = null;
//   }
//
//   startListen() {
//     ref.listen(audioPlayerProvider, (previous, next) async {
//       if (state == null) return;
//
//       final isCurrent = state?.audioUrl == next.currentUrl;
//
//       if (isCurrent) {
//         if (next.state == AudioPlayerState.playing && !isTimerRunning) {
//           startAt = next.position.inSeconds;
//           lastPosition = next.position.inSeconds; // Initialize last position
//           startTimer();
//         } else if (next.state != AudioPlayerState.playing && isTimerRunning) {
//           await stopTimer(
//             start: startAt,
//             end: next.position.inSeconds,
//             speed: next.speed,
//           );
//         }
//       } else if (next.currentUrl != _lastAudioUrl &&
//           next.currentUrl.isNotEmpty) {
//         if (isTimerRunning) {
//           await stopTimer(
//             start: startAt,
//             end: next.position.inSeconds,
//             speed: next.speed,
//           );
//         }
//         _lastAudioUrl = next.currentUrl;
//       }
//     });
//   }
//
//   void startTimer() {
//     if (!isTimerRunning) {
//       seconds = 0;
//       apiCallCounter = 0;
//       _timer = Timer.periodic(const Duration(seconds: 1), (_) async {
//         seconds++;
//         apiCallCounter++;
//
//         // Send API request every 10 seconds
//         if (apiCallCounter >= 10) {
//           await _sendApiRequest();
//           apiCallCounter = 0; // Reset counter after API call
//         }
//       });
//
//       isTimerRunning = true;
//       print('Timer started for: ${state?.title}');
//     }
//   }
//
//   // Method to send API request every 10 seconds
//   Future<void> _sendApiRequest() async {
//     if (state?.referenceId != null && isTimerRunning) {
//       try {
//         final audioPlayerState = ref.read(audioPlayerProvider);
//         final currentPosition = audioPlayerState.position.inSeconds;
//
//         await ref
//             .read(playlistRepositoryProvider)
//             .saveMemberPlaylist(
//               referenceId: state?.referenceId ?? 1,
//               duration: seconds,
//               // startAt: currentPosition, // current playing position
//               // endAt: lastPosition, // duration of last position
//               startAt: lastPosition,
//               endAt: currentPosition,
//               speed: audioPlayerState.speed,
//             );
//
//         // Update last position for next call
//         lastPosition = currentPosition;
//
//         print(
//           'API call sent every 10 seconds - Current position: $currentPosition, Last position: $lastPosition, Total seconds: $seconds',
//         );
//       } catch (e) {
//         print('Error sending API request: $e');
//       }
//     }
//   }
//
//   Future<void> stopTimer({int? start, int? end, double? speed}) async {
//     if (!isTimerRunning || _isStoppingTimer) return;
//
//     _isStoppingTimer = true;
//
//     // Cancel timer
//     _timer?.cancel();
//     _timer = null;
//
//     print('Stopping timer for: ${state?.title}, seconds: $seconds');
//
//     // Send final API request
//     if (seconds > 0 && state?.referenceId != null) {
//       try {
//         await ref
//             .read(playlistRepositoryProvider)
//             .saveMemberPlaylist(
//               referenceId: state?.referenceId ?? 1,
//               duration: seconds,
//               // startAt: end ?? 0, // final position as start_at
//               // endAt: lastPosition, // last recorded position as end_at
//               startAt: lastPosition,
//               endAt: end ?? 0,
//               speed: speed ?? 1.0,
//             );
//         print(
//           'Final API call sent - Final position: ${end ?? 0}, Last position: $lastPosition',
//         );
//       } catch (e) {
//         print('Error sending final API request: $e');
//       }
//     }
//
//     // Reset
//     seconds = 0;
//     startAt = 0;
//     lastPosition = 0;
//     apiCallCounter = 0;
//     isTimerRunning = false;
//     _isStoppingTimer = false;
//   }
//
//   @override
//   void dispose() {
//     _timer?.cancel();
//     super.dispose();
//   }
// }
//
// import 'dart:async';
//
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:peace_radio/feature/course/core/provider/audi_play_provider.dart';
// import 'package:peace_radio/feature/course/core/provider/audio_state.dart';
// import 'package:peace_radio/feature/course/features/playlist/model/current_play_model.dart';
// import 'package:peace_radio/feature/course/features/playlist/repository/playlist_repository.dart';
//
// final currentAudioNotifierProvider =
//     StateNotifierProvider<CurrentAudioNotifier, CurrentPlayModel?>((ref) {
//       return CurrentAudioNotifier(ref);
//     });
//
// class CurrentAudioNotifier extends StateNotifier<CurrentPlayModel?> {
//   CurrentAudioNotifier(this.ref) : super(null) {
//     startListen();
//   }
//
//   final Ref ref;
//   Timer? _timer;
//   int seconds = 0;
//   int startAt = 0;
//   bool isTimerRunning = false;
//   bool _isStoppingTimer = false;
//   String? _lastAudioUrl;
//
//   void playAudio(CurrentPlayModel audio) {
//     if (state?.audioUrl != audio.audioUrl) {
//       // Reset timer if audio changed
//       if (isTimerRunning) {
//         stopTimer();
//       }
//       _lastAudioUrl = audio.audioUrl;
//     }
//     state = audio;
//     // startAt = audio.
//   }
//
//   void clearAudio() {
//     if (isTimerRunning) {
//       stopTimer();
//     }
//     _lastAudioUrl = null;
//     state = null;
//   }
//
//   startListen() {
//     ref.listen(audioPlayerProvider, (previous, next) async {
//       if (state == null) return;
//
//       final isCurrent = state?.audioUrl == next.currentUrl;
//
//       // if (next.currentUrl != _lastAudioUrl && next.currentUrl.isNotEmpty) {
//       //   if (startAt == 0) {
//       //     startAt = next.duration.inSeconds;
//       //   }
//       //   if (isTimerRunning) {
//       //     stopTimer(startAt, next.position.inSeconds, next.speed);
//       //   }
//       //   return;
//       // }
//
//       // if (state?.audioUrl == next.currentUrl) {
//       //   if (next.state == AudioPlayerState.playing && !isTimerRunning) {
//       //     startTimer();
//       //   } else if (next.state != AudioPlayerState.playing && isTimerRunning) {
//       //     stopTimer(startAt, next.position.inSeconds, next.speed);
//       //   }
//       // }
//       if (isCurrent) {
//         if (next.state == AudioPlayerState.playing && !isTimerRunning) {
//           startAt = next.position.inSeconds;
//           startTimer();
//         } else if (next.state != AudioPlayerState.playing && isTimerRunning) {
//           await stopTimer(
//             start: startAt,
//             end: next.position.inSeconds,
//             speed: next.speed,
//           );
//         }
//       } else if (next.currentUrl != _lastAudioUrl &&
//           next.currentUrl.isNotEmpty) {
//         if (isTimerRunning) {
//           await stopTimer(
//             start: startAt,
//             end: next.position.inSeconds,
//             speed: next.speed,
//           );
//         }
//         _lastAudioUrl = next.currentUrl;
//       }
//     });
//   }
//
//   void startTimer() {
//     // if (!isTimerRunning) {
//     //   print('fisrt======================');
//     //   _timer = Timer.periodic(const Duration(seconds: 1), (timer) => seconds++);
//     //   isTimerRunning = true;
//     // }
//     if (!isTimerRunning) {
//       seconds = 0;
//       _timer = Timer.periodic(const Duration(seconds: 1), (_) => seconds++);
//       isTimerRunning = true;
//       print('Timer started for: ${state?.title}');
//     }
//   }
//
//   Future<void> stopTimer({int? start, int? end, double? speed}) async {
//     if (!isTimerRunning || _isStoppingTimer) return;
//
//     _timer?.cancel();
//     _timer = null;
//
//     print('Stopping timer for: ${state?.title}, seconds: $seconds');
//
//     if (seconds > 0 && state?.referenceId != null) {
//       await ref
//           .read(playlistRepositoryProvider)
//           .saveMemberPlaylist(
//             referenceId: state?.referenceId ?? 1,
//             duration: seconds,
//             startAt: start ?? 0,
//             endAt: end ?? 0,
//             speed: speed ?? 1.0,
//           );
//     }
//
//     // Reset
//     seconds = 0;
//     startAt = 0;
//     isTimerRunning = false;
//     _isStoppingTimer = false;
//
//     // if (isTimerRunning && !_isStoppingTimer) {
//     //   _isStoppingTimer = true;
//     //   print('Stopping timer for: ${state?.title}, seconds: $seconds');
//
//     //   _timer?.cancel();
//     //   _timer = null;
//
//     //   if (seconds > 0 && state?.referenceId != null) {
//     //     await ref
//     //         .read(playlistRepositoryProvider)
//     //         .saveMemberPlaylist(
//     //           //state?.referenceId ?? 1, seconds
//     //           referenceId: state?.referenceId ?? 1,
//     //           duration: seconds,
//     //           startAt: start,
//     //           endAt: end,
//     //           speed: speed,
//     //         );
//     //   }
//
//     //   seconds = 0;
//     //   isTimerRunning = false;
//     //   _isStoppingTimer = false;
//     // }
//   }
//
//   @override
//   void dispose() {
//     _timer?.cancel();
//     super.dispose();
//   }
// }
