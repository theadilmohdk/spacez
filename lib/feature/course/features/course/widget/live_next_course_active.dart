import 'dart:async';
import 'package:flutter/material.dart';

class LiveNextCourseActive extends StatefulWidget {
  final String? startTime;

  const LiveNextCourseActive({super.key, required this.startTime});

  @override
  State<LiveNextCourseActive> createState() => _LiveNextCourseActiveState();
}

class _LiveNextCourseActiveState extends State<LiveNextCourseActive> {
  Timer? _timer;
  Timer? _blinkTimer;
  bool _visible = true;

  @override
  void initState() {
    super.initState();
    _startTimer();
  }

  void _startTimer() {
    if (getTimeLeft() != '00:00:00') {

      _timer = Timer.periodic(const Duration(seconds: 1), (_) {
        setState(() {});
      });

      _blinkTimer = Timer.periodic(const Duration(milliseconds: 500), (_) {
        final duration = getDuration();
        if (duration.inMinutes <= 15 && !duration.isNegative) {
          setState(() {
            _visible = !_visible;
          });
        } else {
          if (!_visible) {
            setState(() {
              _visible = true;
            });
          }
        }
      });
    }
  }

  @override
  void dispose() {
    _timer?.cancel();
    _blinkTimer?.cancel();
    super.dispose();
  }

  Duration getDuration() {
    if (widget.startTime == null || widget.startTime!.isEmpty) {
      return Duration.zero;
    }
    DateTime targetTime = DateTime.parse(widget.startTime!);
    return targetTime.difference(DateTime.now());
  }

  String getTimeLeft() {
    Duration duration = getDuration();
    if (duration.isNegative) return '00:00:00';

    if (duration.inDays >= 1) {
      return '${duration.inDays} day${duration.inDays > 1 ? 's' : ''}';
    }

    String twoDigits(int n) => n.toString().padLeft(2, '0');
    final hours = twoDigits(duration.inHours);
    final minutes = twoDigits(duration.inMinutes.remainder(60));
    final seconds = twoDigits(duration.inSeconds.remainder(60));

    return '$hours:$minutes:$seconds';
  }

  @override
  Widget build(BuildContext context) {
    return getTimeLeft() == '00:00:00'
        ? const SizedBox.shrink()
        : AnimatedOpacity(
      opacity: _visible ? 1.0 : 0.0,
      duration: const Duration(milliseconds: 300),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 2),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(5),
          color: Colors.red,
        ),
        child: Text(
          'Start in ${getTimeLeft()}',
          overflow: TextOverflow.ellipsis,
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
    );
  }
}
