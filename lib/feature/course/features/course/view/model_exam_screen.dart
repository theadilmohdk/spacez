import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:peace_radio/feature/course/core/provider/audi_play_provider.dart';
import 'package:peace_radio/feature/course/core/provider/audio_state.dart';
import 'package:peace_radio/feature/course/core/theme/app_color.dart';
import 'package:peace_radio/feature/course/core/widget/app_app_bar.dart';
import 'package:peace_radio/feature/course/core/widget/error_widget.dart';
import 'package:peace_radio/feature/course/core/widget/my_button.dart';
import 'package:peace_radio/feature/course/features/course/model/questions.dart';
import 'package:peace_radio/feature/course/features/course/repository/course_repository.dart';
import 'package:peace_radio/feature/course/features/course/viewmodel/count_down_provider.dart';
import 'package:peace_radio/feature/course/features/course/viewmodel/course_provider.dart';
import 'package:peace_radio/feature/course/utils/constant/default.dart';
import 'package:peace_radio/feature/course/utils/helper/helper.dart';

import 'exam_sucess_screen.dart';

class ModelExamScreen extends ConsumerStatefulWidget {
  final int moduleId;
  final int courseId;
  final String title;
  final String type;
  final int duration;

  const ModelExamScreen({
    required this.moduleId,
    required this.courseId,
    required this.title,
    required this.type,
    required this.duration,
    super.key,
  });

  static const String route = '/model-exam-screen';

  @override
  ConsumerState<ModelExamScreen> createState() => _ModelExamScreenState();
}

class _ModelExamScreenState extends ConsumerState<ModelExamScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _blinkController;
  late Animation<double> _blinkAnimation;

  final ScrollController scrollController = ScrollController();

  late List<GlobalKey> questionKeys;
  List<int> questionNumbers = [];

  Map<String, String> selectedOptions = {};

  Future<bool> _showExitDialog() async {
    return await showDialog<bool>(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Exit Exam'),
          content: const Text(
            'Are you sure you want to exit the exam? Your progress will be lost.',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(false),
              child: const Text('Cancel'),
            ),
            TextButton(
              onPressed: () {
                // Stop timer when exiting
                ref
                    .read(
                  countdownProvider(
                    Duration(minutes: widget.duration),
                  ).notifier,
                )
                    .timer
                    ?.cancel();
                _blinkController.stop();
                Navigator.of(context).pop(true);
              },
              style: TextButton.styleFrom(
                foregroundColor: Colors.red,
              ),
              child: const Text('Exit'),
            ),
          ],
        );
      },
    ) ?? false;
  }

  @override
  void initState() {

    ref.listenManual<AsyncValue>(
      moduleQuestionProvider(widget.moduleId),
          (prev, next) {
        next.whenData((value) {
          if (value.isEmpty) return;

          final json = List<Map<String, dynamic>>.from(value['questions']);
          final data = json.map((e) => CourseQuestionModel.fromJson(e)).toList();

          selectedOptions.clear();
          questionNumbers.clear();

          for (int i = 0; i < data.length; i++) {
            final answer = data[i].answer;
            if (answer != null && answer != "0") {
              selectedOptions[data[i].id.toString()] = answer;
              questionNumbers.add(i + 1);
            }
          }

          if (mounted) setState(() {});
        });
      },
    );

    _blinkController = AnimationController(
      duration: const Duration(milliseconds: 500),
      vsync: this,
    )..repeat(reverse: true);
    _blinkAnimation = Tween<double>(
      begin: 1.0,
      end: 0.0,
    ).animate(_blinkController);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final questions = ref.watch(moduleQuestionProvider(widget.moduleId));
    final audioState = ref.watch(audioPlayerProvider);
    final audioController = ref.read(audioPlayerProvider.notifier);

    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) async {
        if (!didPop) {
          final shouldExit = await _showExitDialog();
          if (shouldExit && context.mounted) {
            Navigator.of(context).pop();
          }
        }
      },
      child: Scaffold(
        appBar: PreferredSize(
          preferredSize: const Size.fromHeight(130),
          child: AppAppBar(
            title: "${widget.type} ${widget.title}",
            showBack: true,
            onPressed: () async {
              final shouldExit = await _showExitDialog();
              if (shouldExit && context.mounted) {
                Navigator.of(context).pop();
              }
            },
            action: Padding(
              padding: const EdgeInsets.all(10.0),

              // app bar timer
              child: Consumer(
                builder: (context, ref, child) {
                  final timer = ref.watch(
                    countdownProvider(Duration(minutes: widget.duration)),
                  );
                  final containerColor = _getContainerColor(timer);
                  final isBlinking = timer.inMinutes <= 5;

                  return AnimatedBuilder(
                    animation: _blinkAnimation,
                    builder: (context, child) {
                      return Opacity(
                        opacity: isBlinking ? _blinkAnimation.value : 1.0,
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 5,
                          ),
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                            borderRadius: Default.borderRadius8,
                            color: containerColor,
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(Icons.timer, color: _getTextColor(timer)),
                              const SizedBox(width: 10),
                              Text(
                                _formatDuration(timer),
                                style: TextStyle(
                                  fontSize: 16,
                                  color: _getTextColor(timer),
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  );
                },
              ),
            ),
          ),
        ),

        body: SafeArea(
          child: questions.when(
            data: (response) {
              if (response.isEmpty) {
                return const Center(
                  child: Text('No Question Available at this moment'),
                );
              } else {
                final json = List<Map<String, dynamic>>.from(
                  response['questions'],
                );
                final data = List<CourseQuestionModel>.from(
                  json.map((e) => CourseQuestionModel.fromJson(e)),
                );
                questionKeys = List.generate(data.length, (_) => GlobalKey());

                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 12.0,vertical: 10),
                  child: CustomScrollView(
                    slivers: [
                      SliverAppBar(
                        pinned: true,
                        automaticallyImplyLeading: false,
                        elevation: 0,
                        scrolledUnderElevation: 0,
                        title: SingleChildScrollView(
                          controller: scrollController,
                          scrollDirection: Axis.horizontal,
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: List.generate(
                              data.length,
                                  (index) => Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: GestureDetector(
                                  onTap: () {
                                    Scrollable.ensureVisible(
                                      questionKeys[index].currentContext!,
                                      duration: const Duration(milliseconds: 400),
                                      curve: Curves.bounceIn,
                                    );
                                  },
                                  child: CircleAvatar(
                                    backgroundColor:
                                    questionNumbers.contains(index + 1)
                                        ? AppColors.secondary
                                        : Colors.grey,
                                    child: Text(
                                      '${index + 1}',
                                      style: const TextStyle(
                                        color: AppColors.onPrimary,
                                        fontSize: 20,
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                      SliverToBoxAdapter(
                        child: Padding(
                          padding: const EdgeInsets.symmetric(vertical: 10.0),
                          child: Column(
                            children: List.generate(data.length, (index) {
                              return Card(
                                key: questionKeys[index],
                                child: Padding(
                                  padding: const EdgeInsets.all(10.0),
                                  child: Column(
                                    children: [
                                      Row(
                                        mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                        children: [
                                          Container(
                                            height: 35,
                                            width: 35,
                                            alignment: Alignment.center,
                                            decoration: BoxDecoration(
                                              color: AppColors.secondary,
                                              borderRadius: BorderRadius.circular(12),
                                              gradient: LinearGradient(
                                                colors: [
                                                  AppColors.primary,
                                                  AppColors.primary.withValues(alpha: 0.7),
                                                ],
                                              ),
                                              boxShadow: [
                                                BoxShadow(
                                                  color: AppColors.primary.withValues(
                                                    alpha: 0.3,
                                                  ),
                                                  blurRadius: 8,
                                                  offset: const Offset(0, 2),
                                                ),
                                              ],
                                            ),
                                            child: Text(
                                              '${index + 1}',
                                              style: const TextStyle(
                                                color: AppColors.onPrimary,
                                              ),
                                            ),
                                          ),
                                          if (data[index].questionAudio != null)
                                            Container(
                                              decoration: BoxDecoration(
                                                color: AppColors.primary.withValues(
                                                  alpha: 0.1,
                                                ),
                                                borderRadius: BorderRadius.circular(25),
                                              ),
                                              child: IconButton(
                                                onPressed: () async {
                                                  if (audioState.state ==
                                                      AudioPlayerState.playing) {
                                                    await audioController.stop();
                                                  } else {
                                                    await audioController.playAudio(
                                                      data[index].questionAudioUrl!,
                                                      data[index].question ??
                                                          'Question${index + 1}',
                                                    );
                                                  }
                                                },
                                                icon: Icon(
                                                  audioState.state ==
                                                      AudioPlayerState
                                                          .playing &&
                                                      audioState.currentUrl ==
                                                          data[index]
                                                              .questionAudioUrl
                                                      ? CupertinoIcons.pause_circle
                                                      : CupertinoIcons.play_circle,
                                                  color: AppColors.primary,
                                                ),
                                              ),
                                            ),
                                        ],
                                      ),
                                      Container(
                                        margin: const EdgeInsets.only(top: 5),
                                        width: double.infinity,
                                        padding: const EdgeInsets.all(16),
                                        decoration: BoxDecoration(
                                          color: Colors.grey[50],
                                          borderRadius: BorderRadius.circular(12),
                                          border: Border.all(color: Colors.grey[200]!),
                                        ),
                                        child: Text(
                                          '${data[index].question}',
                                          style: const TextStyle(fontSize: 16),
                                        ),
                                      ),
                                      ...List.generate(
                                        data[index].options.length,
                                            (opt) {
                                          final item = data[index].options[opt];
                                          return RadioListTile(
                                            activeColor: AppColors.primary,
                                            value: item.optionId.toString(),
                                            groupValue:
                                            selectedOptions[data[index].id
                                                .toString()],
                                            title: Text("${optionAlphabets[opt % optionAlphabets.length]}) ${item.option ?? ''}"),
                                            onChanged: (value) {
                                              saveAnswer(questionId: data[index].id??0, optionId: item.optionId??0);
                                              setState(() {
                                                questionNumbers.add(index + 1);
                                                selectedOptions[data[index].id
                                                    .toString()] =
                                                    value ?? '';
                                                scrollController.position
                                                    .animateTo(
                                                  (index) * 50,
                                                  duration: const Duration(
                                                    milliseconds: 400,
                                                  ),
                                                  curve: Curves.bounceOut,
                                                );
                                              });
                                            },
                                          );
                                        },
                                      ),
                                    ],
                                  ),
                                ),
                              );
                            }),
                          ),
                        ),
                      ),
                      SliverToBoxAdapter(
                        child: Column(
                          children: [
                            Text(
                              'Questions answered: ${selectedOptions.length} out of ${data.length}',
                              style: const TextStyle(
                                fontSize: 16,
                                color: AppColors.primaryGrey,
                                fontWeight: FontWeight.w400,
                              ),
                            ),
                            const SizedBox(height: 10),
                            MyButton(
                              onTap: () async {
                                final List<Map<String, dynamic>> answers =
                                selectedOptions.entries.map((entry) {
                                  return {
                                    'course_question_id': entry.key,
                                    'option_id': entry.value,
                                  };
                                }).toList();
                                ref
                                    .read(
                                  countdownProvider(
                                    Duration(minutes: widget.duration),
                                  ).notifier,
                                )
                                    .timer
                                    ?.cancel();
                                _blinkController.stop();
                                var result = await ref
                                    .read(courseRepositoryProvider)
                                    .submitClassTest(
                                  moduleId: widget.moduleId,
                                  courseId: widget.courseId,
                                  type: widget.type,
                                  answers: answers,
                                );
                                result.when(
                                  success: (data) {
                                    Navigator.pushReplacement(
                                      context,
                                      MaterialPageRoute(
                                        builder:
                                            (context) => ExamSuccessScreen(
                                          data: data,
                                          isParentReview:
                                          widget.type == 'Review',
                                        ),
                                      ),
                                    );
                                    ref.invalidate(courseProvider);
                                  },
                                  failure: (error) {
                                    Helper.showSheet(
                                        message: error,
                                        failure: true
                                    );
                                  },
                                );
                              },
                              label: 'Submit',
                            ),
                            const SizedBox(height: 25),
                          ],
                        ),
                      ),
                    ],
                  ),
                );
              }
            },
            error:
                (error, stackTrace) =>
                MyErrorWidget(height: 250, error: error.toString(), onRetry: () {
                  ref.invalidate(
                    moduleQuestionProvider(widget.moduleId),
                  );
                },),
            loading:
                () => const Center(child: CircularProgressIndicator.adaptive()),
          ),
        ),
      ),
    );
  }

  List<String> optionAlphabets = ['a', 'b', 'c', 'd', 'e', 'f'];

  String _formatDuration(Duration duration) {
    String hours = duration.inHours.toString().padLeft(2, '0');
    String minutes = (duration.inMinutes.remainder(
      60,
    )).toString().padLeft(2, '0');
    String seconds = (duration.inSeconds.remainder(
      60,
    )).toString().padLeft(2, '0');
    return "$hours:$minutes:$seconds";
  }

  Color _getContainerColor(Duration duration) {
    if (duration.inMinutes <= 5) {
      return Colors.red.shade100;
    } else if (duration.inMinutes <= 60) {
      return Colors.orange.shade100;
    } else {
      return Colors.blue.shade50;
    }
  }

  Color _getTextColor(Duration duration) {
    if (duration.inMinutes <= 5) {
      return Colors.red;
    } else if (duration.inMinutes <= 60) {
      return Colors.orange;
    } else {
      return Colors.blue;
    }
  }

  Future<void> saveAnswer({required int questionId, required int optionId}) async {
    await ref.read(courseRepositoryProvider).saveQuestionAnswer(
      questionId: questionId,
      optionId: optionId,
      moduleId: widget.moduleId,
      courseId: widget.courseId,
    );
  }

  @override
  void dispose() {
    _blinkController.dispose();
    scrollController.dispose();
    super.dispose();
  }
}