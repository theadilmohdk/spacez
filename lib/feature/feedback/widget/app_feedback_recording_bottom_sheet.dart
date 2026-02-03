import 'dart:async';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:peace_radio/common/helper/helper.dart';
import 'package:peace_radio/core/extension/context.dart';
import 'package:peace_radio/core/theme/app_colors.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:record/record.dart';
import 'package:just_audio/just_audio.dart';

class AppFeedbackRecordingBottomSheet extends StatefulWidget {
  const AppFeedbackRecordingBottomSheet({super.key});

  @override
  State<AppFeedbackRecordingBottomSheet> createState() =>
      _AppFeedbackRecordingBottomSheetState();
}

class _AppFeedbackRecordingBottomSheetState
    extends State<AppFeedbackRecordingBottomSheet> {
  final AudioRecorder _audioRecorder = AudioRecorder();
  final AudioPlayer _audioPlayer = AudioPlayer();

  Timer? _timer;
  // according with 5 minutes
  int _secondsLeft = 300;
  bool _isRecording = false;

  String? _recordedFilePath;

  @override
  void dispose() {
    _timer?.cancel();
    _audioPlayer.dispose();
    super.dispose();
  }

  Future<void> _startRecording() async {
    final hasPermission = await _requestPermission();
    if (!hasPermission) {
      Helper.warningBox(
        context: context,
        isError: true,
        title: 'Permission',
        message: 'Please accept microphone permission',
      );
      return;
    }

    final dir = Directory.systemTemp;
    final filePath =
        '${dir.path}/feedback_${DateTime.now().millisecondsSinceEpoch}.m4a';

    await _audioRecorder.start(
      const RecordConfig(
        encoder: AudioEncoder.aacLc,
        bitRate: 128000,
        sampleRate: 44100,
      ),
      path: filePath,
    );

    setState(() {
      _isRecording = true;
      _secondsLeft = 300;
      _recordedFilePath = null;
    });

    _timer = Timer.periodic(const Duration(seconds: 1), (timer) async {
      if (_secondsLeft <= 1) {
        await _stopRecording();
      } else {
        setState(() {
          _secondsLeft--;
        });
      }
    });
  }

  Future<void> _stopRecording() async {
    if (_isRecording) {
      final path = await _audioRecorder.stop();
      _timer?.cancel();

      setState(() {
        _isRecording = false;
        _recordedFilePath = path;
      });

      if (path != null) {
        await _audioPlayer.setFilePath(path);
      }
    }
  }

  Future<void> _playPauseRecording() async {
    if (_recordedFilePath == null) return;

    if (_audioPlayer.playing) {
      await _audioPlayer.pause();
    } else {
      await _audioPlayer.play();
    }
    setState(() {});
  }

  Future<bool> _requestPermission() async {
    final status = await Permission.microphone.status;
    if (status.isGranted) {
      return true;
    } else {
      final result = await Permission.microphone.request();
      return result.isGranted;
    }
  }

  String _formatTime(int seconds) {
    final minutes = (seconds ~/ 60).toString().padLeft(2, '0');
    final secs = (seconds % 60).toString().padLeft(2, '0');
    return '$minutes:$secs';
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              children: [
                Text('Record Audio', style: context.textTheme.titleLarge),
                const Spacer(),
                IconButton(
                  onPressed: () => Navigator.pop(context),
                  icon: const Icon(Icons.close),
                ),
              ],
            ),
            const Divider(),
            const SizedBox(height: 20),

            // Timer display
            if (_isRecording || _recordedFilePath != null)
              Text(
                _isRecording
                    ? _formatTime(_secondsLeft)
                    : _recordedFilePath != null
                    ? 'Recording complete'
                    : '',
                style: context.textTheme.titleMedium?.copyWith(
                  color: AppColors.accent,
                ),
              ),

            const SizedBox(height: 20),

            // Record / Stop button
            IconButton.outlined(
              onPressed: () async {
                if (_isRecording) {
                  await _stopRecording();
                } else {
                  await _startRecording();
                }
              },
              icon: Icon(_isRecording ? Icons.stop : Icons.mic),
              color: Colors.white,
              iconSize: 35,
              style: IconButton.styleFrom(
                backgroundColor: _isRecording ? Colors.red : AppColors.accent,
              ),
            ),

            const SizedBox(height: 20),

            // Playback & Submit
            if (_recordedFilePath != null)
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  StreamBuilder<PlayerState>(
                    stream: _audioPlayer.playerStateStream,
                    builder: (context, snapshot) {
                      final playing = snapshot.data?.playing ?? false;
                      return ElevatedButton.icon(
                        onPressed: _playPauseRecording,
                        icon: Icon(playing ? Icons.pause : Icons.play_arrow),
                        label: Text(playing ? 'Pause' : 'Play'),
                      );
                    },
                  ),
                  const SizedBox(width: 16),
                  ElevatedButton.icon(
                    onPressed: () {
                      Navigator.pop(context, _recordedFilePath);
                    },
                    icon: const Icon(Icons.check),
                    label: const Text('Submit'),
                  ),
                ],
              ),
          ],
        ),
      ),
    );
  }
}
