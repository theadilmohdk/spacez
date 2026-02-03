import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'dart:async';

final countdownProvider = StateNotifierProvider.autoDispose
    .family<CountdownNotifier, Duration, Duration>((ref, duration) {
      return CountdownNotifier(duration);
    });

class CountdownNotifier extends StateNotifier<Duration> {
  Timer? _timer;

  CountdownNotifier(super.duration) {
    _startCountdown();
  }

  Timer? get timer => _timer;

  void _startCountdown() {
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (state.inSeconds > 0) {
        state = Duration(seconds: state.inSeconds - 1);
      } else {
        _timer?.cancel();
      }
    });
  }


  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }
}
