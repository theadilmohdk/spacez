
// Audio Player Model
import 'package:peace_radio/feature/course/core/provider/audio_state.dart';

class AudioPlayerModel {
  final AudioPlayerState state;
  final Duration position;
  final Duration duration;
  final double speed;
  final String? errorMessage;
  final String currentUrl;
  final int currentIndex;

  AudioPlayerModel({
    required this.state,
    required this.position,
    required this.duration,
    required this.speed,
    this.errorMessage,
    required this.currentUrl,
    required this.currentIndex,
  });

  // Initial state factory
  factory AudioPlayerModel.initial() {
    return AudioPlayerModel(
      state: AudioPlayerState.initial,
      position: Duration.zero,
      duration: Duration.zero,
      speed: 1.0,
      currentUrl: '',
      currentIndex: 0,
    );
  }

  // Copy with method for immutability
  AudioPlayerModel copyWith({
    AudioPlayerState? state,
    Duration? position,
    Duration? duration,
    double? speed,
    String? errorMessage,
    String? currentUrl,
    int? currentIndex
  }) {
    return AudioPlayerModel(
      state: state ?? this.state,
      position: position ?? this.position,
      duration: duration ?? this.duration,
      speed: speed ?? this.speed,
      errorMessage: errorMessage ?? this.errorMessage,
      currentUrl: currentUrl ?? this.currentUrl,
      currentIndex: currentIndex ?? this.currentIndex,
    );
  }
}