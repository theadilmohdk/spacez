import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';



class LiveBlinkingAlert extends ConsumerStatefulWidget {
  const LiveBlinkingAlert({super.key});

  @override
  ConsumerState<LiveBlinkingAlert> createState() => _LiveBlinkingAlertState();
}

class _LiveBlinkingAlertState extends ConsumerState<LiveBlinkingAlert> {

  final isVisibleProvider = StateProvider<bool>((ref) => true);

  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      ref.read(isVisibleProvider.notifier).state = !ref.read(isVisibleProvider);
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isVisible = ref.watch(isVisibleProvider);

    return AnimatedOpacity(
      opacity: isVisible ? 1.0 : 0.0,
      duration: const Duration(milliseconds: 300),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 5,vertical: 2),
        decoration: BoxDecoration(
          color: Colors.red,
          borderRadius: BorderRadius.circular(5),
        ),
        child: const Text(
          'LIVE',
          style: TextStyle(
            fontSize: 12,
            color: Colors.white,
            fontWeight: FontWeight.w600
          ),
        ),
      ),
    );
  }
}
