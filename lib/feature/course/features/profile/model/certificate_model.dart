class CertificateModel {
  CertificateModel({
    required this.enrollmentId,
    required this.studentName,
    required this.sex,
    required this.rollNumber,
    required this.id,
    required this.courseName,
    required this.courseNameEng,
    required this.courseDescription,
    required this.scholar,
    // required this.courseType,
    required this.courseCompletedAt,
    required this.certificateType,
    required this.classTestMark,
    required this.reviewMark,
    required this.assignmentMark,
    required this.finalMark,
    required this.totalMark,
    required this.maxClassTestMark,
    required this.maxReviewMark,
    required this.maxAssignmentMark,
    required this.maxFinalMark,
    required this.rawClassTestMark,
    required this.rawReviewMark,
    required this.rawAssignmentMark,
    required this.rawFinalMark,
    required this.certificateNo,
    required this.templateUrl,
  });

  final int? enrollmentId;
  final String? studentName;
  final String? sex;
  final int? rollNumber;
  final int? id;
  final String? courseName;
  final String? courseNameEng;
  final String? courseDescription;
  final String? scholar;
  // final String? courseType;
  final DateTime? courseCompletedAt;
  final String? certificateType;
  final dynamic classTestMark;
  final dynamic reviewMark;
  final dynamic assignmentMark;
  final dynamic finalMark;
  final dynamic totalMark;
  final dynamic maxClassTestMark;
  final dynamic maxReviewMark;
  final dynamic maxAssignmentMark;
  final dynamic maxFinalMark;
  final dynamic rawClassTestMark;
  final dynamic rawReviewMark;
  final dynamic rawAssignmentMark;
  final dynamic rawFinalMark;
  final String? certificateNo;
  final String? templateUrl;

  factory CertificateModel.fromJson(Map<String, dynamic> json){
    return CertificateModel(
      enrollmentId: json["enrollment_id"],
      studentName: json["student_name"],
      sex: json["sex"],
      rollNumber: json["roll_number"],
      id: json["id"],
      courseName: json["course_name"],
      courseNameEng: json["course_name_eng"],
      courseDescription: json["course_description"],
      scholar: json["scholar"],
      // courseType: json["course_type"],
      courseCompletedAt: DateTime.tryParse(json["course_completed_at"] ?? ""),
      certificateType: json["certificate_type"],
      classTestMark: json["class_test_mark"],
      reviewMark: json["review_mark"],
      assignmentMark: json["assignment_mark"],
      finalMark: json["final_mark"],
      totalMark: json["total_mark"],
      maxClassTestMark: json["max_class_test_mark"],
      maxReviewMark: json["max_review_mark"],
      maxAssignmentMark: json["max_assignment_mark"],
      maxFinalMark: json["max_final_mark"],
      rawClassTestMark: json["raw_class_test_mark"],
      rawReviewMark: json["raw_review_mark"],
      rawAssignmentMark: json["raw_assignment_mark"],
      rawFinalMark: json["raw_final_mark"],
      certificateNo: json["certificate_no"],
      templateUrl: json["template_url"],
    );
  }

}
