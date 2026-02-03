import 'package:flutter/material.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:get/get.dart';
import 'package:peace_radio/feature/course/core/provider/course_helper.dart';
import 'package:peace_radio/feature/course/core/routes/app_routes.dart';
import 'package:peace_radio/feature/course/core/theme/app_color.dart';
import 'package:peace_radio/feature/course/core/widget/my_button.dart';
import 'package:peace_radio/feature/course/features/course/model/course_work.dart';
import 'package:peace_radio/feature/course/features/course/model/final_exam_result.dart';
import 'package:peace_radio/feature/course/features/course/model/late_exam_request.dart';
import 'package:peace_radio/feature/course/features/course/view/certificate_display_screen.dart';
import 'package:peace_radio/feature/course/features/course/viewmodel/course_provider.dart';
import 'package:peace_radio/feature/course/features/course/widget/course_work_widget.dart';
import 'package:peace_radio/feature/course/features/course/widget/support_course_feedback.dart';
import 'package:peace_radio/feature/course/features/course/widget/support_doubt_submission_widget.dart';
import 'package:peace_radio/feature/course/features/course/widget/support_late_exam_request.dart';
import 'package:peace_radio/feature/course/features/home/viewmodel/home_provider.dart';
import 'package:peace_radio/feature/course/features/profile/repository/course_reset_repository.dart';
import 'package:peace_radio/feature/course/features/profile/view/grade_details_screen.dart';
import 'package:peace_radio/feature/course/utils/constant/app_strings.dart';
import 'package:peace_radio/feature/course/utils/constant/default.dart';
import 'package:peace_radio/feature/course/utils/helper/helper.dart';

class SupportTabView extends StatelessWidget {
  final String courseName;
  final int courseID;
  final bool completed;
  final bool isEnrolled;
  final bool isExclusive;
  final bool isExamCompleted;
  final bool isFeedbackSubmitted;
  final List<CourseWorkModel> courseWork;
  final List<CourseLateExamModel> lateExamRequest;
  final FinalExamResultModel? finalExamResult;


  const SupportTabView({
    super.key,
    required this.courseWork,
    required this.lateExamRequest,
    required this.courseID,
    required this.courseName,
    required this.isEnrolled,
    this.completed =false,
    this.isExclusive =false,
    this.isExamCompleted = false,
    this.finalExamResult,
    required this.isFeedbackSubmitted,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 20.0),
      child: SingleChildScrollView(
        padding: const EdgeInsets.only(bottom: 20.0),
        child: Column(
          spacing: 10,
          children: [
            if(courseWork.isNotEmpty) buildCard(
              context,
              title: 'Course work',
              icon: Icons.workspace_premium_rounded,
              onTap: () {
                if (courseWork.isEmpty) {
                  Helper.showSheet(message: 'No Course Work Found',failure: true);
                } else {
                  Default.defaultBottomSheet(
                    context: context,
                    initial: 0.6,
                    child: CourseWorkWidget(courseWork: courseWork, courseName: courseName),
                  );
                }
              },
            ),
            if(!isExclusive) buildCard(
              context,
              title: 'Late Exam Request',
              icon: Icons.more_time_rounded,
              onTap: () {
                Default.defaultBottomSheet(
                  context: context,
                  child: Column(
                    spacing: 12,
                    children: [
                      const Text(
                        'Late Exam Requests',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      ...List.generate(
                        lateExamRequest.length,
                        (index) => Card(
                          elevation: 1,
                          child: ListTile(
                            leading: Icon(
                              getIcon(lateExamRequest[index].statusText ?? ''),
                              color: getColor(
                                lateExamRequest[index].statusText ?? '',
                              ),
                              size: 35,
                            ),
                            subtitle: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Reason: ${lateExamRequest[index].comments}',
                                ),
                                Text(
                                  'From: ${lateExamRequest[index].startDate} To: ${lateExamRequest[index].endDate}',
                                ),
                                Text(
                                  'Status: ${lateExamRequest[index].statusText}',
                                  style: TextStyle(
                                    color: getColor(
                                      lateExamRequest[index].statusText ?? '',
                                    ),
                                  ),
                                ),
                                if(lateExamRequest[index].statusText=='Reject')Text(
                                  'Reason: ${lateExamRequest[index].replay}',
                                  style: TextStyle(
                                    color: getColor(
                                      lateExamRequest[index].statusText ?? '',
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                      MyButton(
                        onTap: () {
                          Navigator.pop(context);
                          Default.defaultBottomSheet(
                            context: context,
                            child: SupportLateExamRequest(id: '$courseID'),
                            initial: 0.7,
                          );
                        },
                        label: 'Request for Late Exam',
                      ),
                    ],
                  ),
                );
              },
            ),
            buildCard(
              context,
              title: 'Doubt Submission',
              icon: Icons.front_hand_outlined,
              onTap: () {
                Get.to(()=>SupportDoubtSubmissionWidget(
                  courseId: courseID,
                ));
              },
            ),
            buildCard(
              context,
              title: 'Course Feedback',
              isFeedback: true,
              icon: Icons.feedback_outlined,
              onTap: () {
                Get.to((()=>SupportCourseFeedback(title: courseName, courseId: courseID)));
              },
            ),
            buildCard(
              context,
              title: 'Result',
              icon: Icons.military_tech_outlined,
              isActive: finalExamResult != null,
              onTap: () {
                if(finalExamResult == null){
                  // if(!isFeedbackSubmitted){
                  //   Helper.showSheet(message: AppStrings.feedBackWarningMessage,
                  //       icon: Icons.circle_notifications_outlined,color: Colors.orange);
                  // } else 
                  if(completed){
                    Helper.showSheet(message: AppStrings.certificateAvailableFewMinutes,
                        icon: Icons.circle_notifications_outlined,color: Colors.orange);
                  }else{
                    Helper.showSheet(message: AppStrings.resultNotShowWarning,
                        icon: Icons.circle_notifications_outlined,color: Colors.orange);
                  }
                } else{
                  Get.to(() => GradeDetailsScreen(courseId: courseID));
                }
              }
            ),
            buildCard(
              context,
              title: 'Certificate',
              icon: Icons.redeem_outlined,
              isActive:  finalExamResult?.certificate == true,
              onTap: (){
                if(finalExamResult?.certificate != true){
                  // if(!isFeedbackSubmitted){
                  //   Helper.showSheet(message: AppStrings.feedBackWarningMessage,
                  //       icon: Icons.circle_notifications_outlined,color: Colors.orange);
                  // }else 
                  if(completed){
                    Helper.showSheet(message: AppStrings.certificateAvailableFewMinutes,
                        icon: Icons.circle_notifications_outlined,color: Colors.orange);
                  } else{
                    Helper.showSheet(message: AppStrings.resultNotShowWarning,
                        icon: Icons.circle_notifications_outlined,color: Colors.orange);
                  }
                }else{
                  Get.to(() => CertificateDisplayScreen(courseId: courseID));
                }
              },
            ),
            if(isExclusive && !completed) buildCard(
              context,
              title: 'Course Drop',
              icon: Icons.delete_outline,
              onTap: () {
                Default.defaultBottomSheet(
                  initial: 0.6,
                  context: context,
                  child: Padding(
                    padding: const EdgeInsets.all(18.0),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Text(
                          'Course Drop',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 18,
                            color: Color(0XFF23408F),
                          ),
                        ),
                        const SizedBox(height: 10),
                        Consumer(
                          builder: (context, ref, child) {
                            final note = ref.watch(
                              courseHelperProvider(AppStrings.courseDropKey),
                            );
                            return note.when(
                              data: (data) => Html(data: data['html']),
                              error:
                                  (error, stackTrace) =>
                              const Text(AppStrings.courseDropCondition),
                              loading: () => const Text(AppStrings.courseDropCondition),
                            );
                          },
                        ),
                        const SizedBox(height: 20),
                        Row(
                          children: [
                            Expanded(
                              child: MyButton(
                                onTap: (){
                                  Navigator.pop(context);
                                },
                                label: 'Cancel',
                                backgroundColor: Colors.white,
                                foregroundColor: Colors.black,
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Consumer(
                                  builder: (context,ref,child) {
                                    return MyButton(
                                      onTap: ()  {
                                        Navigator.pop(context);
                                        ref.read(courseDropProvider(courseID));
                                        Navigator.pop(context);
                                      },
                                      label: 'Drop',
                                      backgroundColor: Colors.red,
                                    );
                                  }
                              ),
                            ),
                          ],
                        )
                      ],
                    ),
                  ),
                );
              },
            ),
            if(isExclusive && isEnrolled) Consumer(
              builder: (context, ref, child) {
                return buildCard(
                  context,
                  title: 'Reset Course',
                  icon: Icons.cached,
                  onTap: () {
                    Default.defaultBottomSheet(
                      initial: 0.35,
                      context: context,
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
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
                              onPressed: (){
                                Navigator.pop(context);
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
                                    content:  Consumer(
                                      builder: (context, ref, child) {
                                        final note = ref.watch(
                                          courseHelperProvider(AppStrings.courseResetKey),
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
                                            final message = await ref
                                              .read(courseResetRepositoryProvider)
                                              .resetCourse(courseID);
                                          ref.invalidate(homeProvider);
                                          Helper.showSheet(message: message,success: true,showButton: true,onBack: () {
                                            Get.offAllNamed(AppRoutes.dashboard);
                                          },);
                                          } catch (e) {
                                            Helper.showSheet(message: e.toString());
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
                              },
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
                    );
                  },
                );
              },
            ),
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  Card buildCard(
    BuildContext context, {
    required String title,
    required IconData icon,
    bool isActive = true, bool isFeedback =false,
    required VoidCallback? onTap,
  }) {
    return Card(
      elevation: 10,
      color: onTap ==null?Colors.grey.shade50:Colors.white,
      child: ListTile(
        onTap: onTap,
        leading: Icon(icon,color: AppColors.accent,),
        title: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(title),
            if(isFeedback) const SizedBox(width: 5),
            if(isFeedback) const Text('*',style: TextStyle(color: Colors.red),)
          ],
        ),
        trailing:  Icon(isActive ? Icons.arrow_drop_down:Icons.lock),
      ),
    );
  }

  IconData getIcon(String status) {
    switch (status) {
      case 'Pending':
        return Icons.hourglass_empty;
      case 'Approved':
        return Icons.offline_pin_outlined;
      case 'Reject':
        return Icons.close;
      default:
        return Icons.hourglass_empty;
    }
  }

  Color getColor(String status) {
    switch (status) {
      case 'Pending':
        return Colors.orange;
      case 'Approved':
        return Colors.green;
      case 'Reject':
        return Colors.red;
      default:
        return Colors.blue;
    }
  }
}
