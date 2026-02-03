import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:peace_radio/feature/course/core/provider/audi_play_provider.dart';
import 'package:peace_radio/feature/course/core/provider/video_provider.dart';
import 'package:peace_radio/feature/course/core/theme/app_color.dart';
import 'package:peace_radio/feature/course/core/widget/my_button.dart';
import 'package:peace_radio/feature/course/features/course/model/assignment.dart';
import 'package:peace_radio/feature/course/features/course/model/module.dart';
import 'package:peace_radio/feature/course/features/course/repository/course_repository.dart';
import 'package:peace_radio/feature/course/features/course/view/assignment_screen.dart';
import 'package:peace_radio/feature/course/features/course/view/model_exam_screen.dart';
import 'package:peace_radio/feature/course/features/course/viewmodel/reference_notifier.dart';
import 'package:peace_radio/feature/course/features/course/widget/floating_audio_player.dart';
import 'package:peace_radio/feature/course/features/course/widget/live_next_course_active.dart';
import 'package:peace_radio/feature/course/features/course/widget/module_question_sheet.dart';
import 'package:peace_radio/feature/course/utils/constant/app_strings.dart';
import 'package:peace_radio/feature/course/utils/constant/default.dart';
import 'package:peace_radio/feature/course/utils/helper/helper.dart';

class ModuleTabView extends StatefulWidget {
  final List<CourseModuleModel> modules;
  final List<CourseAssignmentModel> assignments;
  final List<CourseAssignmentSubmittedModel> submittedAssignments;
  final bool isEnrolled;
  final bool isExclusive;
  final bool isCompleted;
  final String? logo;
  final int courseId;
  final int lastInActiveModuleId;
  final String courseName;
  final DateTime endDate;
  final Map<String, dynamic>? modelExamInstructions;
  final Map<String, dynamic>? finalExamInstructions;

  const ModuleTabView({
    super.key,
    required this.modules,
    required this.isEnrolled,
    required this.isExclusive,
    required this.isCompleted,
    required this.logo,
    required this.courseId,
    required this.lastInActiveModuleId,
    required this.assignments,
    required this.submittedAssignments,
    required this.courseName,
    required this.endDate,
    this.modelExamInstructions,
    this.finalExamInstructions,
  });

  @override
  State<ModuleTabView> createState() => _ModuleTabViewState();
}

class _ModuleTabViewState extends State<ModuleTabView> {
  int? selectedIndex;
  double fontSize = 16;

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      padding: EdgeInsets.zero,
      separatorBuilder: (context, index) => const SizedBox(height: 8),
      itemCount:
          widget.modules.length + (widget.assignments.isNotEmpty ? 1 : 0) + 1,
      itemBuilder: (context, index) {
        if (index < widget.modules.length) {
          final module = widget.modules[index];
          return Column(
            children: [
              ListTile(
                shape: RoundedRectangleBorder(
                  borderRadius: Default.borderRadius8,
                ),
                tileColor:
                    widget.modules[index].isActive!
                        ? Colors.white
                        : Colors.grey.shade100,
                onTap: () {
                  if (!widget.isEnrolled) {
                    Helper.showSheet(
                      message: AppStrings.pleaseEnrollCourse,
                      icon: Icons.circle_notifications_outlined,
                      color: Colors.orange,
                    );
                    return;
                  } else if (!widget.isExclusive && Helper.isDateAfter(
                        DateTime.tryParse(
                          widget.modules[index].startTime ?? '',
                        ),
                      )) {
                    if (widget.modules[index].moduleType == 'Final') {
                      Helper.showSheet(
                        message: AppStrings.finalExamNotAvailable,
                        icon: Icons.circle_notifications_outlined,
                        color: Colors.orange,
                      );
                      return;
                    }
                    if (widget.modules[index].moduleType == 'Model') {
                      Helper.showSheet(
                        message: AppStrings.modelExamNotAvailable,
                        icon: Icons.circle_notifications_outlined,
                        color: Colors.orange,
                      );
                      return;
                    }
                    Helper.showSheet(
                      message: AppStrings.liveClassNotStartWarning,
                      icon: Icons.circle_notifications_outlined,
                      color: Colors.orange,
                    );
                    return;
                  } else if (widget.modules[index].isActive == false &&
                      widget.modules[index].moduleType == "Model") {
                    Helper.showSheet(
                      message: AppStrings.modelExamNotAvailable,
                      icon: Icons.circle_notifications_outlined,
                      color: Colors.orange,
                    );
                    return;
                  } else if (widget.modules[index].isActive == false &&
                      widget.modules[index].moduleType == "Final") {
                    Helper.showSheet(
                      message: AppStrings.finalExamNotAvailable,
                      icon: Icons.circle_notifications_outlined,
                      color: Colors.orange,
                    );
                    return;
                  } else if (widget.modules[index].isActive == false &&
                      widget.modules[index].moduleType == "Review") {
                    Helper.showSheet(
                      message: AppStrings.notAvailable,
                      icon: Icons.circle_notifications_outlined,
                      color: Colors.orange,
                    );
                    return;
                  } else if (widget.modules[index].isActive == false) {
                    Helper.showSheet(
                      message: AppStrings.classStartWarning,
                      icon: Icons.circle_notifications_outlined,
                      color: Colors.orange,
                    );
                    return;
                  } else {
                    setState(() {
                      selectedIndex = selectedIndex == index ? null : index;
                    });

                    /// ONLY IF EXAM LIKE MODEL OR FINAL
                    if (module.moduleType == 'Model' ||
                        module.moduleType == 'Final') {
                      DateTime targetTime = DateTime.parse(
                        module.startTime ?? '12-5-2025',
                      );
                      final duration = targetTime.difference(DateTime.now());
                      if (module.moduleType == 'Final' &&
                          !widget.isExclusive &&
                          !duration.isNegative) {
                        return;
                      }

                      modelExamBottomSheet(
                        courseName: widget.courseName,
                        classNo: module.moduleNo ?? 0,
                        moduleId: module.moduleId ?? 0,
                        courseId: module.coursesMasterId ?? 0,
                        title: module.className ?? 'Exam',
                        type: module.moduleType ?? '',
                        examStatus: module.examstatus ?? '',
                      );
                    }

                    /// FOR PARENT REVIEWS
                    if (module.moduleType == 'Review') {
                      // if(module.examstatus != 'notAnswered') {
                      //   Toast.show(message: 'Already Submitted');
                      //   return;
                      // }
                      Default.defaultBottomSheet(
                        context: context,
                        initial: 0.6,
                        child: ModuleQuestionSheetWidget(
                          courseName: widget.courseName,
                          classNo: module.moduleNo ?? 1,
                          isLive: widget.isExclusive == false,
                          moduleId: module.moduleId ?? 0,
                          courseId: widget.courseId,
                          title: module.className ?? '',
                          isFeature: false,
                          type: module.moduleType ?? 'Class',
                          endDate: widget.endDate,
                        ),
                      );
                    }
                  }
                },
                leading: Card(
                  elevation: 0,
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: CachedNetworkImage(
                      imageUrl:
                          module.logoImageUrl != false
                              ? module.logoImageUrl
                              : widget.logo ??
                                  'https://prmsv2.peaceradio.com/course/course_type/annoor_logo.png',
                      height: 35,
                      width: 35,
                      fit: BoxFit.contain,
                    ),
                  ),
                ),
                title: Text(
                  getModuleTitle(
                    module.className ?? 'No Title',
                    module.moduleType ?? '',
                  ),
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                  ),
                  overflow: TextOverflow.ellipsis,
                  maxLines: 2,
                ),
                subtitle: getModuleSubtitle(
                  moduleType: module.moduleType ?? '',
                  isLive: widget.isExclusive == false,
                  isActive: widget.modules[index].isActive == true,
                  examStatus: module.examstatus ?? '',
                  startTime: module.startTime,
                  moduleNo: module.moduleNo ?? 1,
                  moduleId: module.moduleId ?? 1,
                ),
                trailing: const Icon(Icons.arrow_drop_down),
              ),
              if (selectedIndex == index &&
                  module.moduleType != 'Model' &&
                  module.moduleType != 'Final') ...[
                contentRow(module: module),
              ],
            ],
          );
        } else if (widget.assignments.isNotEmpty &&
            index == widget.modules.length) {
          return ListTile(
            shape: RoundedRectangleBorder(borderRadius: Default.borderRadius8),
            tileColor: Colors.white,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder:
                      (_) => AssignmentScreen(
                        assignments: widget.assignments,
                        submittedAssignments: widget.submittedAssignments,
                        courseId: widget.courseId,
                      ),
                ),
              );
            },
            leading: Card(
              elevation: 0,
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: CachedNetworkImage(
                  imageUrl:
                      widget.logo ??
                      'https://prmsv2.peaceradio.com/course/course_type/annoor_logo.png',
                  height: 35,
                  width: 35,
                  fit: BoxFit.contain,
                ),
              ),
            ),
            title: Text('Assignments (${widget.assignments.length})'),
            subtitle: const SizedBox.shrink(),
            trailing: const Icon(Icons.arrow_drop_down),
          );
        } else if (widget.assignments.isEmpty &&
            index == widget.modules.length) {
          return SizedBox(height: MediaQuery.sizeOf(context).height * 0.1);
        } else {
          return SizedBox(height: MediaQuery.sizeOf(context).height * 0.1);
        }
      },
    );
  }

  // ONLY FOR CLASS NOT INCLUDE MODEL FINAL ASSIGNMENT AND REVIEW
  Widget contentRow({required CourseModuleModel module}) {
    return Consumer(
      builder: (context, ref, child) {
        final audioController = ref.read(audioPlayerProvider.notifier);

        return Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  iconButton(
                    icon: Icons.play_circle_outline,
                    title: 'Video',
                    onTap:
                        module.reference != null &&
                                module.reference?.classYoutubeLink != false &&
                                module.reference?.classVideoLink != null
                            ? () {
                              WidgetsBinding.instance.addPostFrameCallback((_) {
                                if (mounted) {
                                  ref
                                      .read(youtubePlayerProvider.notifier)
                                      .changeVideo(
                                        module.reference!.classYoutubeLink
                                            .toString(),
                                      );
                                }
                              });
                            }
                            : null,
                  ),
                  iconButton(
                    icon: Icons.music_note,
                    title: 'Audio',
                    onTap:
                        module.reference != null &&
                                module.reference?.classAudioUrl != false &&
                                module.reference?.classAudioUrl != null
                            ? () {
                              audioController.playAudio(
                                module.reference!.classAudioUrl!,
                                module.className ?? 'Module',
                              );
                              ref.read(moduleAudioPlayState.notifier).state = {
                                'class_no': 'Class ${module.moduleNo}',
                                'class_name': '${module.className}',
                                'course_id': '${module.coursesMasterId}',
                              };
                            }
                            : null,
                  ),
                  iconButton(
                    icon: Icons.article_outlined,
                    title: 'Reference',
                    onTap:
                        module.reference != null &&
                                    module.reference?.referenceText != null &&
                                module.reference!.referenceText!.isNotEmpty
                            ? () {
                              ref.read(referenceNotifier.notifier).state =
                                  module;
                              // Get.to(()=> ReferenceBottomSheetWithAudio(
                              //   initialFontSize: fontSize,
                              //   module: module,
                              //   isVideoAvailable: module.reference?.classYoutubeLink != false,
                              //   audioUrl: module.reference?.classAudioUrl != false ? "${module.reference?.classAudioUrl}" : null,
                              // ));
                              // final currentVideo = ref.read(youtubePlayerProvider);
                              // if (currentVideo != null) {
                              //   ref.read(floatingVideoProvider.notifier).showFloatingVideo(currentVideo);
                              // }
                              // showModalBottomSheet(
                              //   context: context,
                              //   isScrollControlled: true,
                              //   builder: (context) {
                              //     return ReferenceBottomSheetWithAudio(
                              //       module: module,
                              //       initialFontSize: fontSize,
                              //       onFontSizeChanged: (size) {
                              //         setState(() {
                              //           fontSize = size;
                              //         });
                              //       },
                              //     );
                              //   },
                              // );
                            } : null,
                  ),
                  iconButton(
                    icon: Icons.quiz_outlined,
                    title: 'Class Test',
                    onTap:
                        () => Default.defaultBottomSheet(
                          context: context,
                          initial: 0.6,
                          child: ModuleQuestionSheetWidget(
                            courseName: widget.courseName,
                            classNo: module.moduleNo ?? 1,
                            isLive: widget.isExclusive == false,
                            moduleId: module.moduleId ?? 0,
                            courseId: widget.courseId,
                            title: module.className ?? '',
                            isFeature: false,
                            type: module.moduleType ?? 'Class',
                            endDate: widget.endDate,
                          ),
                        ),
                  ),
                ],
              ),
              // if ((audioState.state == AudioPlayerState.playing || audioState.state == AudioPlayerState.paused) && audioState.currentUrl == module.reference!.classAudioUrl)
              //   Column(
              //     children: [
              //       Slider(
              //         min: 0.0,
              //         max: audioState.duration.inMilliseconds.toDouble(),
              //         value: audioState.position.inMilliseconds.toDouble(),
              //         onChanged: (value) {
              //           audioController.seekTo(
              //             Duration(milliseconds: value.toInt()),
              //           );
              //         },
              //       ),
              //       Row(
              //         mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              //         children: [
              //           Text("${formatDuration(audioState.position)}/${formatDuration(audioState.duration)}"),
              //           IconButton(
              //             icon: const Icon(Icons.replay_5),
              //             onPressed: () {
              //               audioController.seekBackward();
              //             },
              //           ),
              //           IconButton(
              //             onPressed: () {
              //               if (audioState.state == AudioPlayerState.playing && audioState.currentUrl == module.reference!.classAudioUrl) {
              //                 audioController.pause();
              //               } else if (audioState.state == AudioPlayerState.paused && audioState.currentUrl == module.reference!.classAudioUrl) {
              //                 audioController.resume();
              //               }
              //             },
              //             icon: Icon(
              //               (audioState.state == AudioPlayerState.playing || audioState.state != AudioPlayerState.paused) && audioState.currentUrl == module.reference!.classAudioUrl
              //                   ? CupertinoIcons.pause_circle
              //                   : CupertinoIcons.play_circle,
              //             ),
              //           ),
              //           PopupMenuButton<double>(
              //             icon: const Icon(Icons.speed),
              //             onSelected: (value) {
              //               audioController.setSpeed(value);
              //             },
              //             itemBuilder: (context) => [
              //               _buildMenuItem(0.5),
              //               _buildMenuItem(1.0),
              //               _buildMenuItem(1.5),
              //               _buildMenuItem(2.0),
              //             ],
              //           ),
              //           IconButton(
              //             onPressed: () {
              //               Share.share('Please hear ${module.reference?.classAudioUrl} from Peace Radio Course Learning',subject: '${module.className}');
              //             },
              //             icon: Icon(Icons.adaptive.share,size: 20,),
              //           ),
              //         ],
              //       ),
              //     ],
              //   ),
            ],
          ),
        );
      },
    );
  }

  // for live courses
  Color getExamStatusColor(String status, bool isActive) {
    if (status == 'onTime') {
      return Colors.green.shade500;
    } else if (status == 'correctTime') {
      return Colors.green.shade500;
    } else if (status == 'lateTime') {
      return Colors.amber.shade700;
    } else if (status == 'notAnswered' && isActive) {
      return Colors.red.shade600;
    } else {
      return Colors.grey.shade600;
    }
  }

  String getModuleTitle(String classTitle, String moduleType) {
    switch (moduleType) {
      case 'Model':
        return 'Model Exam';
      case 'Final':
        return 'Final Exam';
      default:
        return classTitle;
    }
  }

  Widget getModuleSubtitle({
    required String moduleType,
    required bool isLive,
    required bool isActive,
    required String examStatus,
    required String? startTime,
    required int moduleNo,
    required int moduleId,
  }) {
    if (moduleType == 'Model' || moduleType == 'Final') {
      // if(isLive){
      //   return Row(
      //     mainAxisAlignment: MainAxisAlignment.start,
      //     children: [
      //       if(widget.lastInActiveModuleId == moduleId) LiveNextCourseActive(startTime: startTime),
      //     ],
      //   );
      // }else{
      return Row(
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 2),
            decoration: BoxDecoration(
              borderRadius: Default.borderRadius5,
              color:
                  examStatus == 'notAnswered'
                      ? Colors.grey.shade600
                      : Colors.green.shade500,
            ),
            child: Text(
              examStatus == 'notAnswered' ? 'Pending' : 'Completed',
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(color: Colors.white),
            ),
          ),
          if (widget.lastInActiveModuleId != moduleId) ...[
            const SizedBox(width: 5),
            LiveNextCourseActive(startTime: startTime),
          ],
        ],
      );
      // }
    } else if (moduleType == 'Review') {
      return Row(
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 2),
            decoration: BoxDecoration(
              borderRadius: Default.borderRadius5,
              color:
                  examStatus == 'notAnswered'
                      ? Colors.grey.shade600
                      : Colors.green.shade500,
            ),
            child: Text(
              examStatus == 'notAnswered' ? 'Pending' : 'Completed',
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(color: Colors.white),
            ),
          ),
        ],
      );
    } else if (isLive) {
      return Row(
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 2),
            decoration: BoxDecoration(
              borderRadius: Default.borderRadius5,
              color: getExamStatusColor(examStatus, isActive),
            ),
            child: Text(
              'Class $moduleNo',
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(color: Colors.white),
            ),
          ),
          if (widget.lastInActiveModuleId == moduleId) const Spacer(),
          if (widget.lastInActiveModuleId == moduleId)
            LiveNextCourseActive(startTime: startTime),
        ],
      );
    } else {
      return Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
            decoration: BoxDecoration(
              borderRadius: Default.borderRadius5,
              color:
                  isActive && examStatus != 'notAnswered'
                      ? Colors.green.shade500
                      : Colors.grey.shade600,
            ),
            child: Text(
              'Class $moduleNo',
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(color: Colors.white),
            ),
          ),
        ],
      );
    }
  }

  Widget iconButton({
    required VoidCallback? onTap,
    required IconData icon,
    required String title,
  }) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        FilledButton(
          onPressed: onTap,
          style: FilledButton.styleFrom(
            backgroundColor: Colors.green.shade50,
            foregroundColor: AppColors.secondaryAccent,
            shape: RoundedRectangleBorder(borderRadius: Default.borderRadius8),
            fixedSize: const Size(20, 20),
            alignment: Alignment.center,
          ),
          child: Icon(icon),
        ),
        Text(title),
      ],
    );
  }

  void modelExamBottomSheet({
    required int moduleId,
    required int courseId,
    required String title,
    required String type,
    required String examStatus,
    required int classNo,
    required String courseName,
  }) {
    bool isExclusiveFinal = type == 'Final' && examStatus != 'notAnswered';

    String examTitle() {
      if (examStatus == 'notAnswered') {
        return AppStrings.startExam;
      } else if (examStatus != 'notAnswered' && type == 'Model') {
        return 'Re-Attempt Model Exam';
      } else if (isExclusiveFinal) {
        return 'Review Exam';
      } else {
        return AppStrings.startExam;
      }
    }

    if(type=="Model"){
      showModalBottomSheet(
        context: context,
        backgroundColor: AppColors.white,
        builder: (context) {
          return SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(18.0),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  widget.modelExamInstructions?['html'] != null
                      ? Html(data: widget.modelExamInstructions?['html'])
                      : const Text(AppStrings.modelExamReminderCondition),
                  const SizedBox(height: 12),
                  Consumer(
                    builder: (_,ref,_) {
                      return MyButton(
                        onTap: ()async {
                          try {
                            final response = await ref.read(courseRepositoryProvider).startExam(moduleId);
                            // IF EXAM STAT THEN GO TO EXAM PAGE
                            if (response['status'] == true) {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => ModelExamScreen(
                                    moduleId: moduleId,
                                    courseId: courseId,
                                    title: title,
                                    duration:
                                    response['duration'] ?? 120,
                                    type: type,
                                  ),
                                ),
                              );
                            }
                          } catch (e) {
                            Helper.showSheet(
                              message: e.toString(),
                              failure: true,
                            );
                          }
                          // Default.defaultBottomSheet(
                          //   context: context,
                          //   initial: 0.6,
                          //   child: ModuleQuestionSheetWidget(
                          //     courseName: courseName,
                          //     classNo: classNo,
                          //     isLive: widget.isExclusive == false,
                          //     moduleId: moduleId,
                          //     courseId: widget.courseId,
                          //     title: title,
                          //     isFeature: false,
                          //     type: type,
                          //     endDate: widget.endDate,
                          //   ),
                          // );
                        },
                        label: 'Start Exam',
                      );
                    }
                  )
                ],
              ),
            ),
          );
        },
      );
      return;
    }

    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.white,
      builder: (context) {
        return SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(20.0),
            child:
                // widget.isCompleted && type == "Model"
                //     ? Column(
                //       mainAxisSize: MainAxisSize.min,
                //       spacing: 10,
                //       children: [
                //         CircleAvatar(
                //           backgroundColor: Colors.red.shade100,
                //           child: const Icon(CupertinoIcons.clear_circled),
                //         ),
                //         const Text(
                //           'മോഡൽ പരീക്ഷ എഴുതാനുള്ള സമയം അവസാനിച്ചിരിക്കുന്നു',
                //           textAlign: TextAlign.center,
                //           style: TextStyle(
                //             fontWeight: FontWeight.bold,
                //             fontSize: 16,
                //           ),
                //         ),
                //       ],
                //     )
                //     :
                Column(
                      mainAxisSize: MainAxisSize.min,
                      spacing: 10,
                      children: [
                        CircleAvatar(
                          backgroundColor: Colors.green.shade50,
                          child: const Icon(CupertinoIcons.stopwatch),
                        ),
                        isExclusiveFinal
                            ? const Text(
                              'Already Submitted Exam',
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                              ),
                            )
                            : Text(
                              _getExamInstructionTitle(type),
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                              ),
                            ),
                        isExclusiveFinal
                            ? const SizedBox.shrink() //Text('View Your Exam Result')
                            : _getExamInstruction(type),
                        Consumer(
                          builder: (context, ref, child) {
                            return MyButton(
                              onTap: () async {
                                if (isExclusiveFinal) {
                                  Navigator.pop(context);
                                  Default.defaultBottomSheet(
                                    context: context,
                                    initial: 0.6,
                                    child: ModuleQuestionSheetWidget(
                                      courseName: courseName,
                                      classNo: classNo,
                                      isLive: widget.isExclusive == false,
                                      moduleId: moduleId,
                                      courseId: widget.courseId,
                                      title: title,
                                      isFeature: false,
                                      type: type,
                                      endDate: widget.endDate,
                                    ),
                                  );
                                } else {
                                  try {
                                    final response = await ref
                                        .read(courseRepositoryProvider)
                                        .startExam(moduleId);
                                    // IF EXAM STAT THEN GO TO EXAM PAGE
                                    if (response['status'] == true) {
                                      Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                          builder:
                                              (context) => ModelExamScreen(
                                                moduleId: moduleId,
                                                courseId: courseId,
                                                title: title,
                                                duration:
                                                    response['duration'] ?? 120,
                                                type: type,
                                              ),
                                        ),
                                      );
                                    }
                                  } catch (e) {
                                    Helper.showSheet(
                                      message: e.toString(),
                                      failure: true,
                                    );
                                  }
                                }
                              },
                              label: examTitle(),
                            );
                          },
                        ),
                      ],
                    ),
          ),
        );
      },
    );
  }

  String _getExamInstructionTitle(String type) {
    if (type == 'Class') {
      return AppStrings.examReminder;
    } else if (type == 'Model') {
      if (widget.modelExamInstructions != null) {
        return widget.modelExamInstructions?['title'];
      } else {
        return AppStrings.examReminder;
      }
    } else if (type == 'Final') {
      if (widget.finalExamInstructions != null) {
        return widget.finalExamInstructions!['title'];
      } else {
        return AppStrings.examReminder;
      }
    } else {
      return AppStrings.examReminder;
    }
  }

  Widget _getExamInstruction(String type) {
    if (type == 'Class') {
      return const Text(AppStrings.finalExamReminderCondition);
    } else if (type == 'Model') {
      if (widget.modelExamInstructions != null) {
        return Html(data: widget.modelExamInstructions?['html']);
      } else {
        return const Text(AppStrings.finalExamReminderCondition);
      }
    } else if (type == 'Final') {
      if (widget.finalExamInstructions != null) {
        return Html(data: widget.finalExamInstructions!['html']);
      } else {
        return const Text(AppStrings.finalExamReminderCondition);
      }
    } else {
      return const Text(AppStrings.finalExamReminderCondition);
    }
  }
}
