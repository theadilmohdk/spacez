import 'package:flutter/material.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:get/get.dart';
import 'package:peace_radio/feature/course/core/provider/course_helper.dart';
import 'package:peace_radio/feature/course/core/provider/medal_provider.dart';
import 'package:peace_radio/feature/course/core/provider/user_profile_provider.dart';
import 'package:peace_radio/feature/course/core/routes/app_routes.dart';
import 'package:peace_radio/feature/course/core/theme/app_color.dart';
import 'package:peace_radio/feature/course/core/widget/app_app_bar.dart';
import 'package:peace_radio/feature/course/features/profile/model/grade_view_model.dart';
import 'package:peace_radio/feature/course/features/profile/repository/course_reset_repository.dart';
import 'package:peace_radio/feature/course/features/profile/viewmodel/grade_provider.dart';
import 'package:peace_radio/feature/course/utils/constant/app_strings.dart';
import 'package:peace_radio/feature/course/utils/helper/helper.dart';
import 'package:youtube_player_flutter/youtube_player_flutter.dart';

class GradeDetailsScreen extends ConsumerWidget {
  final int courseId;

  const GradeDetailsScreen({super.key, required this.courseId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final gradeProvider = ref.watch(gradeDetailsViewProvider(courseId));

    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA),
      body: gradeProvider.when(
        data: (data) => _buildContent(context, ref, data, data.type ?? '',gradeProvider),
        error: (error, stackTrace) => _buildErrorState(context),
        loading: () => _buildLoadingState(),
      ),
    );
  }

  Widget _buildContent(
    BuildContext context,
    WidgetRef ref,
    GradeViewModel data,
    String type,
    AsyncValue<GradeViewModel> gradeProvider,
  ) {
    return Column(
      children: [
        AppAppBar(title: gradeProvider.value?.courseMaster?.courseName ?? '',showBack: true,),
        Expanded(
          child: SingleChildScrollView(
            child: Column(
              children: [
                // Header section with medal and user info
                _buildMediaSection(data.courseMaster),
                const SizedBox(height: 12),
                Container(
                  margin: const EdgeInsets.symmetric(horizontal: 20),
                  width: double.infinity,
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.7),
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(
                      color: AppColors.primary.withValues(alpha: 0.08),
                      width: 1,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: AppColors.primary.withValues(alpha: 0.08),
                        blurRadius: 4,
                        spreadRadius: 2,
                      )
                    ]
                  ),
                  child: Text(
                    data.courseMaster?.courseDescription??'-',
                    style: const TextStyle(fontSize: 14,fontWeight: FontWeight.w500),
                  ),
                ),
                const SizedBox(height: 12),
                Consumer(
                  builder: (context, ref, child) {
                    final user = ref.watch(userProfileProvider);
                    return Text(
                      '${user.value?.name?.toUpperCase() ?? 'STUDENT'}\'S RESULT',
                      style: const TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize: 18,
                      ),
                    );
                  },
                ),
                const SizedBox(height: 12),

                // Content section
                Container(
                  margin: const EdgeInsets.symmetric(horizontal: 20),
                  decoration: const BoxDecoration(
                    color: Color(0xFFF8F9FA),
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(25),
                      topRight: Radius.circular(25),
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Grade Overview Cards
                      const Text(
                        'Grade Overview',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w700,
                          color: Colors.black87,
                        ),
                      ),
                      const SizedBox(height: 16),
                      _buildGradeOverview(context, data),
                      const SizedBox(height: 10),
                      Center(child: _buildMedalImage(type)),
                      const SizedBox(height: 10),

                      // Detailed Grade Calculation
                      const Text(
                        'Detailed Grade Calculation',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w700,
                          color: Colors.black87,
                        ),
                      ),
                      const SizedBox(height: 16),

                      // Class Test Table
                      _buildSectionCard(
                        'Class Test Details',
                        Icons.quiz_outlined,
                        _buildClassTestTable(data),
                      ),
                      const SizedBox(height: 16),

                      // Assignment Table (if exists)
                      if (data.courseMaster?.wtAssignment != 0)
                        Column(
                          children: [
                            _buildSectionCard(
                              'Assignment Details',
                              Icons.assignment_outlined,
                              _buildAssignmentTable(data),
                            ),
                            const SizedBox(height: 16),
                          ],
                        ),

                      // Review Table (if exists)
                      if (data.courseMaster?.wtReview != 0)
                        Column(
                          children: [
                            _buildSectionCard(
                              'Parent Review Details',
                              Icons.rate_review_outlined,
                              _buildReviewTable(data),
                            ),
                            const SizedBox(height: 16),
                          ],
                        ),

                      // Final Exam Table
                      _buildSectionCard(
                        'Final Exam Details',
                        Icons.school_outlined,
                        _buildFinalTable(data),
                      ),
                      const SizedBox(height: 30),

                      // Reset Course Button
                      _buildResetButton(context, ref, data),
                      const SizedBox(height: 30),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildDefaultMedal() {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            Colors.amber.withValues(alpha: 0.3),
            Colors.orange.withValues(alpha: 0.1),
          ],
        ),
        shape: BoxShape.circle,
      ),
      child: const Icon(Icons.emoji_events, color: Colors.white, size: 50),
    );
  }

  Widget _buildGradeOverview(BuildContext context, dynamic data) {
    final List<Map<String, dynamic>> gradeData = [
      {
        'title': 'Class Test',
        'mark':
            '${data.classTestMark?.toStringAsFixed(1) ?? '-'}/${data.courseMaster?.wtClassTest ?? '-'}',
        'icon': Icons.quiz_outlined,
        'color': Colors.blue,
      },
      if (data.courseMaster?.wtAssignment != 0)
        {
          'title': 'Assignment',
          'mark':
              '${data.assignmentMark ?? '-'}/${data.courseMaster?.wtAssignment ?? '-'}',
          'icon': Icons.assignment_outlined,
          'color': Colors.orange,
        },
      if (data.courseMaster?.wtReview != 0)
        {
          'title': 'Parent Review',
          'mark':
              '${data.reviewMark ?? '-'}/${data.courseMaster?.wtReview ?? '-'}',
          'icon': Icons.rate_review_outlined,
          'color': Colors.purple,
        },
      {
        'title': 'Final Exam',
        'mark': '${data.finalMark ?? '-'}/${data.courseMaster?.wtFinal ?? '-'}',
        'icon': Icons.school_outlined,
        'color': Colors.green,
      },
      {
        'title': 'Total Marks',
        'mark': '${data.totalMark?.toStringAsFixed(1) ?? '-'}/100',
        'icon': Icons.calculate_outlined,
        'color': AppColors.primary,
      },
      {
        'title': 'Grade',
        'mark': data.grade ?? '-',
        'icon': Icons.emoji_events,
        'color': Colors.amber[700]!,
      },
    ];

    return Wrap(
      spacing: 12,
      runSpacing: 12,
      children: gradeData.map((item) => _buildGradeCard(item)).toList(),
    );
  }

  Widget _buildGradeCard(Map<String, dynamic> item) {
    return Container(
      width: (MediaQuery.of(Get.context!).size.width - 56) / 2,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: (item['color'] as Color).withValues(alpha: 0.2),
          width: 1,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withValues(alpha: 0.08),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: (item['color'] as Color).withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(
              item['icon'] as IconData,
              color: item['color'] as Color,
              size: 20,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            item['title'] as String,
            style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: Colors.black87,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 4),
          Text(
            item['mark'] as String,
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: item['color'] as Color,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Widget _buildSectionCard(String title, IconData icon, Widget content) {
    return Container(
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
      child: Column(
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: AppColors.primary.withValues(alpha: 0.05),
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(16),
                topRight: Radius.circular(16),
              ),
            ),
            child: Row(
              children: [
                Icon(icon, color: AppColors.primary, size: 20),
                const SizedBox(width: 8),
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: AppColors.primary,
                  ),
                ),
              ],
            ),
          ),
          content,
        ],
      ),
    );
  }

  Widget _buildClassTestTable(dynamic data) {
    return Table(
      defaultVerticalAlignment: TableCellVerticalAlignment.middle,
      children: [
        TableRow(
          decoration: BoxDecoration(
            color: AppColors.primary.withValues(alpha: 0.1),
          ),
          children: [
            _buildTableCell('Test', isHeader: true),
            _buildTableCell('Mark', isHeader: true),
            _buildTableCell('Weightage', isHeader: true),
          ],
        ),
        ...List.generate(data.moduleReports.length, (index) {
          final report = data.moduleReports[index];
          return TableRow(
            decoration: BoxDecoration(
              color: index.isOdd ? Colors.grey[50] : Colors.white,
            ),
            children: [
              _buildTableCell('${index + 1}'),
              _buildTableCell('${report.mark ?? '-'}/${report.outOfMark}'),
              _buildTableCell(
                "${report.wtMark?.substring(0, 3) ?? '-'}/${data.wtSingleClassTest?.toStringAsFixed(1) ?? '-'}",
              ),
            ],
          );
        }),
        TableRow(
          decoration: BoxDecoration(
            color: AppColors.primary.withValues(alpha: 0.1),
          ),
          children: [
            _buildTableCell('Total', isHeader: true),
            _buildTableCell(
              '${data.rawClassTestMark}/${data.maxClassTestMark}',
              isHeader: true,
            ),
            _buildTableCell(
              '${data.classTestMark}/${data.courseMaster?.wtClassTest}',
              isHeader: true,
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildAssignmentTable(GradeViewModel data) {
    return Table(
      defaultVerticalAlignment: TableCellVerticalAlignment.middle,
      children: [
        TableRow(
          decoration: BoxDecoration(
            color: AppColors.primary.withValues(alpha: 0.1),
          ),
          children: [
            _buildTableCell('Assignment', isHeader: true),
            _buildTableCell('Mark', isHeader: true),
            _buildTableCell('Weightage', isHeader: true),
          ],
        ),
        TableRow(
          decoration: const BoxDecoration(color: Colors.white),
          children: [
            _buildTableCell('1'),
            _buildTableCell(
              '${data.rawAssignmentMark}/${data.maxAssignmentMark}',
            ),
            _buildTableCell(
              '${data.assignmentMark}/${data.courseMaster?.wtAssignment ?? '-'}',
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildReviewTable(GradeViewModel data) {
    return Table(
      defaultVerticalAlignment: TableCellVerticalAlignment.middle,
      children: [
        TableRow(
          decoration: BoxDecoration(
            color: AppColors.primary.withValues(alpha: 0.1),
          ),
          children: [
            _buildTableCell('Review', isHeader: true),
            _buildTableCell('Mark', isHeader: true),
            _buildTableCell('Weightage', isHeader: true),
          ],
        ),
        TableRow(
          decoration: const BoxDecoration(color: Colors.white),
          children: [
            _buildTableCell('1'),
            _buildTableCell('${data.rawReviewMark}/${data.maxReviewMark}'),
            _buildTableCell(
              '${data.reviewMark}/${data.courseMaster?.wtReview ?? '-'}',
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildFinalTable(GradeViewModel data) {
    return Table(
      defaultVerticalAlignment: TableCellVerticalAlignment.middle,
      children: [
        TableRow(
          decoration: BoxDecoration(
            color: AppColors.primary.withValues(alpha: 0.1),
          ),
          children: [
            _buildTableCell('Final Exam', isHeader: true),
            _buildTableCell('Mark', isHeader: true),
            _buildTableCell('Weightage', isHeader: true),
          ],
        ),
        TableRow(
          decoration: const BoxDecoration(color: Colors.white),
          children: [
            _buildTableCell('1'),
            _buildTableCell('${data.rawFinalMark}/${data.maxFinalMark}'),
            _buildTableCell(
              '${data.finalMark}/${data.courseMaster?.wtFinal ?? '-'}',
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildTableCell(String text, {bool isHeader = false}) {
    return Padding(
      padding: const EdgeInsets.all(12.0),
      child: Text(
        text,
        textAlign: TextAlign.center,
        style: TextStyle(
          fontWeight: isHeader ? FontWeight.w600 : FontWeight.w500,
          fontSize: 14,
          color: isHeader ? AppColors.primary : Colors.black87,
        ),
      ),
    );
  }

  Widget _buildResetButton(BuildContext context, WidgetRef ref, dynamic data) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.red.withValues(alpha: 0.2), width: 1),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withValues(alpha: 0.08),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Icon(Icons.warning_outlined, color: Colors.red[400], size: 48),
            const SizedBox(height: 16),
            const Text(
              'Reset Course Progress',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600,
                color: Colors.black87,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'This will permanently delete all your progress for this course',
              style: TextStyle(fontSize: 14, color: Colors.grey[600]),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: () => _showResetDialog(context, ref, data),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.red,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                icon: const Icon(Icons.delete_outline, size: 20),
                label: const Text(
                  'Reset Course',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showResetDialog(BuildContext context, WidgetRef ref, dynamic data) {
    showDialog(
      context: context,
      builder:
          (context) => AlertDialog(
            backgroundColor: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            title: Row(
              children: [
                Icon(Icons.warning_outlined, color: Colors.red[400], size: 24),
                const SizedBox(width: 8),
                const Text(
                  'Reset Course',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
                ),
              ],
            ),
            content: Consumer(
              builder: (context, ref, child) {
                final note = ref.watch(
                  courseHelperProvider(AppStrings.courseDropKey),
                );
                return note.when(
                  data: (data) => Html(data: data['html']),
                  error:
                      (error, stackTrace) =>
                          const Text(AppStrings.courseResetCondition),
                  loading: () => const Text(AppStrings.courseResetCondition),
                );
              },
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text(
                  'Cancel',
                  style: TextStyle(
                    color: Colors.grey,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              ElevatedButton(
                onPressed: () async {
                  Navigator.pop(context);
                  try {
                    final result = await ref
                      .read(courseResetRepositoryProvider)
                      .resetCourse(data.courseMaster?.id ?? 0);
                      Helper.showSheet(message: result,success: true,showButton: true,onBack: () {
                        Get.offAllNamed(AppRoutes.dashboard);
                      },);
                  } catch (e) {
                    Helper.showSheet(message: e.toString(),failure: true);
                  }
                  
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.red,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                child: const Text(
                  'Reset',
                  style: TextStyle(fontWeight: FontWeight.w600),
                ),
              ),
            ],
          ),
    );
  }

  Widget _buildErrorState(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(40),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 120,
              height: 120,
              decoration: BoxDecoration(
                color: Colors.red[50],
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.error_outline,
                size: 60,
                color: Colors.red[400],
              ),
            ),
            const SizedBox(height: 24),
            const Text(
              'Unable to Load Grade Details',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w600,
                color: Colors.black87,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Please check your connection and try again',
              style: TextStyle(fontSize: 14, color: Colors.grey[600]),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLoadingState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 60,
            height: 60,
            decoration: BoxDecoration(
              color: AppColors.primary.withValues(alpha: 0.1),
              shape: BoxShape.circle,
            ),
            child: const Center(
              child: SizedBox(
                width: 30,
                height: 30,
                child: CircularProgressIndicator(
                  strokeWidth: 3,
                  valueColor: AlwaysStoppedAnimation<Color>(AppColors.primary),
                ),
              ),
            ),
          ),
          const SizedBox(height: 24),
          Text(
            'Loading grade details...',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w500,
              color: Colors.grey[600],
            ),
          ),
        ],
      ),
    );
  }

  String getGradeImageType(String status) {
    switch (status) {
      case 'SILVER':
        return AppStrings.silverMedal;
      case 'GOLD':
        return AppStrings.goldMedal;
      default:
        return AppStrings.silverMedal;
    }
  }

  // Add this new method to your class
  Widget _buildMediaSection(CourseMaster? data) {
    // Check if result_video exists and has youtube_link
    var youtubeLink;
    var resultImage;
    if (data!.resultVideo.isNotEmpty) {
      youtubeLink = data.resultVideo.first.youtubeLink;
      resultImage = data.resultVideo.first.fileUrl;
    }
    var bannerImage = data?.bannerImageUrl;

    return Container(
      width: double.infinity,
      clipBehavior: Clip.antiAlias,
      height: 200,
      padding: const EdgeInsets.all(5),
      margin: const EdgeInsets.only(left: 20, right: 20, top: 20),
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.shade300,
            spreadRadius: 1,
            blurRadius: 5,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(16),
        child: _buildMediaContent(youtubeLink, resultImage, bannerImage),
      ),
    );
  }

  Widget _buildMediaContent(youtubeLink, fileUrl, bannerImageUrl) {
    // Priority 1: YouTube video
    if (youtubeLink != null && youtubeLink.isNotEmpty && youtubeLink != false) {
      final videoId = YoutubePlayer.convertUrlToId(youtubeLink);
      return YoutubePlayer(
        controller: YoutubePlayerController(
          initialVideoId: videoId ?? '',
          flags: const YoutubePlayerFlags(
            autoPlay: false,
            mute: false,
            enableCaption: true,
            loop: false,
            forceHD: false,
          ),
        ),
        showVideoProgressIndicator: true,
        progressIndicatorColor: AppColors.primary,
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
      );
    } else if (fileUrl != null && fileUrl.isNotEmpty && fileUrl != false) {
      return Image.network(
        fileUrl,
        width: double.infinity,
        height: double.infinity,
        fit: BoxFit.cover,
        errorBuilder: (context, error, stackTrace) {
          // If file URL fails, try banner image
          return const SizedBox.shrink();
        },
      );
    } else if (bannerImageUrl != null &&
        bannerImageUrl.isNotEmpty &&
        bannerImageUrl != false) {
      return Image.network(
        bannerImageUrl,
        width: double.infinity,
        height: double.infinity,
        fit: BoxFit.cover,
        errorBuilder: (context, error, stackTrace) {
          return const SizedBox.shrink();
        },
      );
    } else {
      return const SizedBox.shrink();
    }
  }

  Widget _buildMedalImage(String type) {
    return Consumer(
      builder: (context, ref, child) {
        final medal = ref.watch(medalImageProvider(getGradeImageType(type)));
        return ClipOval(
          child:
              medal.hasValue
                  ? Image.network(
                    height: 100,
                    width: 100,
                    medal.value ??
                        "https://prmsv2.peaceradio.com/course/file/1745039644.png",
                    fit: BoxFit.cover,
                    errorBuilder:
                        (context, error, stackTrace) => _buildDefaultMedal(),
                  )
                  : _buildDefaultMedal(),
        );
      },
    );
  }
}
