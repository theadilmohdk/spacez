import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:peace_radio/feature/course/core/service/file_picker_service.dart';
import 'package:peace_radio/feature/course/core/theme/app_color.dart';
import 'package:peace_radio/feature/course/features/course/model/assignment.dart';
import 'package:peace_radio/feature/course/features/course/viewmodel/assignment_provider.dart';
import 'package:peace_radio/feature/course/features/course/viewmodel/course_provider.dart';
import 'package:peace_radio/feature/course/utils/helper/date_formater.dart';
import 'package:peace_radio/feature/course/utils/helper/helper.dart';

class AssignmentScreen extends StatefulWidget {
  final List<CourseAssignmentModel> assignments;
  final List<CourseAssignmentSubmittedModel> submittedAssignments;
  final int courseId;

  const AssignmentScreen({
    super.key,
    required this.assignments,
    required this.courseId,
    required this.submittedAssignments,
  });

  @override
  State<AssignmentScreen> createState() => _AssignmentScreenState();
}

class _AssignmentScreenState extends State<AssignmentScreen>
    with TickerProviderStateMixin {
  // Changed to Map to store files for each assignment separately
  Map<int, List<File>> assignmentFiles = {};

  // Track upload progress for each assignment
  Map<int, double> uploadProgress = {};

  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );
    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeInOut),
    );
    _animationController.forward();

    // Initialize file maps for each assignment
    for (var assignment in widget.assignments) {
      assignmentFiles[assignment.helpContentId ?? 0] = [];
      uploadProgress[assignment.helpContentId ?? 0] =
          -1.0; // -1 means not uploading
    }
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade50,
      appBar: AppBar(
        title: const Text('Course Assignments'),
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
        centerTitle: true,
        elevation: 0,
        actions: [
          Container(
            margin: const EdgeInsets.only(right: 16),
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: Colors.white24,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              '${widget.assignments.length} Tasks',
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w600,
                fontSize: 14,
              ),
            ),
          ),
        ],
      ),
      body: SafeArea(
        child: Column(
          children: [
            // Enhanced Header section
            Container(
              width: double.maxFinite,
              padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
              decoration: BoxDecoration(
                borderRadius: const BorderRadius.vertical(
                  bottom: Radius.circular(25),
                ),
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    AppColors.primary,
                    AppColors.primary.withValues(alpha: 0.8),
                  ],
                ),
                boxShadow: [
                  BoxShadow(
                    color: AppColors.primary.withValues(alpha: 0.3),
                    blurRadius: 15,
                    offset: const Offset(0, 5),
                  ),
                ],
              ),
              child: const Text(
                'Complete your assignments\nand track your progress',
                style: TextStyle(color: Colors.white70, fontSize: 14),
                textAlign: TextAlign.center,
              ),
            ),

            // Enhanced Assignment List
            Expanded(
              child: FadeTransition(
                opacity: _fadeAnimation,
                child: ListView.separated(
                  padding: const EdgeInsets.all(12),
                  separatorBuilder:
                      (context, index) => const SizedBox(height: 16),
                  itemCount: widget.assignments.length,
                  itemBuilder: (context, index) {
                    final assignment = widget.assignments[index];
                    final currentAssignment = getCurrentAssignment(
                      assignment.helpContentId ?? 0,
                    );

                    return AnimatedContainer(
                      duration: Duration(milliseconds: 300 + (index * 100)),
                      curve: Curves.easeOutBack,
                      child: Container(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                            colors: [Colors.white, Colors.grey.shade50],
                          ),
                          borderRadius: BorderRadius.circular(20),
                          boxShadow: [
                            const BoxShadow(
                              color: Colors.black12,
                              blurRadius: 15,
                              offset: Offset(0, 5),
                            ),
                          ],
                        ),
                        child: Theme(
                          data: Theme.of(
                            context,
                          ).copyWith(dividerColor: Colors.transparent),
                          child: ExpansionTile(
                            tilePadding: const EdgeInsets.symmetric(
                              horizontal: 20,
                              vertical: 10,
                            ),
                            childrenPadding: const EdgeInsets.fromLTRB(
                              12,
                              0,
                              12,
                              12,
                            ),
                            leading: Container(
                              width: 45,
                              height: 45,
                              decoration: BoxDecoration(
                                gradient: LinearGradient(
                                  colors: [
                                    AppColors.primary,
                                    AppColors.primary.withValues(alpha: 0.7),
                                  ],
                                ),
                                borderRadius: BorderRadius.circular(15),
                                boxShadow: [
                                  BoxShadow(
                                    color: AppColors.primary.withValues(
                                      alpha: 0.3,
                                    ),
                                    blurRadius: 8,
                                    offset: const Offset(0, 3),
                                  ),
                                ],
                              ),
                              child: Center(
                                child: Text(
                                  '${index + 1}',
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 18,
                                  ),
                                ),
                              ),
                            ),
                            title: Text(
                              assignment.title ?? 'No Title',
                              style: const TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w700,
                                color: Color(0xFF2D3748),
                              ),
                            ),
                            subtitle: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const SizedBox(height: 8),
                                Row(
                                  children: [
                                    _buildStatusChip(
                                      currentAssignment,
                                      assignment,
                                    ),
                                    const Spacer(),
                                    if (assignment.expiryDate != null)
                                      Container(
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: 8,
                                          vertical: 4,
                                        ),
                                        decoration: BoxDecoration(
                                          color: Colors.orange.shade100,
                                          borderRadius: BorderRadius.circular(
                                            12,
                                          ),
                                          border: Border.all(
                                            color: Colors.orange.shade300,
                                            width: 1,
                                          ),
                                        ),
                                        child: Row(
                                          mainAxisSize: MainAxisSize.min,
                                          children: [
                                            Icon(
                                              Icons.access_time,
                                              size: 14,
                                              color: Colors.orange.shade700,
                                            ),
                                            const SizedBox(width: 4),
                                            Text(
                                              defaultDateFormat(
                                                assignment.expiryDate,
                                              ),
                                              style: TextStyle(
                                                color: Colors.orange.shade700,
                                                fontSize: 12,
                                                fontWeight: FontWeight.w600,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                  ],
                                ),
                              ],
                            ),
                            children: [
                              _buildAssignmentContent(
                                assignment,
                                currentAssignment,
                                index,
                              ),
                            ],
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatusChip(
    CourseAssignmentSubmittedModel? currentAssignment,
    CourseAssignmentModel assignment,
  ) {
    String text;
    Color backgroundColor;
    Color textColor = Colors.white;
    IconData icon;

    if (currentAssignment != null) {
      if (assignment.submissionStatus == 'Submitted ') {
        text = assignment.submissionStatus ?? 'Submitted';
        backgroundColor = Colors.green.shade500;
        icon = Icons.cloud_done_outlined;
      } else if (assignment.submissionStatus == 'Open') {
        text = assignment.submissionStatus ?? 'Open';
        backgroundColor = Colors.grey.shade500;
        icon = Icons.pending;
      } else if (assignment.submissionStatus == 'Evaluated') {
        text = "${currentAssignment.mark}/10";
        backgroundColor = Colors.green.shade500;
        icon = Icons.grade;
      } else if ((assignment.submissionStatus ?? '').contains('Revision')) {
        text = assignment.submissionStatus ?? 'Revision needed';
        backgroundColor = Colors.orange.shade500;
        icon = Icons.rate_review_outlined;
      } else if ((assignment.submissionStatus ?? '').contains('Rejected')) {
        text = assignment.submissionStatus ?? 'Rejected';
        backgroundColor = Colors.red.shade500;
        icon = Icons.cancel_presentation;
      } else if ((assignment.submissionStatus ?? '').contains('Late')) {
        text = assignment.submissionStatus ?? 'Late';
        backgroundColor = Colors.amber.shade500;
        icon = Icons.assignment_late_outlined;
      } else {
        text = assignment.submissionStatus ?? 'Submitted';
        backgroundColor = Colors.green.shade500;
        icon = Icons.cloud_done_outlined;
      }
    } else {
      text = assignment.submissionStatus ?? 'Open';
      backgroundColor = Colors.grey.shade500;
      icon = Icons.pending;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: backgroundColor.withValues(alpha: 0.3),
            blurRadius: 6,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 16, color: textColor),
          const SizedBox(width: 6),
          Text(
            text,
            style: TextStyle(
              color: textColor,
              fontWeight: FontWeight.w600,
              fontSize: 13,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAssignmentContent(
    CourseAssignmentModel assignment,
    CourseAssignmentSubmittedModel? currentAssignment,
    int index,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Assignment Description
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: Colors.grey.shade200),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Row(
                children: [
                  Icon(Icons.description, color: AppColors.primary, size: 20),
                  SizedBox(width: 8),
                  Text(
                    'Assignment Description',
                    style: TextStyle(
                      fontWeight: FontWeight.w600,
                      fontSize: 16,
                      color: Color(0xFF2D3748),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Html(data: assignment.html),
            ],
          ),
        ),

        const SizedBox(height: 10),

        // Assignment File
        if (assignment.fileUrl != null && assignment.fileUrl != false)
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.grey.shade200),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Row(
                  children: [
                    Icon(Icons.attachment, color: AppColors.primary, size: 20),
                    SizedBox(width: 8),
                    Text(
                      'Reference Material',
                      style: TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize: 16,
                        color: Color(0xFF2D3748),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: Image.network(
                    assignment.fileUrl ?? '',
                    width: double.infinity,
                    fit: BoxFit.cover,
                  ),
                ),
              ],
            ),
          ),

        const SizedBox(height: 10),

        // Comments Section
        if (currentAssignment != null && currentAssignment.comments != null)
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.red.shade50,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.red.shade200),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(Icons.comment, color: Colors.red.shade600, size: 20),
                    const SizedBox(width: 8),
                    Text(
                      'Instructor Comments',
                      style: TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize: 16,
                        color: Colors.red.shade700,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Text(
                  currentAssignment.comments ?? '',
                  style: TextStyle(color: Colors.red.shade700, fontSize: 14),
                ),
              ],
            ),
          ),

        const SizedBox(height: 10),

        // File Submission Section - Pass assignment ID
        _buildFileSubmissionSection(assignment, currentAssignment),
      ],
    );
  }

  Widget _buildFileSubmissionSection(
    CourseAssignmentModel assignment,
    CourseAssignmentSubmittedModel? currentAssignment,
  ) {
    final assignmentId = assignment.helpContentId ?? 0;
    final pickedImages = assignmentFiles[assignmentId] ?? [];
    final progress = uploadProgress[assignmentId] ?? -1.0;
    final isUploading = progress >= 0 && progress < 1;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            AppColors.primary.withValues(alpha: 0.05),
            AppColors.primary.withValues(alpha: 0.1),
          ],
        ),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.primary.withValues(alpha: 0.2)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            children: [
              Icon(Icons.cloud_upload, color: AppColors.primary, size: 24),
              SizedBox(width: 12),
              Expanded(
                child: Text(
                  'Assignment Submission',
                  style: TextStyle(
                    fontWeight: FontWeight.w700,
                    fontSize: 18,
                    color: Color(0xFF2D3748),
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 10),

          // Picked Images Display
          if (pickedImages.isNotEmpty) ...[
            const Text(
              'Selected Files:',
              style: TextStyle(
                fontWeight: FontWeight.w600,
                fontSize: 16,
                color: Color(0xFF2D3748),
              ),
            ),
            const SizedBox(height: 12),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: List.generate(pickedImages.length, (index) {
                  return _buildPickedFileCard(index, assignmentId);
                }),
              ),
            ),
            const SizedBox(height: 20),
          ],

          // Submitted Files Display
          if (currentAssignment != null &&
              currentAssignment.fileUrls.isNotEmpty) ...[
            const Text(
              'Submitted Files:',
              style: TextStyle(
                fontWeight: FontWeight.w600,
                fontSize: 16,
                color: Color(0xFF2D3748),
              ),
            ),
            const SizedBox(height: 12),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: List.generate(currentAssignment.fileUrls.length, (
                  index,
                ) {
                  final url = currentAssignment.fileUrls[index];
                  return _buildSubmittedFileCard(
                    file: url,
                    id: currentAssignment.id ?? 0,
                    index: index,
                    status: currentAssignment.status ?? 0,
                  );
                }),
              ),
            ),
            const SizedBox(height: 20),
          ],

          // Action Buttons
          if (currentAssignment == null || (currentAssignment.status == 0 && assignment.submissionStatus != 'Revision')) ...[
            // File Picker Button
            if (pickedImages.isEmpty)
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed:
                      isUploading
                          ? null
                          : () async {
                            final files = await FilePickerService.pickFiles();
                            if (files.isNotEmpty) {
                              setState(() {
                                assignmentFiles[assignmentId] = [
                                  ...pickedImages,
                                  ...files,
                                ];
                              });
                            }
                          },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                    foregroundColor: AppColors.primary,
                    side: const BorderSide(color: AppColors.primary, width: 2),
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    elevation: 2,
                  ),
                  icon: const Icon(Icons.attach_file, size: 20),
                  label: const Text(
                    'Select Files to Upload',
                    style: TextStyle(fontWeight: FontWeight.w600, fontSize: 16),
                  ),
                ),
              ),

            // Add More Files Button (when files are already selected)
            if (pickedImages.isNotEmpty)
              Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: SizedBox(
                  width: double.infinity,
                  child: OutlinedButton.icon(
                    onPressed:
                        isUploading
                            ? null
                            : () async {
                              final files = await FilePickerService.pickFiles();
                              if (files.isNotEmpty) {
                                setState(() {
                                  assignmentFiles[assignmentId] = [
                                    ...pickedImages,
                                    ...files,
                                  ];
                                });
                              }
                            },
                    style: OutlinedButton.styleFrom(
                      foregroundColor: AppColors.primary,
                      side: const BorderSide(
                        color: AppColors.primary,
                        width: 2,
                      ),
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    icon: const Icon(Icons.add, size: 20),
                    label: const Text(
                      'Add More Files',
                      style: TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize: 16,
                      ),
                    ),
                  ),
                ),
              ),

            // Upload Button
            if (pickedImages.isNotEmpty)
              SizedBox(
                width: double.infinity,
                child: Consumer(
                  builder: (context, ref, child) {
                    return ElevatedButton.icon(
                      onPressed:
                          isUploading
                              ? null
                              : () async {
                                // Set uploading state
                                setState(() {
                                  uploadProgress[assignmentId] = 0.0;
                                });

                                try {
                                  await ref
                                      .read(assignmentProvider.notifier)
                                      .uploadAssignment(
                                        helperId: assignmentId,
                                        courseId: widget.courseId,
                                        files: pickedImages,
                                      );

                                  // Clear files after successful upload
                                  setState(() {
                                    assignmentFiles[assignmentId] = [];
                                    uploadProgress[assignmentId] = -1.0;
                                  });

                                  // Refresh the course data
                                  ref.invalidate(courseProvider);
                                  Navigator.pop(context);
                                  Helper.showSheet(message: 'Assignment Submitted', success: true);
                                } catch (e) {
                                  Helper.showSheet(message: e.toString(), failure: true);
                                  setState(() {
                                    uploadProgress[assignmentId] = -1.0;
                                  });
                                }
                              },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primary,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        elevation: 3,
                      ),
                      icon:
                          isUploading
                              ? SizedBox(
                                width: 20,
                                height: 20,
                                child: CircularProgressIndicator(
                                  color: Colors.white,
                                  strokeWidth: 2,
                                  value: progress > 0 ? progress : null,
                                ),
                              )
                              : const Icon(Icons.upload, size: 20),
                      label: Text(
                        isUploading
                            ? 'Uploading...'
                            : 'Submit Assignment (${pickedImages.length} files)',
                        style: const TextStyle(
                          fontWeight: FontWeight.w600,
                          fontSize: 16,
                        ),
                      ),
                    );
                  },
                ),
              ),
          ] else ...[
            // Completed Assignment Message
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.green.shade50,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.green.shade200),
              ),
              child: Row(
                children: [
                  Icon(
                    Icons.check_circle,
                    color: Colors.green.shade600,
                    size: 24,
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      'Assignment completed and evaluated',
                      style: TextStyle(
                        color: Colors.green.shade700,
                        fontWeight: FontWeight.w600,
                        fontSize: 16,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildPickedFileCard(int index, int assignmentId) {
    final pickedImages = assignmentFiles[assignmentId] ?? [];
    final file = pickedImages[index];
    final isPdf = file.path.toLowerCase().endsWith('.pdf');

    return Container(
      width: 80,
      height: 80,
      margin: const EdgeInsets.only(right: 10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade300),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Stack(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: SizedBox(
              width: 80,
              height: 80,
              child:
                  isPdf
                      ? Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.picture_as_pdf,
                            size: 48,
                            color: Colors.red.shade400,
                          ),
                          const SizedBox(height: 8),
                          const Text(
                            'PDF',
                            style: TextStyle(
                              fontWeight: FontWeight.w600,
                              fontSize: 12,
                            ),
                          ),
                        ],
                      )
                      : Image.file(file, fit: BoxFit.cover),
            ),
          ),
          Positioned(
            top: 4,
            right: 4,
            child: Container(
              decoration: BoxDecoration(
                color: Colors.red.shade500,
                borderRadius: BorderRadius.circular(15),
              ),
              child: InkWell(
                onTap: () {
                  setState(() {
                    final currentFiles = assignmentFiles[assignmentId] ?? [];
                    currentFiles.removeAt(index);
                    assignmentFiles[assignmentId] = currentFiles;
                  });
                },
                borderRadius: BorderRadius.circular(15),
                child: const Padding(
                  padding: EdgeInsets.all(4),
                  child: Icon(Icons.close, color: Colors.white, size: 16),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSubmittedFileCard({
    required String file,
    required int id,
    required int index,
    required int status,
  }) {
    final isPdf = file.toLowerCase().endsWith('.pdf');

    return Container(
      width: 80,
      height: 80,
      margin: const EdgeInsets.only(right: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade300),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Stack(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: SizedBox(
              width: 80,
              height: 80,
              child:
                  isPdf
                      ? Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.picture_as_pdf,
                            size: 48,
                            color: Colors.red.shade400,
                          ),
                          const SizedBox(height: 8),
                          const Text(
                            'PDF',
                            style: TextStyle(
                              fontWeight: FontWeight.w600,
                              fontSize: 12,
                            ),
                          ),
                        ],
                      )
                      : Image.network(
                        file,
                        fit: BoxFit.cover,
                        loadingBuilder: (context, child, loadingProgress) {
                          if (loadingProgress == null) return child;
                          return Center(
                            child: CircularProgressIndicator(
                              value:
                                  loadingProgress.expectedTotalBytes != null
                                      ? loadingProgress.cumulativeBytesLoaded /
                                          loadingProgress.expectedTotalBytes!
                                      : null,
                            ),
                          );
                        },
                      ),
            ),
          ),
          if (status == 0)
            Positioned(
              top: 4,
              right: 4,
              child: Consumer(
                builder: (context, ref, child) {
                  return Container(
                    decoration: BoxDecoration(
                      color: Colors.red.shade500,
                      borderRadius: BorderRadius.circular(15),
                    ),
                    child: InkWell(
                      onTap: () {
                        showDialog(
                          context: context,
                          builder: (context) {
                            return AlertDialog(
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(16),
                              ),
                              title: const Text('Delete File'),
                              content: const Text(
                                'Are you sure you want to delete this uploaded file?',
                              ),
                              actions: [
                                TextButton(
                                  onPressed: () => Navigator.pop(context),
                                  child: const Text('Cancel'),
                                ),
                                ElevatedButton(
                                  onPressed: () async {
                                    Navigator.pop(context);
                                    try {
                                      final status = await ref
                                        .read(assignmentProvider.notifier)
                                        .deleteAssignment(id, index, file);
                                      ref.invalidate(courseProvider);
                                      if(status){
                                        Helper.showSheet(
                                        message:'File deleted successfully! reflect in few minutes',
                                        success: true
                                      );
                                      }
                                    } catch (e) {
                                      Helper.showSheet(message: e.toString(), failure: true);
                                    }
                                    
                                  },
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: Colors.red,
                                    foregroundColor: Colors.white,
                                  ),
                                  child: const Text('Delete'),
                                ),
                              ],
                            );
                          },
                        );
                      },
                      borderRadius: BorderRadius.circular(15),
                      child: const Padding(
                        padding: EdgeInsets.all(4),
                        child: Icon(
                          Icons.delete,
                          color: Colors.white,
                          size: 16,
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
        ],
      ),
    );
  }

  CourseAssignmentSubmittedModel? getCurrentAssignment(int assignmentId) {
    final list =
        widget.submittedAssignments
            .where((element) => element.assignmentId == assignmentId)
            .toList();
    if (list.isNotEmpty) {
      return list.first;
    } else {
      return null;
    }
  }

  Color getStatusColor(int status, String message) {
    if (message == 'Evaluated' || message == 'Submitted') {
      return Colors.green.shade500;
    } else if (status == 0) {
      return Colors.grey.shade600;
    } else {
      return Colors.green.shade500;
    }
  }
}
