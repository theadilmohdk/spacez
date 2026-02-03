import 'package:flutter/material.dart';
import 'package:peace_radio/common/helper/app_formatter.dart';
import 'package:peace_radio/core/extension/context.dart';
import 'package:peace_radio/feature/rewind/widget/rewind_card.dart';

class RewindDetailsBottomSheet extends StatelessWidget {
  final RadioProgram program;

  const RewindDetailsBottomSheet({super.key, required this.program});

  @override
  Widget build(BuildContext context) {
    return Column(
      spacing: 12,
      children: [
        Row(
          children: [
            Expanded(
              child: Text(program.title, style: context.textTheme.titleLarge),
            ),
            IconButton(onPressed: () {}, icon: Icon(Icons.adaptive.share)),
            IconButton(onPressed: () {}, icon: const Icon(Icons.alarm)),
          ],
        ),
        Text(
          program.subtitle,
          style: TextStyle(color: Colors.grey.shade900, fontSize: 16),
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.timer_outlined, color: Colors.green),
            const SizedBox(width: 12),
            Text(
              AppFormatter.time(program.startTime),
              style: context.textTheme.titleMedium,
            ),
            const SizedBox(width: 20),
            const Icon(Icons.access_time_outlined, color: Colors.red),
            const SizedBox(width: 12),
            Text(
              AppFormatter.time(program.endTime),
              style: context.textTheme.titleMedium,
            ),
          ],
        ),
      ],
    );
  }
}
