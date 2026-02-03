import 'package:flutter/material.dart';

class MyStepper extends StatelessWidget {
  final MyStep steps;

  const MyStepper({super.key, required this.steps});

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Column(
          children: [
            if (!steps.isFirst)
              Container(
                height: steps.isLast ? 30 : 25,
                width: 3,
                color: steps.completed ? Colors.green : Colors.grey.shade400,
              ),
            CircleAvatar(
              radius: 5,
              backgroundColor:
                  steps.completed ? Colors.green : Colors.grey.shade400,
            ),
            if (!steps.isLast)
              Container(
                height: 30,
                width: 3,
                color: steps.completed ? Colors.green : Colors.grey.shade400,
              ),
            if(steps.isLast)const SizedBox(height: 25)
          ],
        ),
        const SizedBox(width: 25),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                steps.title,
                style: const TextStyle(fontSize: 14),
                overflow: TextOverflow.ellipsis,
                maxLines: 1,
              ),
              Text(
                steps.subtitle,
                style: const TextStyle(fontSize: 14, color: Colors.grey),
                overflow: TextOverflow.ellipsis,
                maxLines: 1,
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class MyStep {
  final String title;
  final String subtitle;
  final bool completed;
  final bool isFirst;
  final bool isLast;

  MyStep({
    required this.title,
    required this.subtitle,
    this.completed = false,
    this.isFirst = false,
    this.isLast = false,
  });
}
