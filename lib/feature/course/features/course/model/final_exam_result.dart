class FinalExamResultModel {
  FinalExamResultModel({
    required this.courseMasterId,
    required this.courseCandidateId,
    required this.classTestMark,
    required this.reviewMark,
    required this.assignmentMark,
    required this.finalMark,
    required this.totalMark,
    required this.type,
    required this.maxClassTestMark,
    required this.maxReviewMark,
    required this.maxAssignmentMark,
    required this.maxFinalMark,
    required this.rawClassTestMark,
    required this.rawReviewMark,
    required this.rawAssignmentMark,
    required this.courseEntrollmentId,
    required this.rawFinalMark,
    required this.certificate,
  });

  final int? courseMasterId;
  final int? courseCandidateId;
  final dynamic classTestMark;
  final dynamic reviewMark;
  final dynamic assignmentMark;
  final dynamic finalMark;
  final dynamic totalMark;
  final String? type;
  final dynamic maxClassTestMark;
  final dynamic maxReviewMark;
  final dynamic maxAssignmentMark;
  final dynamic maxFinalMark;
  final dynamic rawClassTestMark;
  final dynamic rawReviewMark;
  final dynamic rawAssignmentMark;
  final dynamic courseEntrollmentId;
  final dynamic rawFinalMark;
  final bool? certificate;

  factory FinalExamResultModel.fromJson(Map<String, dynamic> json){
    return FinalExamResultModel(
      courseMasterId: json["course_master_id"],
      courseCandidateId: json["course_candidate_id"],
      classTestMark: json["class_test_mark"],
      reviewMark: json["review_mark"],
      assignmentMark: json["assignment_mark"],
      finalMark: json["final_mark"],
      totalMark: json["total_mark"],
      type: json["type"],
      maxClassTestMark: json["max_class_test_mark"],
      maxReviewMark: json["max_review_mark"],
      maxAssignmentMark: json["max_assignment_mark"],
      maxFinalMark: json["max_final_mark"],
      rawClassTestMark: json["raw_class_test_mark"],
      rawReviewMark: json["raw_review_mark"],
      rawAssignmentMark: json["raw_assignment_mark"],
      courseEntrollmentId: json["course_entrollment_id"],
      rawFinalMark: json["raw_final_mark"],
      certificate: json["certificate"],
    );
  }

}
