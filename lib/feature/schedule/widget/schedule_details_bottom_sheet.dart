import 'package:flutter/material.dart';
import 'package:peace_radio/common/helper/app_formatter.dart';
import 'package:peace_radio/core/extension/context.dart';
import 'package:peace_radio/feature/schedule/view/schedule_home.dart';

class ScheduleDetailsBottomSheet extends StatelessWidget {
  final ScheduleEvent schedule;
  final bool isLive;
  final bool isNext;

  const ScheduleDetailsBottomSheet({
    super.key,
    required this.schedule,
    this.isLive = false,
    this.isNext = false,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      spacing: 12,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(schedule.title, style: context.textTheme.titleLarge),
            if (isNext)
              Container(
                margin: const EdgeInsets.only(top: 4),
                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                decoration: BoxDecoration(
                  color: Colors.orange,
                  borderRadius: BorderRadius.circular(4),
                ),
                child: const Text(
                  'NEXT',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 10,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            if (isLive)
              Container(
                margin: const EdgeInsets.only(top: 4),
                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                decoration: BoxDecoration(
                  color: Colors.green,
                  borderRadius: BorderRadius.circular(4),
                ),
                child: const Text(
                  'LIVE',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 10,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
          ],
        ),
        Text(schedule.subtitle, style: const TextStyle(fontSize: 16)),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: schedule.iconColor.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Icon(
                Icons.alarm,
                // event.icon,
                color: schedule.iconColor,
                size: 24,
              ),
            ),
            const SizedBox(width: 16),
            Text(
              AppFormatter.time(schedule.dateTime),
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ],
    );
  }
}
