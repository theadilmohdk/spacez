import 'package:flutter/material.dart';
import 'package:peace_radio/common/helper/app_formatter.dart';
import 'package:peace_radio/common/style/sound_level_animation.dart';

class RadioProgram {
  final String id;
  final DateTime startTime;
  final DateTime endTime;
  final String title;
  final String subtitle;
  bool isPinned;
  bool isPlaying;

  RadioProgram({
    required this.id,
    required this.startTime,
    required this.endTime,
    required this.title,
    required this.subtitle,
    this.isPinned = false,
    this.isPlaying = false,
  });
}

class RewindCard extends StatefulWidget {
  final RadioProgram program;

  const RewindCard({super.key, required this.program});

  @override
  State<RewindCard> createState() => _RewindCardState();
}

class _RewindCardState extends State<RewindCard> {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      margin: const EdgeInsets.only(bottom: 10),
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.shade400,
            offset: const Offset(1, 2),
            blurRadius: 4,
          ),
        ],
      ),
      child: Stack(
        children: [
          // if (widget.program.isPlaying)
          //   Positioned.fill(
          //     child: ClipRRect(
          //       borderRadius: BorderRadius.circular(12),
          //       child: SoundLevelAnimation(
          //         color: Theme.of(context).primaryColor.withValues(alpha: 0.08),
          //       ),
          //     ),
          //   ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header with time and pin icon
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  // Time range
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: Theme.of(
                        context,
                      ).primaryColor.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      '${AppFormatter.time(widget.program.startTime)} - ${AppFormatter.time(widget.program.endTime)}',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: Theme.of(context).primaryColor,
                      ),
                    ),
                  ),
                  // Pin icon and menu
                  Row(
                    children: [
                      if (widget.program.isPinned)
                        Icon(
                          Icons.push_pin,
                          size: 20,
                          color: Theme.of(context).primaryColor,
                        ),
                      const SizedBox(width: 8),
                      GestureDetector(
                        onTapDown: (TapDownDetails details) {
                          _showPopupMenu(context, details.globalPosition);
                        },
                        child: Icon(
                          Icons.more_vert,
                          size: 20,
                          color: Colors.grey[600],
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 12),

              // Program title
              Text(
                widget.program.title,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: 6),

              // Program subtitle
              Text(
                widget.program.subtitle,
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.grey[600],
                  height: 1.4,
                ),
                maxLines: 3,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ],
      ),
    );
  }

  void _showPopupMenu(BuildContext context, Offset offset) async {
    final RenderBox overlay =
        Overlay.of(context).context.findRenderObject() as RenderBox;

    await showMenu(
      context: context,
      position: RelativeRect.fromRect(
        offset & const Size(40, 40),
        Offset.zero & overlay.size,
      ),
      items: [
        PopupMenuItem(
          value: 'pin',
          child: Row(
            children: [
              Icon(
                widget.program.isPinned
                    ? Icons.push_pin_outlined
                    : Icons.push_pin,
                size: 20,
                color: Colors.grey[700],
              ),
              const SizedBox(width: 12),
              Text(widget.program.isPinned ? 'Unpin' : 'Pin'),
            ],
          ),
        ),
        PopupMenuItem(
          value: 'share',
          child: Row(
            children: [
              Icon(Icons.share, size: 20, color: Colors.grey[700]),
              const SizedBox(width: 12),
              const Text('Share'),
            ],
          ),
        ),
      ],
    ).then((value) {
      if (value == 'pin') {
        setState(() {
          widget.program.isPinned = !widget.program.isPinned;
        });
      } else if (value == 'share') {
        _shareProgram();
      }
    });
  }

  void _shareProgram() {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Share program: ${widget.program.title}')),
    );
  }
}
