import 'dart:async';
import 'dart:ui';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:just_audio/just_audio.dart';
import 'package:peace_radio/feature/course/core/model/audio_play_model.dart';
import 'package:peace_radio/feature/course/core/provider/audio_state.dart';

class AudioPlayerController extends StateNotifier<AudioPlayerModel> {
  final AudioPlayer _player = AudioPlayer();
  StreamSubscription<Duration>? _positionSubscription;
  StreamSubscription<PlayerState>? _playerStateSubscription;

  VoidCallback? _onTrackCompleted;

  final ConcatenatingAudioSource _playlist = ConcatenatingAudioSource(children: []);

  AudioPlayerController() : super(AudioPlayerModel.initial()) {
    _initStreams();
  }

  void _initStreams() {
    // Listen to position changes
    _positionSubscription = _player.positionStream.listen((position) {
      state = state.copyWith(position: position);
    });

    // Listen to player state changes
    _playerStateSubscription = _player.playerStateStream.listen((playerState) {
      if (playerState.playing) {
        state = state.copyWith(state: AudioPlayerState.playing);
      } else {
        state = state.copyWith(state: AudioPlayerState.paused);
      }
      if (playerState.processingState == ProcessingState.completed) {
        state = state.copyWith(state: AudioPlayerState.completed);
        if (_onTrackCompleted != null) {
          _onTrackCompleted!();
        } else {
          stop();
        }
      }
    },onError: (error){
      print('Player state stream error: $error');
    });

    // Listen to duration changes
    _player.durationStream.listen((duration) {
      if (duration != null) {
        state = state.copyWith(duration: duration);
      }
    });
  }

  void setOnTrackCompleted(VoidCallback? callback) {
    _onTrackCompleted = callback;
  }

  // Load and play audio from a URL
  Future<void> playAudio(String url,String title) async {
    if (url == state.currentUrl && state.state == AudioPlayerState.paused) {
      return resume();
    }

    state = state.copyWith(state: AudioPlayerState.loading, currentUrl: url);

    try {
      await _player.stop();
      final audioSource = AudioSource.uri(
        Uri.parse(url),
      );
      await _player.setAudioSource(audioSource);
      _player.play();
      // state = state.copyWith(
      //   state: AudioPlayerState.playing,
      //   errorMessage: null,
      // );
    } catch (e) {
      state = state.copyWith(
        state: AudioPlayerState.error,
        errorMessage: e.toString(),
      );
    }
  }

  // Pause audio playback
  Future<void> pause() async {
    if (state.state == AudioPlayerState.playing) {
      await _player.pause();
      // state = state.copyWith(state: AudioPlayerState.paused);
    }
  }

  // Resume audio playback
  Future<void> resume() async {
    if (state.state == AudioPlayerState.paused) {
      await _player.play();
      // state = state.copyWith(state: AudioPlayerState.playing);
    }
  }

  // Stop audio playback
  Future<void> stop() async {
    await _player.stop();
    await _player.seek(Duration.zero);
    state = state.copyWith(
      state: AudioPlayerState.stopped,
      position: Duration.zero,
      currentUrl: ''
    );
  }

  // Seek to a specific position
  Future<void> seekTo(Duration position) async {
    await _player.seek(position);
    state = state.copyWith(position: position);
  }

  // Seek forward by a specified duration
  Future<void> seekForward([
    Duration step = const Duration(seconds: 5),
  ]) async {
    final newPosition = state.position + step;
    if (newPosition < state.duration) {
      await seekTo(newPosition);
    } else {
      await seekTo(state.duration);
    }
  }

  // Seek backward by a specified duration
  Future<void> seekBackward([
    Duration step = const Duration(seconds: 5),
  ]) async {
    final newPosition = state.position - step;
    if (newPosition > Duration.zero) {
      await seekTo(newPosition);
    } else {
      await seekTo(Duration.zero);
    }
  }

  // Set playback speed
  Future<void> setSpeed(double speed) async {
    if (speed >= 0.5 && speed <= 3.0) {
      await _player.setSpeed(speed);
      state = state.copyWith(speed: speed);
    }
  }

  // Get current position
  Duration get currentPosition => state.position;

  // Get audio duration
  Duration get duration => state.duration;

  // Get current playback speed
  double get speed => state.speed;

  // Get current player state
  AudioPlayerState get playerState => state.state;

  /// Load and play a playlist
  Future<void> loadPlaylist(List<String> urls,List<String> titles , {int startIndex = 0}) async {
    state = state.copyWith(state: AudioPlayerState.loading);
    _playlist.clear();

    try {
      List<AudioSource> sources = [];
      for (int i = 0; i < urls.length; i++) {
        sources.add(
          AudioSource.uri(
            Uri.parse(urls[i]),
          ),
        );
      }

      _playlist.addAll(sources);
      await _player.setAudioSource(_playlist, initialIndex: startIndex);
      _player.play();
      state = state.copyWith(
        state: AudioPlayerState.playing,
        errorMessage: null,
        currentUrl: urls[startIndex],
      );
    } catch (e) {
      state = state.copyWith(state: AudioPlayerState.error, errorMessage: e.toString());
    }
  }

  /// Play audio at a specific index in the playlist
  Future<void> playAtIndex(int index) async {
    if (index < 0 || index >= _playlist.length) return;
    await _player.seek(Duration.zero, index: index);
    _player.play();
    state = state.copyWith(
      state: AudioPlayerState.playing,
      currentIndex: index,
      currentUrl: _playlist.children[index].toString(),
    );
  }

  /// Go to next track
  Future<void> playNext() async {
    if (_player.hasNext) {
      await _player.seekToNext();
      _player.play();
    }
  }

  /// Go to previous track
  Future<void> playPrevious() async {
    if (_player.hasPrevious) {
      await _player.seekToPrevious();
      _player.play();
    }
  }

  // Cleanup resources
  @override
  void dispose() {
    _positionSubscription?.cancel();
    _playerStateSubscription?.cancel();
    _player.dispose();
    super.dispose();
  }
}

// Define the provider
final audioPlayerProvider = StateNotifierProvider<AudioPlayerController, AudioPlayerModel>((ref) {
  return AudioPlayerController();
});
