import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:get/get.dart';
import 'package:peace_radio/feature/course/core/provider/audi_play_provider.dart';
import 'package:peace_radio/feature/course/core/provider/audio_state.dart';
import 'package:peace_radio/feature/course/core/theme/app_color.dart';
import 'package:peace_radio/feature/course/features/course/model/module.dart';
import 'package:peace_radio/feature/course/features/course/view/course_audio_playing_screen.dart';
import 'package:peace_radio/feature/course/features/course/viewmodel/reference_notifier.dart';
import 'package:peace_radio/feature/course/utils/helper/download_bottom_sheet.dart';
import 'package:peace_radio/feature/course/utils/helper/duration_formatter.dart';

ValueNotifier<double> fontSizeNotifier = ValueNotifier<double>(15.0);

class ReferenceBottomSheetWithAudio extends ConsumerStatefulWidget {
  final CourseModuleModel module;
  final String? audioUrl;
  final bool isVideoAvailable;
  final String? courseName;
  final String? logoImage;

  const ReferenceBottomSheetWithAudio({
    super.key,
    required this.module,
    this.audioUrl,
    required this.isVideoAvailable,
    required this.courseName,
    required this.logoImage,
  });

  @override
  ConsumerState<ReferenceBottomSheetWithAudio> createState() =>
      _ReferenceBottomSheetWithAudioState();
}

class _ReferenceBottomSheetWithAudioState
    extends ConsumerState<ReferenceBottomSheetWithAudio> {
  final ScrollController _scrollController = ScrollController();
  bool _showScrollIcon = false;

  @override
  void initState() {
    _scrollController.addListener(_scrollListener);
    super.initState();
  }

  void _scrollListener(){
    if(_scrollController.offset > 200 && !_showScrollIcon){
      setState(() => _showScrollIcon = true);
    } else if(_scrollController.offset<=200 && _showScrollIcon){
      setState(() => _showScrollIcon = false);
    }
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final audioState = ref.watch(audioPlayerProvider);
    final audioController = ref.read(audioPlayerProvider.notifier);

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      child: Stack(
        children: [
          Column(
            children: [
              // Class Info Header
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  gradient: LinearGradient(
                    colors: [
                      AppColors.primary,
                      AppColors.primary.withValues(alpha: 0.8),
                    ],
                  ),
                ),
                child: Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 6,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.white24,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(
                        'Class ${widget.module.moduleNo}',
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w600,
                          fontSize: 14,
                        ),
                      ),
                    ),
                    const Spacer(),

                    InkWell(
                      onTap: () {
                        if (fontSizeNotifier.value > 14) {
                          fontSizeNotifier.value = fontSizeNotifier.value - 1.0;
                        }
                      },
                      child: Container(
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: Colors.white12,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: const Icon(
                          Icons.text_decrease,
                          color: Colors.white,
                          size: 18,
                        ),
                      ),
                    ),

                    const SizedBox(width: 8),
                    InkWell(
                      onTap: () {
                        if (fontSizeNotifier.value < 26) {
                          fontSizeNotifier.value = fontSizeNotifier.value + 1.0;
                        }
                      },
                      child: Container(
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: Colors.white12,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: const Icon(
                          Icons.text_increase,
                          color: Colors.white,
                          size: 18,
                        ),
                      ),
                    ),

                    const SizedBox(width: 8),

                    // Share Button
                    Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: Colors.white12,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: InkWell(
                        child: const Icon(
                          Icons.copy,
                          size: 20,
                          color: Colors.white,
                        ),
                        onTap: () async {
                          String plainText =
                              widget.module.reference!.referenceText!
                                  .replaceAll(
                                    RegExp(
                                      r'<style[^>]*>[\s\S]*?<\/style>',
                                      multiLine: true,
                                    ),
                                    '',
                                  )
                                  .replaceAll(
                                    RegExp(
                                      r'[a-zA-Z0-9\.\#\s,\-_:]+{[^}]*}',
                                      multiLine: true,
                                    ),
                                    '',
                                  )
                                  .replaceAll(RegExp(r'<[^>]*>'), '')
                                  .replaceAll('&nbsp;', ' ')
                                  .replaceAll('&zwnj;', '')
                                  .replaceAll('&amp;', '&')
                                  .replaceAll('&lt;', '<')
                                  .replaceAll('&gt;', '>')
                                  .replaceAll('&quot;', '"')
                                  // .replaceAll('\n', '\n')
                                  // .replaceAll(RegExp(r'\s+'), ' ')
                                  .replaceAll(RegExp(r'\n\s*\n'), '\n\n')
                                  .trim();
                          final copyText =
                              '${widget.module.className ?? ''}\nClass ${widget.module.moduleNo ?? 1}\n\n$plainText\n--\nPeace radio';
                          await Clipboard.setData(ClipboardData(text: copyText));
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text('Copied to clipboard'),
                            ),
                          );
                        },
                      ),
                    ),

                    const SizedBox(width: 8),
                    // Download PDf Button
                    if (widget.module.reference?.documentUrl != null &&
                        widget.module.reference?.documentUrl != false)
                      Container(
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: Colors.white12,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: InkWell(
                          child: const Icon(
                            Icons.picture_as_pdf_outlined,
                            size: 20,
                            color: Colors.red,
                          ),
                          onTap: () async {
                            showModalBottomSheet(
                              context: context,
                              isScrollControlled: true,
                              backgroundColor: Colors.white,
                              shape: const RoundedRectangleBorder(
                                borderRadius: BorderRadius.vertical(
                                  top: Radius.circular(20),
                                ),
                              ),
                              builder:
                                  (context) => DownloadBottomSheet(
                                    url: widget.module.reference?.documentUrl,
                                    fileName:
                                        '${widget.module.className ?? ''}_reference_${DateTime.now().millisecondsSinceEpoch}.pdf',
                                  ),
                            );
                          },
                        ),
                      ),

                    const SizedBox(width: 8),
                    InkWell(
                      onTap: () {
                        ref.read(referenceNotifier.notifier).state = null;
                      },
                      child: Container(
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: Colors.white12,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: const Icon(
                          Icons.close,
                          color: Colors.white,
                          size: 18,
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              // Scrollable Content Section
              Expanded(
                child: SingleChildScrollView(
                  controller: _scrollController,
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  child: Card(
                    child: ValueListenableBuilder(
                      valueListenable: fontSizeNotifier,
                      builder: (context, value, child) {
                        return Html(
                          data: widget.module.reference?.referenceText ?? "",
                          style: {
                            "body": Style(
                              fontSize: FontSize(value),
                              color: Colors.black,
                            ),
                          },
                        );
                      },
                    ),
                  ),
                ),
              ),

              // Audio Player Section (Fixed at bottom)
              if (widget.isVideoAvailable == false)
                GestureDetector(
                  onTap: () {
                    Get.to(
                      () => CourseAudioPlayingScreen(
                        image: widget.logoImage,
                        audio: widget.audioUrl,
                        className: widget.module.className ?? '',
                        moduleName: widget.courseName ?? '',
                        classNo: widget.module.moduleNo ?? 0,
                        moduleId: widget.module.coursesMasterId ?? 0,
                      ),
                    );
                  },
                  child: Container(
                    margin: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                    padding: const EdgeInsets.fromLTRB(12, 10, 12, 0),
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          AppColors.primary,
                          AppColors.primary.withValues(alpha: 0.9),
                        ],
                      ),
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: [
                        BoxShadow(
                          color: AppColors.primary.withValues(alpha: 0.3),
                          blurRadius: 12,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        // Audio Controls Row
                        Row(
                          children: [
                            // Play/Pause Button
                            Container(
                              width: 48,
                              height: 48,
                              decoration: const BoxDecoration(
                                color: Colors.white,
                                shape: BoxShape.circle,
                              ),
                              child: IconButton(
                                padding: EdgeInsets.zero,
                                onPressed: () {
                                  if (audioState.state ==
                                          AudioPlayerState.playing &&
                                      audioState.currentUrl ==
                                          widget.module.reference!.classAudioUrl) {
                                    audioController.pause();
                                  } else if (audioState.state ==
                                          AudioPlayerState.paused &&
                                      audioState.currentUrl ==
                                          widget.module.reference!.classAudioUrl) {
                                    audioController.resume();
                                  } else {
                                    audioController.playAudio(
                                      widget.module.reference!.classAudioUrl!,
                                      widget.module.className ?? "Class Audio",
                                    );
                                  }
                                },
                                icon: Icon(
                                  (audioState.state == AudioPlayerState.playing &&
                                          audioState.currentUrl ==
                                              widget
                                                  .module
                                                  .reference!
                                                  .classAudioUrl)
                                      ? CupertinoIcons.pause_fill
                                      : CupertinoIcons.play_fill,
                                  color: AppColors.primary,
                                  size: 24,
                                ),
                              ),
                            ),

                            const SizedBox(width: 16),

                            // Audio Info and Controls
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    widget.module.className ?? "Class Audio",
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontWeight: FontWeight.w600,
                                      fontSize: 16,
                                    ),
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    "${formatDuration(audioState.position)} / ${formatDuration(audioState.duration)}",
                                    style: const TextStyle(
                                      color: Colors.white70,
                                      fontSize: 12,
                                    ),
                                  ),
                                ],
                              ),
                            ),

                            // Speed Control
                            PopupMenuButton<double>(
                              icon: Container(
                                padding: const EdgeInsets.all(8),
                                decoration: BoxDecoration(
                                  color: Colors.white.withValues(alpha: 0.1),
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: const Icon(
                                  Icons.speed,
                                  color: Colors.white,
                                  size: 20,
                                ),
                              ),
                              color: Colors.white,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                              onSelected: (value) {
                                audioController.setSpeed(value);
                              },
                              itemBuilder:
                                  (context) => [
                                    _buildSpeedMenuItem(0.5),
                                    _buildSpeedMenuItem(0.75),
                                    _buildSpeedMenuItem(1.0),
                                    _buildSpeedMenuItem(1.25),
                                    _buildSpeedMenuItem(1.5),
                                    _buildSpeedMenuItem(2.0),
                                  ],
                            ),

                            const SizedBox(width: 8),

                            // Rewind Button
                            IconButton(
                              onPressed: () {
                                audioController.seekBackward();
                              },
                              icon: Container(
                                padding: const EdgeInsets.all(8),
                                decoration: BoxDecoration(
                                  color: Colors.white.withValues(alpha: 0.1),
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: const Icon(
                                  Icons.replay_10,
                                  color: Colors.white,
                                  size: 20,
                                ),
                              ),
                            ),
                          ],
                        ),

                        const SizedBox(height: 12),

                        // Progress Slider
                        SliderTheme(
                          data: SliderTheme.of(context).copyWith(
                            activeTrackColor: Colors.white,
                            inactiveTrackColor: Colors.white.withValues(alpha: 0.3),
                            thumbColor: Colors.white,
                            overlayColor: Colors.white.withValues(alpha: 0.2),
                            trackHeight: 3,
                            thumbShape: const RoundSliderThumbShape(
                              enabledThumbRadius: 8,
                            ),
                          ),
                          child: Slider(
                            min: 0.0,
                            max: audioState.duration.inMilliseconds.toDouble(),
                            value: audioState.position.inMilliseconds
                                .toDouble()
                                .clamp(
                                  0.0,
                                  audioState.duration.inMilliseconds.toDouble(),
                                ),
                            onChanged: (value) {
                              audioController.seekTo(
                                Duration(milliseconds: value.toInt()),
                              );
                            },
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
            ],
          ),
          if (_showScrollIcon)
            Positioned(
              right: 16,
              bottom: widget.isVideoAvailable == false ? 90 : 16,
              child: FloatingActionButton.small(
                onPressed: () {
                  _scrollController.animateTo(
                    0,
                    duration: const Duration(milliseconds: 500),
                    curve: Curves.easeInOut,
                  );
                },
                backgroundColor: AppColors.primary,
                child: const Icon(Icons.arrow_upward, color: Colors.white),
              ),
            ),
        ],
      ),
    );
  }

  PopupMenuItem<double> _buildSpeedMenuItem(double speed) {
    return PopupMenuItem(
      value: speed,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 4),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.speed, size: 18, color: AppColors.primary),
            const SizedBox(width: 8),
            Text(
              '${speed}x',
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w500,
                color: AppColors.primary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class ReferenceBottomSheet extends StatefulWidget {
  final String title;
  final String reference;
  final int classNo;
  final double fontSize;

  const ReferenceBottomSheet({
    super.key,
    required this.title,
    required this.reference,
    required this.classNo,
    this.fontSize = 16,
  });

  @override
  State<ReferenceBottomSheet> createState() => _ReferenceBottomSheetState();
}

class _ReferenceBottomSheetState extends State<ReferenceBottomSheet> {
  late double fontSize;

  @override
  void initState() {
    super.initState();
    fontSize = widget.fontSize;
  }

  @override
  Widget build(BuildContext context) {
    return DraggableScrollableSheet(
      expand: false,
      initialChildSize: 0.6,
      maxChildSize: 0.9,
      minChildSize: 0.4,
      builder: (context, scrollController) {
        return SafeArea(
          child: Container(
            decoration: const BoxDecoration(
              color: Color(0xFFF8F9FA),
              borderRadius: BorderRadius.vertical(top: Radius.circular(25)),
            ),
            child: Column(
              children: [
                // Header Section
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        AppColors.primary,
                        AppColors.primary.withValues(alpha: 0.8),
                      ],
                    ),
                    borderRadius: const BorderRadius.only(
                      topLeft: Radius.circular(25),
                      topRight: Radius.circular(25),
                    ),
                  ),
                  child: Column(
                    children: [
                      // Handle bar
                      Container(
                        width: 40,
                        height: 4,
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.5),
                          borderRadius: BorderRadius.circular(2),
                        ),
                      ),
                      const SizedBox(height: 16),

                      // Title Row
                      Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 6,
                            ),
                            decoration: BoxDecoration(
                              color: Colors.white.withValues(alpha: 0.2),
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Text(
                              'Class ${widget.classNo}',
                              style: const TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.w600,
                                fontSize: 14,
                              ),
                            ),
                          ),
                          const Spacer(),

                          // Font Size Control
                          Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Container(
                                decoration: BoxDecoration(
                                  color: Colors.white.withValues(alpha: 0.1),
                                  borderRadius: BorderRadius.circular(20),
                                ),
                                child: IconButton(
                                  onPressed:
                                      fontSize > 14
                                          ? () {
                                            setState(() {
                                              fontSize = fontSize - 1;
                                            });
                                          }
                                          : null,
                                  icon: const Icon(
                                    Icons.text_decrease,
                                    color: Colors.white,
                                    size: 18,
                                  ),
                                ),
                              ),
                              const SizedBox(width: 8),
                              Container(
                                decoration: BoxDecoration(
                                  color: Colors.white.withValues(alpha: 0.1),
                                  borderRadius: BorderRadius.circular(20),
                                ),
                                child: IconButton(
                                  onPressed:
                                      fontSize < 24
                                          ? () {
                                            setState(() {
                                              fontSize = fontSize + 1;
                                            });
                                          }
                                          : null,
                                  icon: const Icon(
                                    Icons.text_increase,
                                    color: Colors.white,
                                    size: 18,
                                  ),
                                ),
                              ),
                            ],
                          ),

                          const SizedBox(width: 8),

                          // Share Button
                          Container(
                            decoration: BoxDecoration(
                              color: Colors.white.withValues(alpha: 0.1),
                              borderRadius: BorderRadius.circular(25),
                            ),
                            child: IconButton(
                              icon: const Icon(
                                Icons.share,
                                size: 20,
                                color: Colors.white,
                              ),
                              onPressed: () async {
                                String plainText =
                                    widget.reference
                                        .replaceAll(
                                          RegExp(
                                            r'<style[^>]*>[\s\S]*?<\/style>',
                                            multiLine: true,
                                          ),
                                          '',
                                        )
                                        .replaceAll(
                                          RegExp(
                                            r'[a-zA-Z0-9\.\#\s,\-_:]+{[^}]*}',
                                            multiLine: true,
                                          ),
                                          '',
                                        )
                                        .replaceAll(RegExp(r'<[^>]*>'), '')
                                        .replaceAll('&nbsp;', ' ')
                                        .replaceAll('&zwnj;', '')
                                        .replaceAll('&amp;', '&')
                                        .replaceAll('&lt;', '<')
                                        .replaceAll('&gt;', '>')
                                        .replaceAll('&quot;', '"')
                                        .replaceAll(RegExp(r'\s+'), ' ')
                                        .replaceAll(RegExp(r'\n\s*\n'), '\n\n')
                                        .trim();
                                await Clipboard.setData(
                                  ClipboardData(text: plainText),
                                );
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(
                                    content: Text('Copied to clipboard'),
                                  ),
                                );
                              },
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 12),

                      Text(
                        widget.title,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                          color: Colors.white,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
                ),

                // Content Section
                Expanded(
                  child: Container(
                    padding: const EdgeInsets.all(20),
                    child: Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(16),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.grey.withValues(alpha: 0.08),
                            blurRadius: 12,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: SingleChildScrollView(
                        controller: scrollController,
                        padding: const EdgeInsets.all(20),
                        child: Html(
                          data: widget.reference,
                          style: {
                            "body": Style(
                              fontSize: FontSize(fontSize),
                              color: Colors.black87,
                              lineHeight: const LineHeight(1.6),
                              margin: Margins.zero,
                              padding: HtmlPaddings.zero,
                            ),
                            "p": Style(margin: Margins.only(bottom: 12)),
                            "h1, h2, h3, h4, h5, h6": Style(
                              color: AppColors.primary,
                              fontWeight: FontWeight.w600,
                            ),
                          },
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
