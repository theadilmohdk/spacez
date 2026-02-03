import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:get/get.dart';
import 'package:peace_radio/feature/course/core/provider/audi_play_provider.dart';
import 'package:peace_radio/feature/course/core/provider/audio_state.dart';
import 'package:peace_radio/feature/course/core/provider/course_helper.dart';
import 'package:peace_radio/feature/course/core/provider/medal_provider.dart';
import 'package:peace_radio/feature/course/core/theme/app_color.dart';
import 'package:peace_radio/feature/course/core/widget/my_button.dart';
import 'package:peace_radio/feature/course/core/widget/stepper.dart';
import 'package:peace_radio/feature/course/features/course/model/announcement.dart';
import 'package:peace_radio/feature/course/features/course/model/calender.dart';
import 'package:peace_radio/feature/course/features/course/model/course_calender.dart';
import 'package:peace_radio/feature/course/features/course/model/faculty.dart';
import 'package:peace_radio/feature/course/features/course/model/rank.dart';
import 'package:peace_radio/feature/course/features/course/model/summary.dart';
import 'package:peace_radio/feature/course/features/course/repository/course_repository.dart';
import 'package:peace_radio/feature/course/features/course/view/certificate_display_screen.dart';
import 'package:peace_radio/feature/course/features/course/view/model_exam_screen.dart';
import 'package:peace_radio/feature/course/features/course/viewmodel/announcement_provider.dart';
import 'package:peace_radio/feature/course/features/course/widget/live_next_course_active.dart';
import 'package:peace_radio/feature/course/features/course/widget/module_question_sheet.dart';
import 'package:peace_radio/feature/course/features/course/widget/reference_bottom_sheet.dart';
import 'package:peace_radio/feature/course/features/course/widget/support_course_feedback.dart';
import 'package:peace_radio/feature/course/features/profile/view/grade_details_screen.dart';
import 'package:peace_radio/feature/course/features/support/view/faculties_screen.dart';
import 'package:peace_radio/feature/course/utils/constant/app_strings.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:peace_radio/feature/course/utils/constant/default.dart';
import 'package:peace_radio/feature/course/utils/helper/date_formater.dart';
import 'package:peace_radio/feature/course/utils/helper/download_bottom_sheet.dart';
import 'package:peace_radio/feature/course/utils/helper/duration_formatter.dart';
import 'package:peace_radio/feature/course/utils/helper/helper.dart';
import 'package:youtube_player_flutter/youtube_player_flutter.dart';

class OverViewTabView extends StatefulWidget {
  final List<Map<String, dynamic>> announcements;
  final List<Map<String, dynamic>> summary;
  final List<Map<String, dynamic>> coursePlanner;
  final List<Map<String, dynamic>> courseCalender;
  final List<Map<String, dynamic>> instructions;
  final List<Map<String, dynamic>> ranks;
  final Map<String, dynamic>? lastModule;
  final List<Map<String, dynamic>> faculty;
  final bool isEnrolled;
  final bool isResetExam;
  final bool isCompleted;
  final bool isLive;
  final DateTime? resultDate;
  final DateTime? feedbackDate;
  final DateTime? certificateDate;
  final DateTime? publishDate;
  final int courseId;
  final bool? certificateAvailable;
  final String courseName;
  final DateTime endDate;
  final Map<String, dynamic>? modelExamInstructions;
  final Map<String, dynamic>? finalExamInstructions;
  final Map<String, dynamic>? modelExamAlert;
  final Map<String, dynamic>? finalExamAlert;
  final String? featuredType;
  final Map<String, dynamic>? featuredTypeData;

  const OverViewTabView({
    super.key,
    required this.announcements,
    required this.summary,
    required this.coursePlanner,
    required this.courseCalender,
    this.isEnrolled = false,
    required this.isResetExam,
    required this.isLive,
    this.lastModule,
    required this.faculty,
    required this.instructions,
    required this.ranks,
    required this.isCompleted,
    required this.resultDate,
    required this.feedbackDate,
    required this.certificateDate,
    required this.publishDate,
    required this.courseId,
    this.certificateAvailable,
    required this.courseName,
    required this.endDate,
    this.modelExamInstructions,
    this.finalExamInstructions,
    this.modelExamAlert,
    this.finalExamAlert,
    required this.featuredType,
    required this.featuredTypeData,
  });

  @override
  State<OverViewTabView> createState() => _OverViewTabViewState();
}

class _OverViewTabViewState extends State<OverViewTabView> {
  String topperGradeMedal =
      "https://prmsv2.peaceradio.com/course/file/1745039644.png";

  @override
  initState() {
    format();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _initializeBadgeState();
    });
    super.initState();
  }

  Future<void> _initializeBadgeState() async {
    final ref = ProviderScope.containerOf(
      context,
    ).read(announcementBadgeProvider.notifier);
    await ref.initializeBadgeState(widget.announcements);
  }

  Future<void> _onAnnouncementInteraction(WidgetRef ref) async {
    final badgeNotifier = ref.read(announcementBadgeProvider.notifier);
    await badgeNotifier.markAnnouncementsSeen();
  }

  List<CourseAnnouncementModel> announcements = [];
  List<CourseCalenderModel> calendar = [];
  List<CourseCourseCalenderModel> courseCalendar = [];
  List<CourseSummaryModel> summaries = [];
  List<CourseRankModel> ranks = [];
  List<FacultyModel> facultyData = [];

  YoutubePlayerController? youtubePlayerController;

  double fontSize = 16;

  void initializeVideo(String url) {
    youtubePlayerController = YoutubePlayerController(
      initialVideoId: YoutubePlayer.convertUrlToId(url)!,
      flags: const YoutubePlayerFlags(
        autoPlay: false,
        hideControls: false,
        controlsVisibleAtStart: true,
        mute: false,
        disableDragSeek: false,
        loop: false,
        isLive: false,
        forceHD: true,
        enableCaption: false,
      ),
    );
  }

  @override
  void dispose() {
    youtubePlayerController?.dispose();
    super.dispose();
  }

  void format() {
    facultyData =
        widget.faculty.isNotEmpty
            ? widget.faculty.map((e) => FacultyModel.fromJson(e)).toList()
            : [];
    announcements =
        widget.announcements.isEmpty
            ? []
            : widget.announcements
                .map((e) => CourseAnnouncementModel.fromJson(e))
                .toList();
    calendar =
        widget.courseCalender.isEmpty
            ? []
            : widget.courseCalender
                .map((e) => CourseCalenderModel.fromJson(e))
                .toList();
    courseCalendar =
        widget.courseCalender.isEmpty
            ? []
            : widget.coursePlanner
                .map((e) => CourseCourseCalenderModel.fromJson(e))
                .toList();
    summaries =
        widget.summary.isEmpty
            ? []
            : widget.summary
                .map((e) => CourseSummaryModel.fromJson(e))
                .toList();
    ranks =
        widget.ranks.isEmpty
            ? []
            : widget.ranks.map((e) => CourseRankModel.fromJson(e)).toList();
  }

  String _getFeaturedTitle() {
    return "${widget.featuredTypeData?['title'] ?? '${widget.featuredType}'}";
  }

  Widget _getFeatureChildren(String type) {
    if (type == 'data') {
      return Html(data: widget.featuredTypeData?['html']);
    } else if (type == 'certificate') {
      return Column(
        spacing: 12,
        children: [
          widget.certificateAvailable == true
              ? Consumer(
                builder: (context, ref, child) {
                  final note = ref.watch(
                    courseHelperProvider(AppStrings.certificatePublishKey),
                  );
                  return note.when(
                    data: (data) => Html(data: data['html']),
                    error:
                        (error, stackTrace) =>
                            const Text('Certificate Published'),
                    loading: () => const SizedBox.shrink(),
                  );
                },
              )
              : const Text(
                "കോഴ്സ് വിജയകരമായി പൂർത്തീകരിച്ചവർക്ക് മാത്രമേ Certificate ലഭിക്കുകയുള്ളൂ.",
                textAlign: TextAlign.center,
              ),
          MyButton(
            onTap:
                widget.certificateAvailable == false
                    ? null
                    : () {
                      Get.to(
                        () =>
                            CertificateDisplayScreen(courseId: widget.courseId),
                      );
                    },
            label: 'View Certificate',
            width: 250,
          ),
        ],
      );
    } else if (type == 'feedback') {
      return MyButton(
        onTap: () {
          Get.to(
            (() => SupportCourseFeedback(
              title: widget.courseName,
              courseId: widget.courseId,
            )),
          );
        },
        label: 'Submit Feedback',
        width: 250,
      );
    } else if (type == 'result') {
      return MyButton(
        onTap: () {
          Get.to(() => GradeDetailsScreen(courseId: widget.courseId));
        },
        label: 'View Result',
        width: 250,
      );
    } else if (type == 'final' || type == 'model') {
      return Column(
        spacing: 12,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            type == 'final'
                ? (widget.finalExamInstructions != null
                    ? widget.finalExamInstructions!['title']
                    : AppStrings.examReminder)
                : type == 'model'
                ? (widget.modelExamInstructions != null
                    ? widget.modelExamInstructions!['title']
                    : AppStrings.examReminder)
                : AppStrings.examReminder,
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
          ),
          _getExamInstruction(),
          if (type == 'final' && widget.isLive)
            LiveNextCourseActive(startTime: widget.lastModule?['start_time']),

          if (widget.lastModule?['start_time'] != null)
            Consumer(
              builder: (context, ref, child) {
                DateTime targetTime = DateTime.parse(
                  widget.lastModule?['start_time'] ?? '2025-06-20',
                );
                final duration = targetTime.difference(DateTime.now());
                return MyButton(
                  onTap: () async {
                    if (duration.isNegative == false) {
                      Helper.showSheet(
                        message:
                            'പൊതു പരീക്ഷ ആരംഭിക്കുമ്പോൾ ഈ ബട്ടൺ ആക്ടീവ് ആകും',
                        icon: Icons.circle_notifications_outlined,
                        color: Colors.orange,
                      );
                    } else if (type == 'final' && !widget.isResetExam) {
                      // Navigator.pop(context);
                      Default.defaultBottomSheet(
                        context: context,
                        initial: 0.6,
                        child: ModuleQuestionSheetWidget(
                          courseName:
                              widget.lastModule?['course_name'] ??
                              'Exam Review',
                          classNo: widget.lastModule?['module_no'] ?? 0,
                          isLive: widget.isLive,
                          moduleId: widget.lastModule?['module_id'] ?? 1,
                          courseId:
                              widget.lastModule?['courses_master_id'] ?? 1,
                          title: widget.lastModule?['class_name'] ?? '',
                          isFeature: true,
                          type: widget.lastModule?['module_type'] ?? '',
                          endDate: widget.endDate,
                        ),
                      );
                    } else {
                      showModalBottomSheet(
                        context: context,
                        backgroundColor: Colors.white,
                        isDismissible: false,
                        builder: (context) {
                          return SafeArea(
                            child: SingleChildScrollView(
                              padding: const EdgeInsets.all(16),
                              child: Column(
                                spacing: 12,
                                children: [
                                  Container(
                                    height: 4,
                                    width: 40,
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(4),
                                      color: Colors.grey,
                                    ),
                                  ),
                                  if(type=='model')
                                    Html(data: widget.modelExamAlert?['html']??'<p>${AppStrings.modelExamAlert}</p>'),
                                  if(type=='final')
                                    Html(data: widget.finalExamAlert?['html']??'<p>${AppStrings.finalExamAlert}</p>'),
                                  Row(
                                    spacing: 12,
                                    children: [
                                      Expanded(
                                        child: MyButton(
                                          onTap: () => Navigator.pop(context),
                                          label: 'Back',
                                          backgroundColor: Colors.white,
                                          foregroundColor: Colors.black,
                                        ),
                                      ),
                                      Expanded(
                                        child: MyButton(
                                          onTap: () async {
                                            Navigator.pop(context);
                                            try {
                                              final response = await ref
                                                  .read(courseRepositoryProvider)
                                                  .startExam(widget.lastModule?['module_id'] ?? 0);
                                              if (response['status'] == true) {
                                                Get.to(
                                                      () => ModelExamScreen(
                                                    moduleId: widget.lastModule?['module_id'] ?? 0,
                                                    courseId:
                                                    widget.lastModule?['courses_master_id'] ?? 0,
                                                    title: widget.lastModule?['class_name'] ?? 'Exam',
                                                    duration: response['duration'] ?? 120,
                                                    type:
                                                    widget.lastModule?['module_type'] ?? 'Class',
                                                  ),
                                                );
                                              }
                                            } catch (e) {
                                              Helper.showSheet(message: e.toString(), failure: true);
                                            }
                                          },
                                          label: 'Start',
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                      );
                    }
                  },
                  label: examTitle(),
                  width: 250,
                  backgroundColor:
                      duration.isNegative
                          ? AppColors.primary
                          : Colors.grey.shade200,
                  foregroundColor:
                      duration.isNegative
                          ? AppColors.onPrimary
                          : Colors.grey.shade600,
                );
              },
            ),
        ],
      );
    } else {
      return ModuleQuestionSheetWidget(
        courseName: widget.featuredTypeData?['course_name'] ?? '',
        classNo: widget.featuredTypeData?['module_no'] ?? 1,
        isLive: widget.isEnrolled == false,
        moduleId: widget.featuredTypeData?['module_id'] ?? 0,
        courseId: widget.featuredTypeData?['courses_master_id'] ?? 0,
        title: widget.featuredTypeData?['class_name'] ?? 'No Title',
        isFeature: true,
        reference:
            widget.featuredTypeData?['reference']?['reference_text'] ?? '',
        type: widget.featuredTypeData?['module_type'] ?? 'Class',
        endDate: widget.endDate,
      );
    }
    // return getFeatureChild();
  }

  @override
  Widget build(BuildContext context) {
    ExpansionTileController announceController = ExpansionTileController();
    ExpansionTileController featureController = ExpansionTileController();
    ExpansionTileController plannerController = ExpansionTileController();
    ExpansionTileController summaryController = ExpansionTileController();
    ExpansionTileController facultyController = ExpansionTileController();
    ExpansionTileController rankController = ExpansionTileController();
    return SingleChildScrollView(
      child: Column(
        spacing: 20,
        children: [
          /// Announcements with Badge Management
          if (widget.isLive)
            Consumer(
              builder: (context, ref, child) {
                final showBadge = ref.watch(announcementBadgeProvider);

                return ExpansionTile(
                  controller: announceController,
                  onExpansionChanged: (value) async {
                    // Mark announcements as seen when expanded
                    if (value) {
                      await _onAnnouncementInteraction(ref);

                      if (widget.isEnrolled) featureController.collapse();
                      if (widget.isEnrolled) plannerController.collapse();
                      facultyController.collapse();
                      summaryController.collapse();
                      rankController.collapse();
                    }
                  },
                  backgroundColor: Colors.white,
                  title: Text(
                    'Announcements ${announcements.isNotEmpty ? '(${announcements.length})' : ''}',
                    style: TextTheme.of(context).titleMedium,
                    overflow: TextOverflow.ellipsis,
                  ),
                  leading:
                      showBadge && getLastAnnouncementsCount() > 0
                          ? Badge.count(
                            count: getLastAnnouncementsCount(),
                            textStyle: const TextStyle(fontSize: 16),
                            alignment: const Alignment(1, -0.5),
                            child: Card(
                              elevation: 0,
                              color: Colors.grey.shade50,
                              child: const Padding(
                                padding: EdgeInsets.all(8.0),
                                child: Icon(
                                  Icons.campaign_outlined,
                                  size: 35,
                                  color: AppColors.primary,
                                ),
                              ),
                            ),
                          )
                          : Card(
                            elevation: 0,
                            color: Colors.grey.shade50,
                            child: const Padding(
                              padding: EdgeInsets.all(8.0),
                              child: Icon(
                                Icons.campaign_outlined,
                                size: 35,
                                color: AppColors.primary,
                              ),
                            ),
                          ),
                  children: [
                    widget.announcements.isEmpty
                        ? const Text('No announcements')
                        : Consumer(
                          builder: (_, ref, __) {
                            final audioState = ref.watch(audioPlayerProvider);
                            final audioController = ref.read(
                              audioPlayerProvider.notifier,
                            );
                            if (announcements.first.youtubeLink != null) {
                              initializeVideo(announcements.first.youtubeLink);
                            }
                            return Card(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Container(
                                    padding: const EdgeInsets.all(8.0),
                                    color: Colors.grey.shade400,
                                    width: double.maxFinite,
                                    child: Text(
                                      ' 1) ${announcements.first.title}',
                                      style: const TextStyle(
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),
                                  if (announcements.first.youtubeLink != null &&
                                      youtubePlayerController != null) ...[
                                    Container(
                                      margin: const EdgeInsets.only(bottom: 16),
                                      clipBehavior: Clip.antiAlias,
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(12),
                                        boxShadow: [
                                          BoxShadow(
                                            color: Colors.grey.withValues(
                                              alpha: 0.1,
                                            ),
                                            blurRadius: 8,
                                            offset: const Offset(0, 4),
                                          ),
                                        ],
                                      ),
                                      child: YoutubePlayer(
                                        controller: youtubePlayerController!,
                                        showVideoProgressIndicator: true,
                                        progressIndicatorColor:
                                            AppColors.primary,
                                        bottomActions: [
                                          const CurrentPosition(),
                                          const ProgressBar(
                                            isExpanded: true,
                                            colors: ProgressBarColors(
                                              playedColor: AppColors.primary,
                                              handleColor: AppColors.primary,
                                            ),
                                          ),
                                          const RemainingDuration(),
                                          // const FullScreenButton(),
                                        ],
                                      ),
                                    ),
                                  ],
                                  if (announcements.first.fileUrl != null &&
                                      announcements.first.fileUrl != false)
                                    isImage(announcements.first.fileUrl)
                                        ? Image.network(
                                          announcements.first.fileUrl,
                                        )
                                        : Column(
                                          children: [
                                            Slider(
                                              min: 0.0,
                                              value:
                                                  audioState
                                                      .position
                                                      .inMilliseconds
                                                      .toDouble(),
                                              max:
                                                  audioState
                                                      .duration
                                                      .inMilliseconds
                                                      .toDouble(),
                                              onChanged: (value) {
                                                audioController.seekTo(
                                                  Duration(
                                                    milliseconds: value.toInt(),
                                                  ),
                                                );
                                              },
                                            ),
                                            Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment.spaceEvenly,
                                              children: [
                                                Text(
                                                  formatDuration(
                                                    audioState.position,
                                                  ),
                                                ),
                                                IconButton(
                                                  onPressed: () {
                                                    if (audioState.state ==
                                                        AudioPlayerState
                                                            .playing) {
                                                      audioController.pause();
                                                    } else {
                                                      if (audioState.state ==
                                                          AudioPlayerState
                                                              .paused) {
                                                        audioController
                                                            .resume();
                                                      } else {
                                                        audioController
                                                            .playAudio(
                                                              announcements
                                                                  .first
                                                                  .fileUrl,
                                                              announcements
                                                                      .first
                                                                      .title ??
                                                                  "Announcement",
                                                            );
                                                      }
                                                    }
                                                  },
                                                  icon: Icon(
                                                    audioState.state ==
                                                            AudioPlayerState
                                                                .playing
                                                        ? CupertinoIcons
                                                            .pause_circle
                                                        : CupertinoIcons
                                                            .play_circle,
                                                    size: 35,
                                                  ),
                                                ),
                                                Text(
                                                  formatDuration(
                                                    audioState.duration,
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ],
                                        ),
                                  if (announcements.first.html != null)
                                    Html(data: announcements.first.html),
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.end,
                                    children: [
                                      Padding(
                                        padding: const EdgeInsets.only(
                                          bottom: 8.0,
                                          right: 8,
                                        ),
                                        child: Text(
                                          'Published on ${defaultFullDateFormat(announcements.first.createdAt ?? DateTime.now())}',
                                          style: const TextStyle(
                                            fontStyle: FontStyle.italic,
                                            color: Colors.grey,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            );
                          },
                        ),
                    widget.announcements.length > 1
                        ? Consumer(
                          builder: (context, ref, child) {
                            return TextButton(
                              onPressed: () async {
                                // Mark announcements as seen when "Show All" is tapped
                                await _onAnnouncementInteraction(ref);

                                showModalBottomSheet(
                                  context: context,
                                  isScrollControlled: true,
                                  backgroundColor: Colors.transparent,
                                  builder: (context) {
                                    return Container(
                                      height:
                                          MediaQuery.of(context).size.height *
                                          0.85,
                                      decoration: const BoxDecoration(
                                        color: Colors.white,
                                        borderRadius: BorderRadius.only(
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
                                            margin: const EdgeInsets.symmetric(
                                              vertical: 12,
                                            ),
                                            decoration: BoxDecoration(
                                              color: Colors.grey[300],
                                              borderRadius:
                                                  BorderRadius.circular(2),
                                            ),
                                          ),

                                          // Header
                                          Container(
                                            padding: const EdgeInsets.symmetric(
                                              horizontal: 20,
                                              vertical: 16,
                                            ),
                                            decoration: BoxDecoration(
                                              color: AppColors.primary
                                                  .withValues(alpha: 0.05),
                                              border: Border(
                                                bottom: BorderSide(
                                                  color: Colors.grey[200]!,
                                                  width: 1,
                                                ),
                                              ),
                                            ),
                                            child: Row(
                                              children: [
                                                Container(
                                                  width: 40,
                                                  height: 40,
                                                  decoration: BoxDecoration(
                                                    color: AppColors.primary
                                                        .withValues(alpha: 0.1),
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                          10,
                                                        ),
                                                  ),
                                                  child: const Icon(
                                                    Icons.campaign_outlined,
                                                    color: AppColors.primary,
                                                    size: 20,
                                                  ),
                                                ),
                                                const SizedBox(width: 12),
                                                Expanded(
                                                  child: Column(
                                                    crossAxisAlignment:
                                                        CrossAxisAlignment
                                                            .start,
                                                    children: [
                                                      const Text(
                                                        'Announcements',
                                                        style: TextStyle(
                                                          fontSize: 20,
                                                          fontWeight:
                                                              FontWeight.w700,
                                                          color: Colors.black87,
                                                        ),
                                                      ),
                                                      Text(
                                                        '${widget.announcements.length} announcements',
                                                        style: TextStyle(
                                                          fontSize: 14,
                                                          color:
                                                              Colors.grey[600],
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                                IconButton(
                                                  onPressed:
                                                      () => Navigator.pop(
                                                        context,
                                                      ),
                                                  icon: Icon(
                                                    Icons.close,
                                                    color: Colors.grey[600],
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),

                                          // Content - Your existing bottom sheet content here
                                          Expanded(
                                            child: Consumer(
                                              builder: (_, ref, __) {
                                                final audioState = ref.watch(
                                                  audioPlayerProvider,
                                                );
                                                final audioController = ref
                                                    .read(
                                                      audioPlayerProvider
                                                          .notifier,
                                                    );

                                                return ListView.builder(
                                                  padding: const EdgeInsets.all(
                                                    20,
                                                  ),
                                                  itemCount:
                                                      announcements.length,
                                                  itemBuilder: (
                                                    context,
                                                    index,
                                                  ) {
                                                    final announcement =
                                                        announcements[index];
                                                    final isNew =
                                                        DateTime.now()
                                                            .difference(
                                                              announcement
                                                                      .createdAt ??
                                                                  DateTime.now(),
                                                            )
                                                            .inDays <=
                                                        1;

                                                    if (announcement
                                                            .youtubeLink !=
                                                        null) {
                                                      initializeVideo(
                                                        announcement
                                                            .youtubeLink!,
                                                      );
                                                    }

                                                    return Container(
                                                      margin:
                                                          const EdgeInsets.only(
                                                            bottom: 16,
                                                          ),
                                                      decoration: BoxDecoration(
                                                        color: Colors.white,
                                                        borderRadius:
                                                            BorderRadius.circular(
                                                              16,
                                                            ),
                                                        border:
                                                            isNew
                                                                ? Border.all(
                                                                  color: AppColors
                                                                      .primary
                                                                      .withValues(
                                                                        alpha:
                                                                            0.3,
                                                                      ),
                                                                  width: 2,
                                                                )
                                                                : null,
                                                        boxShadow: [
                                                          BoxShadow(
                                                            color: Colors.grey
                                                                .withValues(
                                                                  alpha: 0.08,
                                                                ),
                                                            blurRadius: 12,
                                                            offset:
                                                                const Offset(
                                                                  0,
                                                                  4,
                                                                ),
                                                          ),
                                                        ],
                                                      ),
                                                      child: Column(
                                                        crossAxisAlignment:
                                                            CrossAxisAlignment
                                                                .start,
                                                        children: [
                                                          // Header with title and date
                                                          Container(
                                                            width:
                                                                double.infinity,
                                                            padding:
                                                                const EdgeInsets.all(
                                                                  16,
                                                                ),
                                                            decoration: BoxDecoration(
                                                              color:
                                                                  isNew
                                                                      ? AppColors
                                                                          .primary
                                                                          .withValues(
                                                                            alpha:
                                                                                0.05,
                                                                          )
                                                                      : Colors
                                                                          .grey[50],
                                                              borderRadius:
                                                                  const BorderRadius.only(
                                                                    topLeft:
                                                                        Radius.circular(
                                                                          16,
                                                                        ),
                                                                    topRight:
                                                                        Radius.circular(
                                                                          16,
                                                                        ),
                                                                  ),
                                                            ),
                                                            child: Row(
                                                              children: [
                                                                Container(
                                                                  width: 32,
                                                                  height: 32,
                                                                  decoration: BoxDecoration(
                                                                    color:
                                                                        isNew
                                                                            ? AppColors.primary
                                                                            : Colors.grey[400],
                                                                    borderRadius:
                                                                        BorderRadius.circular(
                                                                          8,
                                                                        ),
                                                                  ),
                                                                  child: Center(
                                                                    child: Text(
                                                                      '${index + 1}',
                                                                      style: const TextStyle(
                                                                        color:
                                                                            Colors.white,
                                                                        fontSize:
                                                                            14,
                                                                        fontWeight:
                                                                            FontWeight.bold,
                                                                      ),
                                                                    ),
                                                                  ),
                                                                ),
                                                                const SizedBox(
                                                                  width: 12,
                                                                ),
                                                                Expanded(
                                                                  child: Column(
                                                                    crossAxisAlignment:
                                                                        CrossAxisAlignment
                                                                            .start,
                                                                    children: [
                                                                      Row(
                                                                        children: [
                                                                          Expanded(
                                                                            child: Text(
                                                                              announcement.title ??
                                                                                  'Announcement',
                                                                              style: TextStyle(
                                                                                fontSize:
                                                                                    16,
                                                                                fontWeight:
                                                                                    FontWeight.w600,
                                                                                color:
                                                                                    isNew
                                                                                        ? AppColors.primary
                                                                                        : Colors.black87,
                                                                              ),
                                                                            ),
                                                                          ),
                                                                          if (isNew)
                                                                            Container(
                                                                              padding: const EdgeInsets.symmetric(
                                                                                horizontal:
                                                                                    8,
                                                                                vertical:
                                                                                    4,
                                                                              ),
                                                                              decoration: BoxDecoration(
                                                                                color:
                                                                                    Colors.red,
                                                                                borderRadius: BorderRadius.circular(
                                                                                  12,
                                                                                ),
                                                                              ),
                                                                              child: const Text(
                                                                                'NEW',
                                                                                style: TextStyle(
                                                                                  color:
                                                                                      Colors.white,
                                                                                  fontSize:
                                                                                      10,
                                                                                  fontWeight:
                                                                                      FontWeight.bold,
                                                                                ),
                                                                              ),
                                                                            ),
                                                                        ],
                                                                      ),
                                                                      const SizedBox(
                                                                        height:
                                                                            4,
                                                                      ),
                                                                      Text(
                                                                        'Published on ${defaultFullDateFormat(announcement.createdAt!)}',
                                                                        style: TextStyle(
                                                                          fontSize:
                                                                              12,
                                                                          color:
                                                                              Colors.grey[600],
                                                                          fontStyle:
                                                                              FontStyle.italic,
                                                                        ),
                                                                      ),
                                                                    ],
                                                                  ),
                                                                ),
                                                              ],
                                                            ),
                                                          ),

                                                          // Content
                                                          Padding(
                                                            padding:
                                                                const EdgeInsets.all(
                                                                  16,
                                                                ),
                                                            child: Column(
                                                              crossAxisAlignment:
                                                                  CrossAxisAlignment
                                                                      .start,
                                                              children: [
                                                                // Media content
                                                                if (announcement
                                                                        .fileUrl !=
                                                                    null) ...[
                                                                  Container(
                                                                    margin:
                                                                        const EdgeInsets.only(
                                                                          bottom:
                                                                              16,
                                                                        ),
                                                                    decoration: BoxDecoration(
                                                                      borderRadius:
                                                                          BorderRadius.circular(
                                                                            12,
                                                                          ),
                                                                      color:
                                                                          Colors
                                                                              .grey[50],
                                                                    ),
                                                                    child:
                                                                        isImage(
                                                                              announcement.fileUrl,
                                                                            )
                                                                            ? ClipRRect(
                                                                              borderRadius: BorderRadius.circular(
                                                                                12,
                                                                              ),
                                                                              child: Image.network(
                                                                                announcement.fileUrl,
                                                                                width:
                                                                                    double.infinity,
                                                                                fit:
                                                                                    BoxFit.cover,
                                                                              ),
                                                                            )
                                                                            : Container(
                                                                              padding: const EdgeInsets.all(
                                                                                16,
                                                                              ),
                                                                              child: Column(
                                                                                children: [
                                                                                  // Audio player header
                                                                                  Row(
                                                                                    children: [
                                                                                      Container(
                                                                                        width:
                                                                                            40,
                                                                                        height:
                                                                                            40,
                                                                                        decoration: BoxDecoration(
                                                                                          color: AppColors.primary.withValues(
                                                                                            alpha:
                                                                                                0.1,
                                                                                          ),
                                                                                          borderRadius: BorderRadius.circular(
                                                                                            8,
                                                                                          ),
                                                                                        ),
                                                                                        child: const Icon(
                                                                                          Icons.audiotrack,
                                                                                          color:
                                                                                              AppColors.primary,
                                                                                          size:
                                                                                              20,
                                                                                        ),
                                                                                      ),
                                                                                      const SizedBox(
                                                                                        width:
                                                                                            12,
                                                                                      ),
                                                                                      Expanded(
                                                                                        child: Column(
                                                                                          crossAxisAlignment:
                                                                                              CrossAxisAlignment.start,
                                                                                          children: [
                                                                                            const Text(
                                                                                              'Audio Announcement',
                                                                                              style: TextStyle(
                                                                                                fontSize:
                                                                                                    14,
                                                                                                fontWeight:
                                                                                                    FontWeight.w600,
                                                                                              ),
                                                                                            ),
                                                                                            Text(
                                                                                              announcement.title ??
                                                                                                  'Audio File',
                                                                                              style: TextStyle(
                                                                                                fontSize:
                                                                                                    12,
                                                                                                color:
                                                                                                    Colors.grey[600],
                                                                                              ),
                                                                                              maxLines:
                                                                                                  1,
                                                                                              overflow:
                                                                                                  TextOverflow.ellipsis,
                                                                                            ),
                                                                                          ],
                                                                                        ),
                                                                                      ),
                                                                                    ],
                                                                                  ),
                                                                                  const SizedBox(
                                                                                    height:
                                                                                        16,
                                                                                  ),

                                                                                  // Audio controls
                                                                                  Container(
                                                                                    padding: const EdgeInsets.all(
                                                                                      16,
                                                                                    ),
                                                                                    decoration: BoxDecoration(
                                                                                      color:
                                                                                          Colors.white,
                                                                                      borderRadius: BorderRadius.circular(
                                                                                        12,
                                                                                      ),
                                                                                      border: Border.all(
                                                                                        color:
                                                                                            Colors.grey[200]!,
                                                                                      ),
                                                                                    ),
                                                                                    child: Column(
                                                                                      children: [
                                                                                        // Progress slider
                                                                                        SliderTheme(
                                                                                          data: SliderTheme.of(
                                                                                            context,
                                                                                          ).copyWith(
                                                                                            activeTrackColor:
                                                                                                AppColors.primary,
                                                                                            inactiveTrackColor:
                                                                                                Colors.grey[300],
                                                                                            thumbColor:
                                                                                                AppColors.primary,
                                                                                            overlayColor: AppColors.primary.withValues(
                                                                                              alpha:
                                                                                                  0.2,
                                                                                            ),
                                                                                            thumbShape: const RoundSliderThumbShape(
                                                                                              enabledThumbRadius:
                                                                                                  8,
                                                                                            ),
                                                                                            trackHeight:
                                                                                                4,
                                                                                          ),
                                                                                          child: Slider(
                                                                                            min:
                                                                                                0.0,
                                                                                            value:
                                                                                                audioState.position.inMilliseconds.toDouble(),
                                                                                            max:
                                                                                                audioState.duration.inMilliseconds.toDouble(),
                                                                                            onChanged: (
                                                                                              value,
                                                                                            ) {
                                                                                              audioController.seekTo(
                                                                                                Duration(
                                                                                                  milliseconds:
                                                                                                      value.toInt(),
                                                                                                ),
                                                                                              );
                                                                                            },
                                                                                          ),
                                                                                        ),

                                                                                        // Controls and time
                                                                                        Row(
                                                                                          mainAxisAlignment:
                                                                                              MainAxisAlignment.spaceBetween,
                                                                                          children: [
                                                                                            Text(
                                                                                              formatDuration(
                                                                                                audioState.position,
                                                                                              ),
                                                                                              style: TextStyle(
                                                                                                fontSize:
                                                                                                    12,
                                                                                                color:
                                                                                                    Colors.grey[600],
                                                                                              ),
                                                                                            ),
                                                                                            Container(
                                                                                              width:
                                                                                                  56,
                                                                                              height:
                                                                                                  56,
                                                                                              decoration: BoxDecoration(
                                                                                                color:
                                                                                                    AppColors.primary,
                                                                                                shape:
                                                                                                    BoxShape.circle,
                                                                                                boxShadow: [
                                                                                                  BoxShadow(
                                                                                                    color: AppColors.primary.withValues(
                                                                                                      alpha:
                                                                                                          0.3,
                                                                                                    ),
                                                                                                    blurRadius:
                                                                                                        8,
                                                                                                    offset: const Offset(
                                                                                                      0,
                                                                                                      4,
                                                                                                    ),
                                                                                                  ),
                                                                                                ],
                                                                                              ),
                                                                                              child: IconButton(
                                                                                                onPressed: () {
                                                                                                  if (audioState.state ==
                                                                                                          AudioPlayerState.playing &&
                                                                                                      announcement.fileUrl ==
                                                                                                          audioState.currentUrl) {
                                                                                                    audioController.pause();
                                                                                                  } else {
                                                                                                    if (audioState.state ==
                                                                                                            AudioPlayerState.paused &&
                                                                                                        announcement.fileUrl ==
                                                                                                            audioState.currentUrl) {
                                                                                                      audioController.resume();
                                                                                                    } else {
                                                                                                      audioController.playAudio(
                                                                                                        announcement.fileUrl,
                                                                                                        announcement.title ??
                                                                                                            "Announcement",
                                                                                                      );
                                                                                                    }
                                                                                                  }
                                                                                                },
                                                                                                icon: Icon(
                                                                                                  audioState.state ==
                                                                                                              AudioPlayerState.playing &&
                                                                                                          announcement.fileUrl ==
                                                                                                              audioState.currentUrl
                                                                                                      ? Icons.pause
                                                                                                      : Icons.play_arrow,
                                                                                                  color:
                                                                                                      Colors.white,
                                                                                                  size:
                                                                                                      28,
                                                                                                ),
                                                                                              ),
                                                                                            ),
                                                                                            Text(
                                                                                              formatDuration(
                                                                                                audioState.duration,
                                                                                              ),
                                                                                              style: TextStyle(
                                                                                                fontSize:
                                                                                                    12,
                                                                                                color:
                                                                                                    Colors.grey[600],
                                                                                              ),
                                                                                            ),
                                                                                          ],
                                                                                        ),
                                                                                      ],
                                                                                    ),
                                                                                  ),
                                                                                ],
                                                                              ),
                                                                            ),
                                                                  ),
                                                                ],

                                                                // YouTube video
                                                                if (announcement
                                                                            .youtubeLink !=
                                                                        null &&
                                                                    youtubePlayerController !=
                                                                        null) ...[
                                                                  Container(
                                                                    margin:
                                                                        const EdgeInsets.only(
                                                                          bottom:
                                                                              16,
                                                                        ),
                                                                    decoration: BoxDecoration(
                                                                      borderRadius:
                                                                          BorderRadius.circular(
                                                                            12,
                                                                          ),
                                                                      boxShadow: [
                                                                        BoxShadow(
                                                                          color: Colors.grey.withValues(
                                                                            alpha:
                                                                                0.1,
                                                                          ),
                                                                          blurRadius:
                                                                              8,
                                                                          offset: const Offset(
                                                                            0,
                                                                            4,
                                                                          ),
                                                                        ),
                                                                      ],
                                                                    ),
                                                                    child: ClipRRect(
                                                                      borderRadius:
                                                                          BorderRadius.circular(
                                                                            12,
                                                                          ),
                                                                      child: YoutubePlayer(
                                                                        controller:
                                                                            youtubePlayerController!,
                                                                        showVideoProgressIndicator:
                                                                            true,
                                                                        progressIndicatorColor:
                                                                            AppColors.primary,
                                                                      ),
                                                                    ),
                                                                  ),
                                                                ],

                                                                // HTML content
                                                                if (announcement
                                                                        .html !=
                                                                    null) ...[
                                                                  Container(
                                                                    padding:
                                                                        const EdgeInsets.all(
                                                                          16,
                                                                        ),
                                                                    decoration: BoxDecoration(
                                                                      color:
                                                                          Colors
                                                                              .grey[50],
                                                                      borderRadius:
                                                                          BorderRadius.circular(
                                                                            12,
                                                                          ),
                                                                    ),
                                                                    child: Html(
                                                                      data:
                                                                          announcement
                                                                              .html,
                                                                      style: {
                                                                        "body": Style(
                                                                          margin:
                                                                              Margins.zero,
                                                                          padding:
                                                                              HtmlPaddings.zero,
                                                                          fontSize: FontSize(
                                                                            14,
                                                                          ),
                                                                          color:
                                                                              Colors.grey[700],
                                                                          lineHeight: const LineHeight(
                                                                            1.5,
                                                                          ),
                                                                        ),
                                                                        "p": Style(
                                                                          margin: Margins.only(
                                                                            bottom:
                                                                                8,
                                                                          ),
                                                                        ),
                                                                        "strong": Style(
                                                                          color:
                                                                              AppColors.primary,
                                                                          fontWeight:
                                                                              FontWeight.w600,
                                                                        ),
                                                                        "h1, h2, h3, h4, h5, h6": Style(
                                                                          color:
                                                                              AppColors.primary,
                                                                          fontWeight:
                                                                              FontWeight.w600,
                                                                        ),
                                                                      },
                                                                    ),
                                                                  ),
                                                                ],
                                                              ],
                                                            ),
                                                          ),
                                                        ],
                                                      ),
                                                    );
                                                  },
                                                );
                                              },
                                            ),
                                          ),
                                        ],
                                      ),
                                    );
                                  },
                                );
                              },
                              child: Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 16,
                                  vertical: 8,
                                ),
                                decoration: BoxDecoration(
                                  color: AppColors.primary.withValues(
                                    alpha: 0.1,
                                  ),
                                  borderRadius: BorderRadius.circular(20),
                                  border: Border.all(
                                    color: AppColors.primary.withValues(
                                      alpha: 0.3,
                                    ),
                                    width: 1,
                                  ),
                                ),
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    const Icon(
                                      Icons.expand_more,
                                      color: AppColors.primary,
                                      size: 16,
                                    ),
                                    const SizedBox(width: 6),
                                    Text(
                                      'Show All (${widget.announcements.length})',
                                      style: const TextStyle(
                                        color: AppColors.primary,
                                        fontWeight: FontWeight.w600,
                                        fontSize: 14,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            );
                          },
                        )
                        : const SizedBox(),
                  ],
                );
              },
            ),

          /// LastModule or Feature
  //        if (widget.featuredType != null && widget.featuredType != "None")
  // Card(
  //   elevation: 2,
  //   margin: const EdgeInsets.symmetric(vertical: 8),
  //   shape: RoundedRectangleBorder(
  //     borderRadius: Default.borderRadius8,
  //   ),
  //   color: Colors.white,
  //   child: Column(
  //     children: [
  //       ListTile(
  //         leading: Card(
  //           elevation: 0,
  //           color: Colors.grey.shade50,
  //           child: const Padding(
  //             padding: EdgeInsets.all(8.0),
  //             child: Icon(
  //               Icons.school_outlined,
  //               size: 35,
  //               color: AppColors.primary,
  //             ),
  //           ),
  //         ),
  //         title: Text(
  //           _getFeaturedTitle(),
  //           style: TextTheme.of(context).titleMedium,
  //           overflow: TextOverflow.ellipsis,
  //         ),
  //         subtitle: widget.featuredType == 'Class'
  //             ? Text(
  //                 '${widget.featuredTypeData?['class_name'] ?? ''}',
  //                 style: TextTheme.of(context).titleMedium,
  //                 overflow: TextOverflow.ellipsis,
  //               )
  //             : null,
  //         trailing: Row(
  //           mainAxisSize: MainAxisSize.min,
  //           children: [
  //             // Reference icon (like in old code)
  //             if (widget.featuredTypeData?['reference']?['reference_text'] != null)
  //               IconButton(
  //                 icon: const Icon(
  //                   Icons.assignment,
  //                   color: AppColors.primary,
  //                 ),
  //                 onPressed: () {
  //                   showModalBottomSheet(
  //                     context: context,
  //                     isScrollControlled: true,
  //                     builder: (context) {
  //                       return ReferenceBottomSheet(
  //                         title: widget.featuredTypeData?['class_name'] ?? '',
  //                         reference: widget.featuredTypeData?['reference']
  //                                 ?['reference_text'] ??
  //                             '',
  //                         classNo: widget.featuredTypeData?['module_no'] ?? 0,
  //                       );
  //                     },
  //                   );
  //                 },
  //               ),
  //             // Description icon for final/model exams
  //             if (widget.featuredType?.toLowerCase() == 'final' ||
  //                 widget.featuredType?.toLowerCase() == 'model')
  //               IconButton(
  //                 icon: const Icon(
  //                   Icons.info_outline,
  //                   color: AppColors.primary,
  //                 ),
  //                 onPressed: () {
  //                   showDialog(
  //                     context: context,
  //                     builder: (context) => AlertDialog(
  //                       title: Text(_getFeaturedTitle()),
  //                       content: SingleChildScrollView(
  //                         child: Html(
  //                           data: widget.featuredType?.toLowerCase() == 'final'
  //                               ? (widget.finalExamInstructions?['html'] ??
  //                                   '<p>${AppStrings.examReminder}</p>')
  //                               : (widget.modelExamInstructions?['html'] ??
  //                                   '<p>${AppStrings.examReminder}</p>'),
  //                         ),
  //                       ),
  //                       actions: [
  //                         TextButton(
  //                           onPressed: () => Navigator.pop(context),
  //                           child: const Text('Close'),
  //                         ),
  //                       ],
  //                     ),
  //                   );
  //                 },
  //               ),
  //           ],
  //         ),
  //       ),
  //       Padding(
  //         padding: const EdgeInsets.all(16.0),
  //         child: _getFeatureChildren((widget.featuredType ?? '').toLowerCase()),
  //       ),
  //     ],
  //   ),
  // ),

  if (widget.featuredType != null && widget.featuredType != "None")
  FeatureExpansionSection(
    featuredType: widget.featuredType!,
    featuredTypeData: widget.featuredTypeData,
    courseName: widget.courseName,
    isEnrolled: widget.isEnrolled,
    isLive: widget.isLive,
    courseId: widget.courseId,
    endDate: widget.endDate,
    modelExamInstructions: widget.modelExamInstructions,
    finalExamInstructions: widget.finalExamInstructions,
    getFeatureChildren: _getFeatureChildren,
    getFeaturedTitle: _getFeaturedTitle,
    onExpand: () {
      if (widget.isLive && widget.isEnrolled) {
        announceController.collapse();
      }
      if (widget.isEnrolled && widget.isLive) {
        plannerController.collapse();
      }
      facultyController.collapse();
      summaryController.collapse();
      rankController.collapse();
    },
  ),
          /// Course Planner
          if (widget.isEnrolled && !widget.isCompleted && widget.isLive)
            ExpansionTile(
              controller: plannerController,
              onExpansionChanged: (value) {
                if (value) {
                  if (widget.isLive && widget.isEnrolled) {
                    announceController.collapse();
                  }
                  if (widget.isEnrolled && widget.isLive) {
                    featureController.collapse();
                  }
                  facultyController.collapse();
                  summaryController.collapse();
                  rankController.collapse();
                }
              },
              title: Text(
                'Course Planner',
                style: TextTheme.of(context).titleMedium,
                overflow: TextOverflow.ellipsis,
              ),
              childrenPadding: const EdgeInsets.all(15),
              leading: Card(
                elevation: 0,
                color: Colors.grey.shade50,
                child: const Padding(
                  padding: EdgeInsets.all(8.0),
                  child: Icon(
                    Icons.calendar_month_outlined,
                    size: 35,
                    color: AppColors.primary,
                  ),
                ),
              ),
              children: [
                ...List.generate(calendar.length, (index) {
                  final calender = calendar[index];
                  return MyStepper(
                    steps: MyStep(
                      completed: calender.date!.isBefore(DateTime.now()),
                      isFirst: index == 0,
                      isLast: index == calendar.length - 1,
                      title: calender.tittle ?? '',
                      subtitle: defaultDateFormat(calender.date!),
                    ),
                  );
                }),
                if (calendar.isEmpty && courseCalendar.isNotEmpty)
                  Html(
                    data: courseCalendar.first.html,
                    style: {
                      "p": Style(fontSize: FontSize(14), color: Colors.black87),
                    },
                  ),
                const SizedBox(height: 15),
                if (courseCalendar.isNotEmpty)
                  MyButton(
                    width: 200,
                    onTap: () async {
                      if (courseCalendar.isEmpty) {
                        Helper.showSheet(
                          message: 'Sorry PDF not available for this Module',
                          icon: Icons.circle_notifications_outlined,
                          color: Colors.orange,
                        );
                      } else {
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
                                url: courseCalendar.first.fileUrl ?? "",
                                fileName:
                                    'course_planner_${widget.courseName}.pdf',
                              ),
                        );
                      }
                    },
                    label: 'Download PDF',
                  ),
              ],
            ),

          /// faculty
          if (facultyData.isNotEmpty)
            ExpansionTile(
              controller: facultyController,
              onExpansionChanged: (value) {
                if (value) {
                  if (widget.isLive && widget.isEnrolled) {
                    announceController.collapse();
                  }
                  if (widget.isEnrolled && widget.isLive) {
                    featureController.collapse();
                  }
                  if (widget.isEnrolled && widget.isLive) {
                    plannerController.collapse();
                  }
                  summaryController.collapse();
                  rankController.collapse();
                }
              },
              title: Text(
                facultyData.length == 1 ? 'Faculty' : 'Faculties',
                style: TextTheme.of(context).titleMedium,
                overflow: TextOverflow.ellipsis,
              ),
              leading: Card(
                elevation: 0,
                color: Colors.grey.shade50,
                child: const Padding(
                  padding: EdgeInsets.all(8.0),
                  child: Icon(
                    Icons.person_outlined,
                    size: 35,
                    color: AppColors.primary,
                  ),
                ),
              ),
              children: [
                facultyData.isEmpty
                    ? const Text('Current No Data to Display')
                    : facultyData.length == 1
                    // Show bottom sheet content directly for single faculty
                    ? FacultyDetails(
                      faculty: facultyData[0],
                      controller: null,
                      isFromTab: true,
                    )
                    // Show faculty cards for multiple faculty
                    : Column(
                      children: List.generate(facultyData.length, (index) {
                        return InkWell(
                          onTap: () {
                            Default.defaultBottomSheet(
                              context: context,
                              initial: 0.6,
                              child: FacultyDetails(
                                faculty: facultyData[index],
                                controller: null,
                              ),
                            );
                          },
                          child: Padding(
                            padding: const EdgeInsets.only(bottom: 8.0),
                            child: Card(
                              color: Colors.white,
                              child: Padding(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 12.0,
                                  vertical: 8,
                                ),
                                child: Row(
                                  spacing: 20,
                                  children: [
                                    facultyData[index].photoUrl != false &&
                                            facultyData[index].photoUrl != null
                                        ? CircleAvatar(
                                          radius: 25,
                                          backgroundColor: Colors.green.shade50,
                                          backgroundImage: NetworkImage(
                                            '${facultyData[index].photoUrl}',
                                          ),
                                        )
                                        : const SizedBox.shrink(),
                                    Expanded(
                                      child: Text(
                                        facultyData[index].name ?? '',
                                        style:
                                            TextTheme.of(context).titleMedium,
                                      ),
                                    ),
                                    const Icon(CupertinoIcons.chevron_forward),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        );
                      }),
                    ),
              ],
            ),

          /// Summary
          /// /// Summary
if (summaries.isNotEmpty)
  ExpansionTile(
    controller: summaryController,
    // Removed initiallyExpanded from summary
    onExpansionChanged: (value) {
      if (value) {
        if (widget.isLive && widget.isEnrolled) {
          announceController.collapse();
        }
        if (widget.isEnrolled && widget.isLive) {
          featureController.collapse();
        }
        if (widget.isEnrolled && widget.isLive) {
          plannerController.collapse();
        }
        facultyController.collapse();
        rankController.collapse();
      }
    },
    title: Text(
      'Summary',
      style: TextTheme.of(context).titleMedium,
      overflow: TextOverflow.ellipsis,
    ),
    leading: Card(
      elevation: 0,
      color: Colors.grey.shade50,
      child: const Padding(
        padding: EdgeInsets.all(8.0),
        child: Icon(
          Icons.article_outlined,
          size: 35,
          color: AppColors.primary,
        ),
      ),
    ),
    children: [
      ...List.generate(
        summaries.length,
        (index) => Html(
          data: summaries[index].html,
          style: {
            "p": Style(fontSize: FontSize(15), color: Colors.black87),
          },
        ),
      ),
    ],
  ),
          // if (summaries.isNotEmpty)
          //   ExpansionTile(
          //     controller: summaryController,
          //     initiallyExpanded: true,
          //     onExpansionChanged: (value) {
          //       if (value) {
          //         if (widget.isLive && widget.isEnrolled) {
          //           announceController.collapse();
          //         }
          //         if (widget.isEnrolled && widget.isLive) {
          //           featureController.collapse();
          //         }
          //         if (widget.isEnrolled && widget.isLive) {
          //           plannerController.collapse();
          //         }
          //         facultyController.collapse();
          //         rankController.collapse();
          //       }
          //     },
          //     title: Text(
          //       'Summary',
          //       style: TextTheme.of(context).titleMedium,
          //       overflow: TextOverflow.ellipsis,
          //     ),
          //     leading: Card(
          //       elevation: 0,
          //       color: Colors.grey.shade50,
          //       child: const Padding(
          //         padding: EdgeInsets.all(8.0),
          //         child: Icon(
          //           Icons.article_outlined,
          //           size: 35,
          //           color: AppColors.primary,
          //         ),
          //       ),
          //     ),
          //     children: [
          //       ...List.generate(
          //         summaries.length,
          //         (index) => Html(
          //           data: summaries[index].html,
          //           style: {
          //             "p": Style(fontSize: FontSize(15), color: Colors.black87),
          //           },
          //         ),
          //       ),
          //     ],
          //   ),

          /// ranks
          if (ranks.isNotEmpty)
            ExpansionTile(
              initiallyExpanded: widget.isCompleted && !widget.isLive,
              controller: rankController,
              onExpansionChanged: (value) {
                if (value) {
                  if (widget.isLive && widget.isEnrolled) {
                    announceController.collapse();
                  }
                  if (widget.isEnrolled && widget.isLive) {
                    featureController.collapse();
                  }
                  if (widget.isEnrolled && widget.isLive) {
                    plannerController.collapse();
                  }
                  facultyController.collapse();
                  summaryController.collapse();
                }
              },
              title: Text(
                'Toppers',
                style: TextTheme.of(context).titleMedium,
                overflow: TextOverflow.ellipsis,
              ),
              leading: Card(
                elevation: 0,
                color: Colors.grey.shade50,
                child: const Padding(
                  padding: EdgeInsets.all(8.0),
                  child: Icon(
                    Icons.military_tech_outlined,
                    size: 35,
                    color: AppColors.primary,
                  ),
                ),
              ),
              children: [
                ...List.generate(ranks.length, (index) {
                  return Card(
                    child: ListTile(
                      leading: getMedalImage("${ranks[index].rank ?? ''}"),
                      title: Text(
                        '${ranks[index].candidate?.name}'.toUpperCase(),
                      ),
                      subtitle: Text(
                        '${ranks[index].candidate?.courseUser?.district?.name}',
                      ),
                    ),
                  );
                }),
              ],
            ),

          if (widget.instructions.isNotEmpty)
            ExpansionTile(
              title: Text(
                'Instructions',
                style: TextTheme.of(context).titleMedium,
                overflow: TextOverflow.ellipsis,
              ),
              leading: Card(
                elevation: 0,
                color: Colors.grey.shade50,
                child: const Padding(
                  padding: EdgeInsets.all(8.0),
                  child: Icon(
                    Icons.assignment_outlined,
                    size: 35,
                    color: AppColors.primary,
                  ),
                ),
              ),
              children: [
                ...List.generate(
                  widget.instructions.length,
                  (index) => Html(
                    data: widget.instructions[index]['html'],
                    style: {
                      "p": Style(fontSize: FontSize(15), color: Colors.black87),
                    },
                  ),
                ),
              ],
            ),

          const SizedBox(height: 15),
        ],
      ),
    );
  }

  int getLastAnnouncementsCount() {
    if (announcements.isNotEmpty) {
      var d =
          announcements
              .where(
                (element) =>
                    DateTime.now()
                        .difference(element.createdAt ?? DateTime.now())
                        .inDays <=
                    1,
              )
              .toList();
      return d.length;
    }
    return 0;
  }

  bool isImage(String? url) {
    if (url == null) return false;
    String extension = url.split('.').last;
    return extension != 'mp3';
  }

  String getLastModuleTitle(String moduleType, int classNo) {
    if (moduleType == 'Review') {
      return 'Parent Review';
    } else if (moduleType == 'Final' || moduleType == "Model") {
      return '$moduleType Exam';
    } else {
      return 'Class $classNo';
    }
  }

  Widget? getLastModuleSubtitle(String className) {
    if (className == 'Review' || className == 'Final' || className == 'Model') {
      return null;
    } else {
      return Text(className);
    }
  }

  String examTitle() {
    if (widget.lastModule?['examstatus'] == 'notAnswered') {
      return AppStrings.startExam;
    } else if (widget.lastModule?['examstatus'] != 'notAnswered' &&
        widget.lastModule?['module_type'] == 'Model') {
      return 'Re-Attempt Model Exam';
    } else if (widget.isResetExam) {
      return "Final Exam";
    } else if (widget.featuredType?.toLowerCase() == 'final') {
      return 'Review Exam';
    } else {
      return AppStrings.startExam;
    }
  }

  // Widget getFeatureChild() {
  //   bool isReset = widget.isResetExam;
  //   bool isExclusiveFinal =
  //       widget.lastModule?['module_type'] == 'Final' &&
  //       widget.lastModule?['examstatus'] != 'notAnswered';
  //   String type = widget.lastModule?['module_type'] ?? '';
  //
  //   if (widget.lastModule?['module_type'] == 'Final' ||
  //       widget.lastModule?['module_type'] == "Model") {
  //     return Column(
  //       spacing: 12,
  //       mainAxisSize: MainAxisSize.min,
  //       children: [
  //         isExclusiveFinal && !isReset
  //             ? const Text(
  //               'Already Submitted Exam',
  //               style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
  //             )
  //             : Text(
  //               type == 'Final'
  //                   ? (widget.finalExamInstructions != null
  //                       ? widget.finalExamInstructions!['title']
  //                       : AppStrings.examReminder)
  //                   : type == 'Model'
  //                   ? (widget.modelExamInstructions != null
  //                       ? widget.modelExamInstructions!['title']
  //                       : AppStrings.examReminder)
  //                   : AppStrings.examReminder,
  //               style: const TextStyle(
  //                 fontWeight: FontWeight.bold,
  //                 fontSize: 16,
  //               ),
  //             ),
  //         isExclusiveFinal && !isReset
  //             ? const Text('View Your Exam Result')
  //             : _getExamInstruction(),
  //         if (widget.lastModule?['module_type'] == 'Final' && widget.isLive)
  //           LiveNextCourseActive(startTime: widget.lastModule?['start_time']),
  //
  //         if (widget.lastModule?['start_time'] != null)
  //           Consumer(
  //             builder: (context, ref, child) {
  //               DateTime targetTime = DateTime.parse(
  //                 widget.lastModule?['start_time'] ?? '2025-06-20',
  //               );
  //               final duration = targetTime.difference(DateTime.now());
  //               return MyButton(
  //                 onTap: () async {
  //                   if (duration.isNegative == false) {
  //                     Helper.showSheet(
  //                       message:
  //                           'പൊതു പരീക്ഷ ആരംഭിക്കുമ്പോൾ ഈ ബട്ടൺ ആക്ടീവ് ആകും',
  //                       icon: Icons.circle_notifications_outlined,
  //                       color: Colors.orange,
  //                     );
  //                   } else if (isExclusiveFinal && !isReset) {
  //                     // Navigator.pop(context);
  //                     Default.defaultBottomSheet(
  //                       context: context,
  //                       initial: 0.6,
  //                       child: ModuleQuestionSheetWidget(
  //                         courseName:
  //                             widget.lastModule?['course_name'] ??
  //                             'Exam Review',
  //                         classNo: widget.lastModule?['module_no'] ?? 0,
  //                         isLive: widget.isLive,
  //                         moduleId: widget.lastModule?['module_id'] ?? 1,
  //                         courseId:
  //                             widget.lastModule?['courses_master_id'] ?? 1,
  //                         title: widget.lastModule?['class_name'] ?? '',
  //                         isFeature: true,
  //                         type: widget.lastModule?['module_type'] ?? '',
  //                         endDate: widget.endDate,
  //                       ),
  //                     );
  //                   } else {
  //                     try {
  //                       final response = await ref
  //                           .read(courseRepositoryProvider)
  //                           .startExam(widget.lastModule?['module_id'] ?? 0);
  //                       if (response['status'] == true) {
  //                         Get.to(
  //                           () => ModelExamScreen(
  //                             moduleId: widget.lastModule?['module_id'] ?? 0,
  //                             courseId:
  //                                 widget.lastModule?['courses_master_id'] ?? 0,
  //                             title: widget.lastModule?['class_name'] ?? 'Exam',
  //                             duration: response['duration'] ?? 120,
  //                             type:
  //                                 widget.lastModule?['module_type'] ?? 'Class',
  //                           ),
  //                         );
  //                       }
  //                     } catch (e) {
  //                       Helper.showSheet(message: e.toString(), failure: true);
  //                     }
  //                   }
  //                 },
  //                 label: examTitle(),
  //                 width: 250,
  //                 backgroundColor:
  //                     duration.isNegative
  //                         ? AppColors.primary
  //                         : Colors.grey.shade200,
  //                 foregroundColor:
  //                     duration.isNegative
  //                         ? AppColors.onPrimary
  //                         : Colors.grey.shade600,
  //               );
  //             },
  //           ),
  //       ],
  //     );
  //   } else if (widget.lastModule?['module_type'] == 'Review' &&
  //       widget.lastModule?['examstatus'] != 'notAnswered') {
  //     return const Center(child: Text("Already Submitted the Review"));
  //   } else {
  //     return ModuleQuestionSheetWidget(
  //       courseName: widget.lastModule?['course_name'] ?? '',
  //       classNo: widget.lastModule?['module_no'] ?? 1,
  //       isLive: widget.isEnrolled == false,
  //       moduleId: widget.lastModule?['module_id'] ?? 0,
  //       courseId: widget.lastModule?['courses_master_id'] ?? 0,
  //       title: widget.lastModule?['class_name'] ?? 'No Title',
  //       isFeature: true,
  //       reference: widget.lastModule?['reference']?['reference_text'] ?? '',
  //       type: widget.lastModule?['module_type'] ?? 'Class',
  //       endDate: widget.endDate,
  //     );
  //   }
  // }

  Widget _getExamInstruction() {
    if (widget.lastModule?['module_type'] == 'Class') {
      return const Text(AppStrings.finalExamReminderCondition);
    } else if (widget.lastModule?['module_type'] == 'Model') {
      if (widget.modelExamInstructions != null) {
        return Html(data: widget.modelExamInstructions?['html']);
      } else {
        return const Text(AppStrings.finalExamReminderCondition);
      }
    } else if (widget.lastModule?['module_type'] == 'Final') {
      if (widget.finalExamInstructions != null) {
        return Html(data: widget.finalExamInstructions!['html']);
      } else {
        return const Text(AppStrings.finalExamReminderCondition);
      }
    } else {
      return const Text(AppStrings.finalExamReminderCondition);
    }
  }

  Widget getMedalImage(String rank) {
    return Consumer(
      builder: (_, ref, __) {
        final medal = ref.watch(medalImageProvider(AppStrings.topperGold));
        return CircleAvatar(
          radius: 25,
          backgroundColor: Colors.white,
          backgroundImage: CachedNetworkImageProvider(
            medal.value ?? topperGradeMedal,
          ),
          child: Text(rank, style: TextTheme.of(context).titleLarge),
        );
      },
    );
  }

  bool isDateIsPassed(DateTime? date) {
    if (date == null) return false;
    final now = DateTime.now();
    return now.isAfter(date) || now.isAtSameMomentAs(date);
  }

  String getResultTitle() {
    if (isDateIsPassed(widget.certificateDate)) {
      return 'Certificate';
    } else if (isDateIsPassed(widget.feedbackDate)) {
      return 'Feedback';
    } else if (isDateIsPassed(widget.resultDate)) {
      return 'Result';
    } else {
      return 'Final Exam Review';
    }
  }

  Widget getResultChild() {
    if (isDateIsPassed(widget.certificateDate)) {
      return Column(
        spacing: 12,
        children: [
          widget.certificateAvailable == true
              ? Consumer(
                builder: (context, ref, child) {
                  final note = ref.watch(
                    courseHelperProvider(AppStrings.certificatePublishKey),
                  );
                  return note.when(
                    data: (data) => Html(data: data['html']),
                    error:
                        (error, stackTrace) =>
                            const Text('Certificate Published'),
                    loading: () => const SizedBox.shrink(),
                  );
                },
              )
              : const Text(
                "കോഴ്സ് വിജയകരമായി പൂർത്തീകരിച്ചവർക്ക് മാത്രമേ Certificate ലഭിക്കുകയുള്ളൂ.",
                textAlign: TextAlign.center,
              ),
          MyButton(
            onTap:
                widget.certificateAvailable == false
                    ? null
                    : () {
                      Get.to(
                        () =>
                            CertificateDisplayScreen(courseId: widget.courseId),
                      );
                    },
            label: 'View Certificate',
            width: 250,
          ),
        ],
      );
    } else if (isDateIsPassed(widget.feedbackDate)) {
      return Column(
        spacing: 12,
        children: [
          const Text('Submit Your Course Feedback'),
          MyButton(
            onTap: () {
              Get.to(
                (() => SupportCourseFeedback(
                  title: widget.courseName,
                  courseId: widget.courseId,
                )),
              );
            },
            label: 'Submit Feedback',
            width: 250,
          ),
        ],
      );
    } else if (isDateIsPassed(widget.resultDate)) {
      return Column(
        spacing: 12,
        children: [
          const Text('Result Published'),
          MyButton(
            onTap: () {
              Get.to(() => GradeDetailsScreen(courseId: widget.courseId));
            },
            label: 'View Result',
            width: 250,
          ),
        ],
      );
    } else {
      return Column(
        spacing: 12,
        children: [
          const Text(
            'Already Submitted Exam',
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
          ),
          const Text('View Your Exam Result'),
          MyButton(
            onTap: () {
              Default.defaultBottomSheet(
                context: context,
                initial: 0.6,
                child: ModuleQuestionSheetWidget(
                  courseName:
                      widget.lastModule?['course_name'] ?? 'Exam Review',
                  classNo: widget.lastModule?['module_no'] ?? 0,
                  isLive: widget.isLive,
                  moduleId: widget.lastModule?['module_id'] ?? 1,
                  courseId: widget.lastModule?['courses_master_id'] ?? 1,
                  title: widget.lastModule?['class_name'] ?? '',
                  isFeature: true,
                  type: widget.lastModule?['module_type'] ?? '',
                  endDate: widget.endDate,
                ),
              );
            },
            label: 'Review Exam',
            width: 250,
          ),
        ],
      );
    }
  }
}


class FeatureExpansionSection extends StatefulWidget {
  final String featuredType;
  final Map<String, dynamic>? featuredTypeData;
  final String courseName;
  final bool isEnrolled;
  final bool isLive;
  final int courseId;
  final DateTime endDate;
  final Map<String, dynamic>? modelExamInstructions;
  final Map<String, dynamic>? finalExamInstructions;
  final Function(String) getFeatureChildren;
  final String Function() getFeaturedTitle;
  final VoidCallback onExpand;

  const FeatureExpansionSection({
    super.key,
    required this.featuredType,
    required this.featuredTypeData,
    required this.courseName,
    required this.isEnrolled,
    required this.isLive,
    required this.courseId,
    required this.endDate,
    required this.modelExamInstructions,
    required this.finalExamInstructions,
    required this.getFeatureChildren,
    required this.getFeaturedTitle,
    required this.onExpand,
  });

  @override
  State<FeatureExpansionSection> createState() => _FeatureExpansionSectionState();
}

class _FeatureExpansionSectionState extends State<FeatureExpansionSection> 
    with AutomaticKeepAliveClientMixin {
  
  @override
  bool get wantKeepAlive => true; // This prevents rebuilding
  
  bool _isExpanded = true; // Initially expanded

  @override
  Widget build(BuildContext context) {
    super.build(context); // Required for AutomaticKeepAliveClientMixin
    
    return ExpansionTile(
      key: const ValueKey('feature_expansion_tile'),
      initiallyExpanded: _isExpanded,
      onExpansionChanged: (value) {
        setState(() {
          _isExpanded = value;
        });
        if (value) {
          widget.onExpand(); // Collapse other sections
        }
      },
      backgroundColor: Colors.white,
      title: Text(
        widget.getFeaturedTitle(),
        style: Theme.of(context).textTheme.titleMedium,
        overflow: TextOverflow.ellipsis,
      ),
      subtitle: widget.featuredType == 'Class'
          ? Text(
              '${widget.featuredTypeData?['class_name'] ?? ''}',
              style: Theme.of(context).textTheme.bodyMedium,
              overflow: TextOverflow.ellipsis,
            )
          : null,
      leading: Card(
        elevation: 0,
        color: Colors.grey.shade50,
        child: const Padding(
          padding: EdgeInsets.all(8.0),
          child: Icon(
            Icons.school_outlined,
            size: 35,
            color: AppColors.primary,
          ),
        ),
      ),
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Reference icon
          if (widget.featuredTypeData?['reference']?['reference_text'] != null)
            IconButton(
              icon: const Icon(
                Icons.assignment,
                color: AppColors.primary,
              ),
              onPressed: () {
                showModalBottomSheet(
                  context: context,
                  isScrollControlled: true,
                  builder: (context) {
                    return ReferenceBottomSheet(
                      title: widget.featuredTypeData?['class_name'] ?? '',
                      reference: widget.featuredTypeData?['reference']
                              ?['reference_text'] ??
                          '',
                      classNo: widget.featuredTypeData?['module_no'] ?? 0,
                    );
                  },
                );
              },
            ),
          // Description icon for final/model exams
          if (widget.featuredType.toLowerCase() == 'final' ||
              widget.featuredType.toLowerCase() == 'model')
            IconButton(
              icon: const Icon(
                Icons.info_outline,
                color: AppColors.primary,
              ),
              onPressed: () {
                showDialog(
                  context: context,
                  builder: (context) => AlertDialog(
                    title: Text(widget.getFeaturedTitle()),
                    content: SingleChildScrollView(
                      child: Html(
                        data: widget.featuredType.toLowerCase() == 'final'
                            ? (widget.finalExamInstructions?['html'] ??
                                '<p>${AppStrings.examReminder}</p>')
                            : (widget.modelExamInstructions?['html'] ??
                                '<p>${AppStrings.examReminder}</p>'),
                      ),
                    ),
                    actions: [
                      TextButton(
                        onPressed: () => Navigator.pop(context),
                        child: const Text('Close'),
                      ),
                    ],
                  ),
                );
              },
            ),
          // Default expand/collapse icon
          const Icon(Icons.expand_more),
        ],
      ),
      children: [
        Padding(
          padding: const EdgeInsets.all(16.0),
          child: widget.getFeatureChildren(widget.featuredType.toLowerCase()),
        ),
      ],
    );
  }
}