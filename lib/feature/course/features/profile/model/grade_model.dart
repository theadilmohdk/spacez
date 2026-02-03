class GradeModel {
  GradeModel({
    required this.id,
    required this.groupType,
    required this.image,
    required this.introVideoLink,
    required this.duration,
    required this.price,
    required this.courseName,
    required this.courseNameEng,
    required this.courseDescription,
    required this.scholar,
    required this.totalModules,
    required this.type,
    required this.createdAt,
    required this.courseEndTime,
    required this.courseTypeName,
    required this.averageRating,
    required this.isEnrolled,
    required this.percentage,
    required this.endDate,
    required this.totalMark,
    required this.startDate,
    required this.reviewMark,
    required this.rawReviewMark,
    required this.rawFinalMark,
    required this.rawClassTestMark,
    required this.rawAssignmentMark,
    required this.method,
    required this.maxReviewMark,
    required this.maxFinalMark,
    required this.maxClassTestMark,
    required this.maxAssignmentMark,
    required this.finalMark,
    required this.completedAt,
    required this.classTestMark,
    required this.assignmentMark,
    required this.grade,
    required this.imageUrl,
    required this.bannerImageUrl,
    required this.logoImageUrl,
  });

  final int? id;
  final dynamic groupType;
  final String? image;
  final String? introVideoLink;
  final String? duration;
  final dynamic price;
  final String? courseName;
  final String? courseNameEng;
  final String? courseDescription;
  final String? scholar;
  final int? totalModules;
  final String? type;
  final DateTime? createdAt;
  final DateTime? courseEndTime;
  final String? courseTypeName;
  final dynamic averageRating;
  final int? isEnrolled;
  final dynamic percentage;
  final dynamic endDate;
  final dynamic totalMark;
  final dynamic startDate;
  final dynamic reviewMark;
  final dynamic rawReviewMark;
  final dynamic rawFinalMark;
  final dynamic rawClassTestMark;
  final dynamic rawAssignmentMark;
  final dynamic method;
  final dynamic maxReviewMark;
  final dynamic maxFinalMark;
  final dynamic maxClassTestMark;
  final dynamic maxAssignmentMark;
  final dynamic finalMark;
  final dynamic completedAt;
  final dynamic classTestMark;
  final dynamic assignmentMark;
  final dynamic grade;
  final String? imageUrl;
  final dynamic bannerImageUrl;
  final String? logoImageUrl;

  factory GradeModel.fromJson(Map<String, dynamic> json){
    return GradeModel(
      id: json["id"],
      groupType: json["group_type"],
      image: json["image"],
      introVideoLink: json["intro_video_link"],
      duration: json["duration"],
      price: json["price"],
      courseName: json["course_name"],
      courseNameEng: json["course_name_eng"],
      courseDescription: json["course_description"],
      scholar: json["scholar"],
      totalModules: json["total_modules"],
      type: json["type"],
      createdAt: DateTime.tryParse(json["created_at"] ?? ""),
      courseEndTime: DateTime.tryParse(json["course_end_time"] ?? ""),
      courseTypeName: json["course_type_name"],
      averageRating: json["average_rating"],
      isEnrolled: json["is_enrolled"],
      percentage: json["percentage"],
      endDate: json["end_date"],
      totalMark: json["total_mark"],
      startDate: json["start_date"],
      reviewMark: json["review_mark"],
      rawReviewMark: json["raw_review_mark"],
      rawFinalMark: json["raw_final_mark"],
      rawClassTestMark: json["raw_class_test_mark"],
      rawAssignmentMark: json["raw_assignment_mark"],
      method: json["method"],
      maxReviewMark: json["max_review_mark"],
      maxFinalMark: json["max_final_mark"],
      maxClassTestMark: json["max_class_test_mark"],
      maxAssignmentMark: json["max_assignment_mark"],
      finalMark: json["final_mark"],
      completedAt: json["completed_at"],
      classTestMark: json["class_test_mark"],
      assignmentMark: json["assignment_mark"],
      grade: json["grade"],
      imageUrl: json["image_url"],
      bannerImageUrl: json["banner_image_url"],
      logoImageUrl: json["logo_image_url"],
    );
  }

}
