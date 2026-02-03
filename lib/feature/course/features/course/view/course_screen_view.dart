import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:peace_radio/feature/course/features/course/model/assignment.dart';
import 'package:peace_radio/feature/course/features/course/model/final_exam_result.dart';
import 'package:peace_radio/feature/course/features/course/viewmodel/course_provider.dart';
import 'package:peace_radio/feature/course/features/course/viewmodel/floatinf_video_player.dart';
import 'package:peace_radio/feature/course/features/course/viewmodel/reference_notifier.dart';
import 'package:peace_radio/feature/course/features/course/widget/floating_audio_player.dart';
import 'package:peace_radio/feature/course/features/course/widget/floating_video_player.dart';
import 'package:peace_radio/feature/course/features/course/widget/reference_bottom_sheet.dart';
import 'package:peace_radio/feature/course/features/home/viewmodel/home_provider.dart';
import 'package:peace_radio/feature/course/utils/helper/helper.dart';
import 'package:youtube_player_flutter/youtube_player_flutter.dart';

import '../../../core/provider/video_provider.dart';
import '../../../core/theme/app_color.dart';
import '../../../core/widget/my_button.dart';
import '../../../utils/constant/default.dart';
import '../model/course_work.dart';
import '../model/late_exam_request.dart';
import '../model/module.dart';
import '../repository/course_repository.dart';
import '../widget/module_tab_view.dart';
import '../widget/over_view_tab_view.dart';
import '../widget/support_tab_view.dart';

class CourseScreenView extends ConsumerStatefulWidget {
  final Map<String, dynamic> course;
  final bool isExclusive;
  final bool isEnrolled;
  final bool isLive;
  final bool isPaid;
  final bool isCompleted;
  final bool isOnGoing;

  const CourseScreenView({
    super.key,
    required this.course,
    required this.isExclusive,
    required this.isEnrolled,
    required this.isLive,
    this.isPaid = false,
    this.isCompleted = false,
    this.isOnGoing = false,
  });

  @override
  ConsumerState<CourseScreenView> createState() => _CourseScreenViewState();
}

class _CourseScreenViewState extends ConsumerState<CourseScreenView> {
  YoutubePlayerController? playerController;
  final TextEditingController promoCon = TextEditingController();

  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      getLastModuleVideoLink(widget.course['modules']);
    });
    super.initState();
  }

  @override
  void didChangeDependencies() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(youtubePlayerProvider.notifier).clearVideo();
    });
    super.didChangeDependencies();
  }

  Map<String, dynamic>? getLastActiveModule(List<dynamic> modules) {
    var activeModules =
        modules.where((element) => element['is_active'] == true).toList();
    if (activeModules.isNotEmpty) {
      var lastModule = activeModules.last;
      return lastModule;
    } else {
      return null;
    }
  }

  Map<String, dynamic>? getLastInActiveModule(List<dynamic> modules) {
    var inactiveModules =
        modules.where((element) => element['is_active'] == false).toList();
    if (inactiveModules.isNotEmpty) {
      var lastModule = inactiveModules.first;
      return lastModule;
    }
    return null;
  }

  void getLastModuleVideoLink(List<dynamic> modules) {
    var activeModules =
        modules.where((element) => element['is_active'] == true).toList();
    if (activeModules.last['reference'] != null) {
      var link = activeModules.last['reference']['class_youtube_link'];
      if (link != false) {
        ref.read(youtubePlayerProvider.notifier).changeVideo(link);
      }
    } else {
      var link = widget.course['intro_video_link'];
      if (link != null || link != false) {
        ref.read(youtubePlayerProvider.notifier).changeVideo(link);
      }
    }
  }

  void _initializePlayer(String videoLink) {
    playerController = YoutubePlayerController(
      initialVideoId: YoutubePlayer.convertUrlToId(videoLink) ?? "",
      flags: const YoutubePlayerFlags(autoPlay: false, mute: false,hideThumbnail: true),
    );
  }

  @override
  Widget build(BuildContext context) {
    final selectedLink = ref.watch(youtubePlayerProvider);
    final floatingVideoState = ref.watch(floatingVideoProvider);

    if (selectedLink != null && !floatingVideoState.isVisible && mounted) {
      if (playerController == null) {
        _initializePlayer(selectedLink);
      } else {
        final newVideoId = YoutubePlayer.convertUrlToId(selectedLink);
        final currentVideoId = playerController!.initialVideoId;
        if (newVideoId != null && newVideoId != currentVideoId) {
          WidgetsBinding.instance.addPostFrameCallback((_) {
            if (mounted && playerController != null) {
              playerController!.load(newVideoId);
            }
          });
        }
      }
    }

    return Scaffold(
      body: Stack(
        children: [
          OrientationBuilder(
            builder: (context, orientation) {
              return DefaultTabController(
                length: widget.isEnrolled ? 3 : 2,
                child: CustomScrollView(
                  shrinkWrap: true,
                  physics:
                      const BouncingScrollPhysics(), // or AlwaysScrollableScrollPhysics()
                  // physics: const NeverScrollableScrollPhysics(),
                  slivers: [
                    if (orientation == Orientation.portrait)
                      SliverAppBar(
                        title: Text(widget.course['course_name'] ?? ''),
                        foregroundColor: Colors.white,
                        centerTitle: true,
                        backgroundColor: AppColors.primary,
                      ),

                    // YOUTUBE PLAYER BOX
                    SliverToBoxAdapter(
                      child: Container(
                        margin: const EdgeInsets.only(
                          left: 12,
                          right: 12,
                          top: 10,
                        ),
                        width: double.infinity,

                        // Full width → maintain 16:9 height automatically
                        height: MediaQuery.of(context).size.width * (9 / 16),

                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: Default.borderRadius16,
                          boxShadow: [
                            BoxShadow(
                              color: Colors.grey.shade300,
                              spreadRadius: 1,
                              blurRadius: 5,
                              offset: const Offset(0, 3),
                            ),
                          ],
                        ),

                        child:
                            selectedLink != null &&
                                    playerController != null &&
                                    !floatingVideoState.isVisible
                                ? ClipRRect(
                                  borderRadius: BorderRadius.circular(12),
                                  child: AspectRatio(
                                    aspectRatio:
                                        16 / 9, // Ensures full width video
                                    child: YoutubePlayer(
                                      controller: playerController!,
                                      showVideoProgressIndicator: true,
                                      progressIndicatorColor: Colors.amber,
                                      progressColors: const ProgressBarColors(
                                        playedColor: Colors.amber,
                                        handleColor: Colors.amberAccent,
                                      ),
                                    ),
                                  ),
                                )
                                : ClipRRect(
                                  borderRadius: Default.borderRadius16,
                                  child: Container(
                                    height: double.infinity,
                                    width: double.infinity,
                                    decoration: BoxDecoration(
                                      image: DecorationImage(
                                        fit:
                                            widget.course['banner_image_url'] !=
                                                    null
                                                ? BoxFit.fill
                                                : BoxFit.contain,
                                        image: CachedNetworkImageProvider(
                                          widget.course['banner_image_url'] ??
                                              widget.course['logo_image_url'],
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                      ),
                    ),

                    // SliverToBoxAdapter(
                    //   child: Container(
                    //     margin: const EdgeInsets.only(
                    //       left: 12,
                    //       right: 12,
                    //       top: 10,
                    //     ),
                    //     height:
                    //         orientation == Orientation.landscape
                    //             ? MediaQuery.sizeOf(context).height - 50
                    //             : MediaQuery.sizeOf(context).height * 0.22,
                    //     // padding: const EdgeInsets.all(5),
                    //     width: double.maxFinite,
                    //     alignment: Alignment.center,
                    //     decoration: BoxDecoration(
                    //       color: Colors.white,
                    //       borderRadius: Default.borderRadius16,
                    //       boxShadow: [
                    //         BoxShadow(
                    //           color: Colors.grey.shade300,
                    //           spreadRadius: 1,
                    //           blurRadius: 5,
                    //           offset: const Offset(0, 3),
                    //         ),
                    //       ],
                    //     ),
                    //     child:
                    //         selectedLink != null &&
                    //                 playerController != null &&
                    //                 !floatingVideoState.isVisible
                    //             ? ClipRRect(
                    //               borderRadius: BorderRadius.circular(12),
                    //               child: YoutubePlayer(
                    //                 controller: playerController!,
                    //                 showVideoProgressIndicator: true,
                    //                 progressIndicatorColor: Colors.amber,
                    //                 progressColors: const ProgressBarColors(
                    //                   playedColor: Colors.amber,
                    //                   handleColor: Colors.amberAccent,
                    //                 ),
                    //               ),
                    //             )
                    //             : Container(
                    //               height: double.maxFinite,
                    //               width: double.maxFinite,
                    //               decoration: BoxDecoration(
                    //                 borderRadius: Default.borderRadius8,
                    //                 color: Colors.white,
                    //                 image: DecorationImage(
                    //                   fit:
                    //                       widget.course['banner_image_url'] !=
                    //                               null
                    //                           ? BoxFit.fill
                    //                           : null,
                    //                   image: CachedNetworkImageProvider(
                    //                     widget.course['banner_image_url'] ??
                    //                         widget.course['logo_image_url'],
                    //                   ),
                    //                 ),
                    //               ),
                    //             ),
                    //   ),
                    // ),
                    SliverToBoxAdapter(
                      child: Consumer(
                        builder: (context, re, child) {
                          final module = re.watch(referenceNotifier);
                          if (module != null) {
                            return const SizedBox(height: 15);
                          } else {
                            return Container(
                              height: 50,
                              padding: const EdgeInsets.all(5),
                              margin: const EdgeInsets.symmetric(
                                vertical: 15.0,
                                horizontal: 12,
                              ),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(8),
                                color: Colors.white,
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.grey.shade300,
                                    spreadRadius: 1,
                                    blurRadius: 5,
                                    offset: const Offset(0, 3),
                                  ),
                                ],
                              ),
                              child: TabBar(
                                dividerHeight: 0,
                                indicatorSize: TabBarIndicatorSize.tab,
                                labelColor: AppColors.onPrimary,
                                labelStyle: const TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                ),
                                indicator: BoxDecoration(
                                  borderRadius: Default.borderRadius8,
                                  color: AppColors.primary,
                                ),
                                tabs: [
                                  const Tab(child: Text('Overview')),
                                  const Tab(child: Text('Module')),
                                  if (widget.isEnrolled)
                                    const Tab(child: Text('Help')),
                                ],
                              ),
                            );
                          }
                        },
                      ),
                    ),

                    SliverFillRemaining(
                      child: Consumer(
                        builder: (context, re, child) {
                          final module = re.watch(referenceNotifier);
                          final logo =
                              widget.course['logo_image_url'] != null &&
                                      widget.course['logo_image_url'] != false
                                  ? widget.course['logo_image_url']
                                  : null;
                          if (module != null) {
                            return Stack(
                              children: [
                                ReferenceBottomSheetWithAudio(
                                  module: module,
                                  logoImage: logo,
                                  courseName: widget.course['course_name'],
                                  isVideoAvailable:
                                      module.reference?.classYoutubeLink !=
                                      false,
                                  audioUrl:
                                      module.reference?.classAudioUrl != false
                                          ? "${module.reference?.classAudioUrl}"
                                          : null,
                                ),
                                const FloatingAudioPlayer(),
                              ],
                            );
                          } else {
                            return Padding(
                              padding: const EdgeInsets.only(
                                left: 12,
                                right: 12,
                                bottom: 15,
                              ),
                              child: TabBarView(
                                children: [
                                  //
                                  OverViewTabView(
                                    courseId: widget.course['id'],
                                    isCompleted: widget.isCompleted,
                                    isEnrolled: widget.isEnrolled,
                                    isLive: widget.isLive,
                                    isResetExam:
                                        widget.course['is_retest'] == 1,
                                    courseName: widget.course['course_name'],
                                    endDate:
                                        DateTime.tryParse(
                                          widget.course['class_test_last_date'],
                                        ) ??
                                        DateTime.now(),
                                    modelExamInstructions: getInstructions(
                                      widget.course['model_exam_instruction'],
                                    ),
                                    finalExamInstructions: getInstructions(
                                      widget.course['final_exam_instruction'],
                                    ),
                                    modelExamAlert: getInstructions(
                                      widget.course['model_exam_alert_message'],
                                    ),
                                    finalExamAlert: getInstructions(
                                      widget.course['final_exam_alert_message'],
                                    ),
                                    // endDate: DateTime.tryParse(widget.course['end_time'])??DateTime.now(),
                                    featuredType:
                                        widget.course['featured_type'],
                                    featuredTypeData:
                                        widget
                                                    .course['featured_data']
                                                    .runtimeType ==
                                                List
                                            ? null
                                            : Map<String, dynamic>.from(
                                              widget.course['featured_data'],
                                            ),
                                    certificateAvailable:
                                        widget.course['result'] == null
                                            ? false
                                            : widget
                                                .course['result']['certificate'],
                                    certificateDate: DateTime.tryParse(
                                      '${widget.course['certificate_date']}',
                                    ),
                                    feedbackDate: DateTime.tryParse(
                                      '${widget.course['feedback_date']}',
                                    ),
                                    resultDate: DateTime.tryParse(
                                      '${widget.course['result_date']}',
                                    ),
                                    publishDate: DateTime.tryParse(
                                      '${widget.course['publish_date']}',
                                    ),
                                    faculty: List<Map<String, dynamic>>.from(
                                      widget.course['faculty'],
                                    ),
                                    instructions:
                                        List<Map<String, dynamic>>.from(
                                          widget.course['instructions'],
                                        ),
                                    lastModule: getLastActiveModule(
                                      widget.course['modules'],
                                    ),
                                    announcements:
                                        List<Map<String, dynamic>>.from(
                                          widget.course['announcements'] ?? {},
                                        ),
                                    summary: List<Map<String, dynamic>>.from(
                                      widget.course['summery'],
                                    ),
                                    coursePlanner:
                                        List<Map<String, dynamic>>.from(
                                          widget.course['course_calender'],
                                        ),
                                    courseCalender:
                                        List<Map<String, dynamic>>.from(
                                          widget.course['calender'],
                                        ),
                                    ranks: List<Map<String, dynamic>>.from(
                                      widget.course['rank'],
                                    ),
                                  ),
                                  //
                                  ModuleLayout(
                                    child: ModuleTabView(
                                      isCompleted: widget.isCompleted,
                                      courseName: widget.course['course_name'],
                                      isEnrolled: widget.isEnrolled,
                                      isExclusive: widget.isExclusive,
                                      endDate:
                                          DateTime.tryParse(
                                            widget.course['end_time'],
                                          ) ??
                                          DateTime.now(),
                                      modelExamInstructions: getInstructions(
                                        widget.course['model_exam_instruction'],
                                      ),
                                      finalExamInstructions: getInstructions(
                                        widget.course['final_exam_instruction'],
                                      ),
                                      lastInActiveModuleId:
                                          getLastInActiveModule(
                                            widget.course['modules'],
                                          )?['module_id'] ??
                                          0,
                                      courseId: widget.course['id'],
                                      modules: List<CourseModuleModel>.from(
                                        widget.course['modules'].map(
                                          (e) => CourseModuleModel.fromJson(e),
                                        ),
                                      ),
                                      assignments: List<
                                        CourseAssignmentModel
                                      >.from(
                                        widget.course['assignment'].map(
                                          (e) =>
                                              CourseAssignmentModel.fromJson(e),
                                        ),
                                      ),
                                      submittedAssignments: List<
                                        CourseAssignmentSubmittedModel
                                      >.from(
                                        widget.course['course_assignment'].map(
                                          (e) =>
                                              CourseAssignmentSubmittedModel.fromJson(
                                                e,
                                              ),
                                        ),
                                      ),
                                      logo: widget.course['logo_image_url'],
                                    ),
                                  ),

                                  //
                                  if (widget.isEnrolled)
                                    SupportTabView(
                                      isEnrolled: widget.isEnrolled,
                                      completed: widget.isCompleted,
                                      isExclusive: widget.isExclusive,
                                      isFeedbackSubmitted:
                                          List.from(
                                            widget.course['feedback'],
                                          ).isNotEmpty,
                                      isExamCompleted:
                                          widget.course['total_modules'] -
                                              widget
                                                  .course['completed_modules'] <
                                          1,
                                      finalExamResult:
                                          widget.course['result'] != null
                                              ? FinalExamResultModel.fromJson(
                                                widget.course['result'],
                                              )
                                              : null,
                                      courseName: widget.course['course_name'],
                                      courseID: widget.course['id'],
                                      courseWork: List<CourseWorkModel>.from(
                                        widget.course['course_work'].map(
                                          (e) => CourseWorkModel.fromJson(e),
                                        ),
                                      ),
                                      lateExamRequest:
                                          List<CourseLateExamModel>.from(
                                            widget.course['late_exam'].map(
                                              (e) =>
                                                  CourseLateExamModel.fromJson(
                                                    e,
                                                  ),
                                            ),
                                          ),
                                    ),
                                ],
                              ),
                            );
                          }
                        },
                      ),
                    ),
                  ],
                ),
              );
            },
          ),

          const FloatingVideoOverlay(),
        ],
      ),

      bottomNavigationBar:
          widget.isEnrolled || widget.course.isEmpty
              ? const SizedBox.shrink()
              : SafeArea(
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 15.0,
                    vertical: 5,
                  ),
                  child: MyButton(
                    onTap: () async {
                      if (widget.isPaid) {
                        showPromoSheet();
                        // Navigator.push(
                        //   context,
                        //   MaterialPageRoute(
                        //     builder:
                        //         (context) => PaymentScreen(
                        //           courseId: widget.course['id'],
                        //           price: widget.course['price'],
                        //         ),
                        //   ),
                        // );
                      } else {
                        final result = await ref
                            .read(courseRepositoryProvider)
                            .enrollCourse(widget.course['id']);
                        result.when(
                          success: (data) {
                            ref.invalidate(courseProvider);
                            ref.invalidate(homeProvider);
                            showModalBottomSheet(
                              backgroundColor: Colors.white,
                              enableDrag: false,
                              context: context,
                              builder: (context) {
                                return SafeArea(
                                  child: Padding(
                                    padding: const EdgeInsets.all(20.0),
                                    child: Column(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        const SizedBox(width: double.maxFinite),
                                        const Icon(
                                          Icons.check_circle,
                                          color: AppColors.primary,
                                          size: 50,
                                        ),
                                        const SizedBox(height: 15),
                                        // const Text(
                                        //   AppStrings.courseResetNote,
                                        //   style: TextStyle(fontSize:15),
                                        // ),
                                        Center(
                                          child: Text(
                                            '${data['message']}',
                                            textAlign: TextAlign.center,
                                          ),
                                        ),
                                        const SizedBox(height: 20),
                                        MaterialButton(
                                          onPressed:
                                              () => Navigator.pop(context),
                                          color: AppColors.primary,
                                          textColor: AppColors.onPrimary,
                                          shape: RoundedRectangleBorder(
                                            borderRadius: BorderRadius.circular(
                                              5,
                                            ),
                                          ),
                                          child: const Text('Start Learning'),
                                        ),
                                      ],
                                    ),
                                  ),
                                );
                              },
                            );
                          },
                          failure:
                              (error) => Helper.showSheet(
                                message: error,
                                failure: true,
                              ),
                        );
                      }
                    },
                    label: 'Enroll Now',
                  ),
                ),
              ),
    );
  }

  void showPromoSheet() {
    showModalBottomSheet(
      context: context,
      builder: (context) {
        return SafeArea(
          child: Container(
            margin: EdgeInsets.only(
              bottom: MediaQuery.viewInsetsOf(context).bottom,
            ),
            padding: const EdgeInsets.all(18.0),
            decoration: const BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.vertical(top: Radius.circular(25)),
            ),
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                spacing: 12,
                children: [
                  const Text(
                    'Enter Enrollment Code',
                    style: TextStyle(fontWeight: FontWeight.w600, fontSize: 18),
                  ),
                  TextField(
                    controller: promoCon,
                    decoration: InputDecoration(
                      hintText: 'Enter your Enrollment code',
                      border: OutlineInputBorder(
                        borderRadius: Default.borderRadius8,
                      ),
                    ),
                  ),
                  Consumer(
                    builder:
                        (_, ref, __) => MyButton(
                          onTap: () async {
                            FocusScope.of(context).unfocus();
                            try {
                              final result = await ref
                                  .read(courseRepositoryProvider)
                                  .enrollPaidCoursePromo(
                                    widget.course['id'],
                                    promoCon.text.trim(),
                                  );
                              if (result?['amount'] == 0) {
                                Navigator.pop(context);
                                try {
                                  final status = await ref
                                      .read(courseRepositoryProvider)
                                      .enrollPaidCourse(
                                        widget.course['id'],
                                        promoCon.text.trim(),
                                      );
                                  if (status) {
                                    ref.invalidate(courseProvider);
                                    ref.invalidate(homeProvider);
                                    Navigator.pop(context);
                                  }
                                } catch (e) {
                                  Helper.showSheet(
                                    message: e.toString(),
                                    failure: true,
                                  );
                                }
                              }
                            } catch (e) {
                              Helper.showSheet(
                                message: e.toString(),
                                failure: true,
                              );
                            }
                          },
                          label: 'Apply Code',
                        ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  @override
  void dispose() {
    playerController?.removeListener(() {});
    playerController?.dispose();
    playerController = null;
    promoCon.dispose();
    SystemChrome.setPreferredOrientations([
      DeviceOrientation.portraitUp,
      DeviceOrientation.portraitDown,
    ]);
    super.dispose();
  }

  Map<String, dynamic>? getInstructions(List instructions) {
    if (instructions.isNotEmpty) {
      return Map<String, dynamic>.from(instructions[0]);
    }
    return null;
  }
}
