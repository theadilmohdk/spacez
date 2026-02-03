import 'package:flutter/material.dart';

class MarqueeText extends StatefulWidget {
  final String text;
  final TextStyle? style;
  final Duration duration;
  final double gap;

  const MarqueeText({
    super.key,
    required this.text,
    this.style,
    this.duration = const Duration(seconds: 10),
    this.gap = 50.0,
  });

  @override
  State<MarqueeText> createState() => _MarqueeTextState();
}

class _MarqueeTextState extends State<MarqueeText>
    with SingleTickerProviderStateMixin {
  late final ScrollController _scrollController;

  @override
  void initState() {
    super.initState();
    _scrollController = ScrollController();
    WidgetsBinding.instance.addPostFrameCallback((_) => _startScrolling());
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void _startScrolling() async {
    while (mounted) {
      final maxScroll = _scrollController.position.maxScrollExtent;

      await _scrollController.animateTo(
        maxScroll,
        duration: widget.duration,
        curve: Curves.linear,
      );

      _scrollController.jumpTo(0);
    }
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        return SingleChildScrollView(
          controller: _scrollController,
          scrollDirection: Axis.horizontal,
          physics: const NeverScrollableScrollPhysics(),
          child: Row(
            children: [
              Text(widget.text, style: widget.style),
              SizedBox(width: widget.gap),
              // repeat the text at least 2 times to ensure loop works
              Text(widget.text, style: widget.style),
              SizedBox(width: widget.gap),
              Text(widget.text, style: widget.style),
            ],
          ),
        );
      },
    );
  }
}
