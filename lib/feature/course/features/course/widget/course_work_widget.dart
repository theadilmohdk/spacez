import 'package:flutter/material.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:peace_radio/feature/course/core/theme/app_color.dart';
import 'package:peace_radio/feature/course/features/course/model/course_work.dart';
import 'package:peace_radio/feature/course/utils/helper/download_bottom_sheet.dart';
import 'package:peace_radio/feature/course/utils/helper/helper.dart';

class CourseWorkWidget extends StatefulWidget {
  final List<CourseWorkModel> courseWork;
  final String courseName;
  const CourseWorkWidget({
    super.key,
    required this.courseWork,
    required this.courseName,
  });

  @override
  State<CourseWorkWidget> createState() => _CourseWorkWidgetState();
}

class _CourseWorkWidgetState extends State<CourseWorkWidget> {
  double fontSize = 16;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        // Header
        const Text(
          'Course Work',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            decoration: TextDecoration.underline
          ),
          textAlign: TextAlign.center,
        ),

        const SizedBox(height: 12),

        // Course Details Card
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: AppColors.white,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: AppColors.borderColor, width: 1),
            boxShadow: [
              const BoxShadow(
                color: AppColors.primaryShadow,
                blurRadius: 8,
                offset: Offset(0, 4),
              ),
            ],
          ),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildDetailRow(
                      'കോഴ്സ്',
                      widget.courseName,
                      AppColors.primary,
                    ),
                    const SizedBox(height: 8),
                    _buildDetailRow(
                      'വിഷയം',
                      widget.courseWork.first.title??'',
                      AppColors.secondary,
                    ),
                    const SizedBox(height: 8),
                    _buildDetailRow(
                      'തയ്യാറാക്കിയത്',
                      widget.courseWork.first.preparedBy??'',
                      AppColors.accent,
                    ),
                    const SizedBox(height: 8),
                    _buildDetailRow(
                      'പരിശോധന',
                      widget.courseWork.first.verifiedBy??'',
                      AppColors.secondaryAccent,
                    ),
                  ],
                ),
              ),
              Container(
                margin: const EdgeInsets.only(left: 12),
                decoration: BoxDecoration(
                  color: AppColors.errorToastColor.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: AppColors.errorToastColor.withValues(alpha: 0.3),
                    width: 1,
                  ),
                ),
                child: IconButton(
                  onPressed: () {
                    if (widget.courseWork.first.fileUrl == null ||
                        widget.courseWork.first.fileUrl == false) {
                      Helper.showSheet(
                        message: 'File not Found ! ',
                        failure: true,
                      );
                      return;
                    }
                    showModalBottomSheet(
                      context: context,
                      isScrollControlled: true,
                      backgroundColor: Colors.white,
                      shape: const RoundedRectangleBorder(
                        borderRadius: BorderRadius.vertical(
                          top: Radius.circular(20),
                        ),
                      ),
                      builder: (context) => DownloadBottomSheet(
                        url: widget.courseWork.first.fileUrl ?? '',
                        fileName: "${widget.courseName} course_work.pdf",
                      ),
                    );
                  },
                  icon: const Icon(
                    Icons.picture_as_pdf_outlined,
                    size: 32,
                    color: AppColors.errorToastColor,
                  ),
                  tooltip: 'Download PDF',
                ),
              ),
            ],
          ),
        ),

        const SizedBox(height: 12),

        // Font Size Slider (only if HTML content exists)
        if (widget.courseWork.first.html != null)
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            decoration: BoxDecoration(
              color: AppColors.white,
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: AppColors.borderColor),
            ),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(6),
                  decoration: BoxDecoration(
                    color: AppColors.primary.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: const Text(
                    'A',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                      color: AppColors.primary,
                    ),
                  ),
                ),
                Expanded(
                  child: SliderTheme(
                    data: SliderTheme.of(context).copyWith(
                      activeTrackColor: AppColors.primary,
                      inactiveTrackColor: AppColors.accentGrey,
                      thumbColor: AppColors.secondary,
                      overlayColor: AppColors.primary.withValues(alpha: 0.2),
                      trackHeight: 4,
                    ),
                    child: Slider(
                      min: 14,
                      max: 20,
                      value: fontSize,
                      onChanged: (value) {
                        setState(() => fontSize = value);
                      },
                    ),
                  ),
                ),
                Container(
                  padding: const EdgeInsets.all(6),
                  decoration: BoxDecoration(
                    color: AppColors.primary.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: const Text(
                    'A',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: AppColors.primary,
                    ),
                  ),
                ),
              ],
            ),
          ),

        const SizedBox(height: 12),

        // Content Area
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: AppColors.white,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: AppColors.borderColor),
          ),
          child: widget.courseWork.first.html != null
              ? Html(
            data: widget.courseWork.first.html,
            style: {
              'p': Style(
                fontSize: FontSize(fontSize),
                color: AppColors.primaryTextColor,
                lineHeight: const LineHeight(1.5),
              ),
              'h1': Style(
                color: AppColors.primary,
                fontSize: FontSize(fontSize + 6),
                fontWeight: FontWeight.bold,
              ),
              'h2': Style(
                color: AppColors.secondary,
                fontSize: FontSize(fontSize + 4),
                fontWeight: FontWeight.bold,
              ),
              'h3': Style(
                color: AppColors.accent,
                fontSize: FontSize(fontSize + 2),
                fontWeight: FontWeight.bold,
              ),
            },
          )
              : Container(
            width: double.infinity,
            padding: const EdgeInsets.all(24),
            child: const Column(
              children: [
                Icon(
                  Icons.description_outlined,
                  size: 48,
                  color: AppColors.secondaryGrey,
                ),
                SizedBox(height: 12),
                Text(
                  'No Detail content available for this course',
                  style: TextStyle(
                    fontSize: 16,
                    color: AppColors.secondaryTextColor,
                    fontStyle: FontStyle.italic,
                  ),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
        ),

        const SizedBox(height: 16),
      ],
    );
  }

  Widget _buildDetailRow(String label, String value, Color accentColor) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
          decoration: BoxDecoration(
            color: accentColor.withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(4),
            border: Border.all(
              color: accentColor.withValues(alpha: 0.3),
              width: 1,
            ),
          ),
          child: Text(
            '$label :',
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: accentColor,
            ),
          ),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: Text(
            value,
            style: const TextStyle(
              fontSize: 14,
              color: AppColors.primaryTextColor,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      ],
    );
  }
}