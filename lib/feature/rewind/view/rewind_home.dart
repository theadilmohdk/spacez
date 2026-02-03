import 'package:flutter/material.dart';
import 'package:peace_radio/common/helper/helper.dart';
import 'package:peace_radio/common/widget/bottom_player.dart';
import 'package:peace_radio/feature/rewind/widget/rewind_card.dart';
import 'package:peace_radio/feature/rewind/widget/rewind_details_bottom_sheet.dart';

class RewindHome extends StatefulWidget {
  const RewindHome({super.key});

  @override
  State<RewindHome> createState() => _RewindHomeState();
}

class _RewindHomeState extends State<RewindHome> {
  List<RadioProgram> programs = [
    RadioProgram(
      id: '1',
      startTime: DateTime(2024, 8, 29, 8, 0),
      endTime: DateTime(2024, 8, 29, 10, 0),
      title: 'Morning Jazz Sessions',
      subtitle:
          'Start your day with smooth jazz classics and contemporary favorites',
      isPlaying: true,
    ),
    RadioProgram(
      id: '2',
      startTime: DateTime(2024, 8, 29, 14, 0),
      endTime: DateTime(2024, 8, 29, 16, 0),
      title: 'Tech Talk Today',
      subtitle:
          'Latest technology news, gadget reviews, and interviews with tech innovators',
      isPinned: true,
    ),
    RadioProgram(
      id: '3',
      startTime: DateTime(2024, 8, 28, 20, 0),
      endTime: DateTime(2024, 8, 28, 22, 0),
      title: 'Evening Classical Hour',
      subtitle:
          'Relax with beautiful classical compositions from Bach, Mozart, and Beethoven',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        ListView.builder(
          padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
          itemCount: programs.length,
          itemBuilder: (context, index) {
            return GestureDetector(
              onTap: () {
                Helper.bottomSheet(
                  context: context,
                  child: RewindDetailsBottomSheet(program: programs[index]),
                );
              },
              child: RewindCard(program: programs[index]),
            );
          },
        ),
        const Align(alignment: Alignment.bottomCenter, child: BottomPlayer()),
      ],
    );
  }
}
