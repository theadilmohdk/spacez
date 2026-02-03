class GradeViewModel {
  GradeViewModel({
    required this.id,
    required this.courseMasterId,
    required this.courseCandidateId,
    required this.startDate,
    required this.endDate,
    required this.percentage,
    required this.method,
    required this.type,
    required this.createdAt,
    required this.updatedAt,
    required this.deletedAt,
    required this.classTestMark,
    required this.reviewMark,
    required this.assignmentMark,
    required this.finalMark,
    required this.totalMark,
    required this.completedAt,
    required this.maxClassTestMark,
    required this.maxReviewMark,
    required this.maxAssignmentMark,
    required this.maxFinalMark,
    required this.rawClassTestMark,
    required this.rawReviewMark,
    required this.rawAssignmentMark,
    required this.rawFinalMark,
    required this.metaMediaId,
    required this.metaMediaExpiredAt,
    required this.wtSingleClassTest,
    required this.certificate,
    required this.moduleReports,
    required this.courseMaster,
    required this.grade,
  });

  final int? id;
  final int? courseMasterId;
  final int? courseCandidateId;
  final DateTime? startDate;
  final dynamic endDate;
  final dynamic percentage;
  final String? method;
  final String? type;
  final DateTime? createdAt;
  final DateTime? updatedAt;
  final dynamic deletedAt;
  final dynamic classTestMark;
  final dynamic reviewMark;
  final dynamic assignmentMark;
  final dynamic finalMark;
  final dynamic totalMark;
  final dynamic completedAt;
  final dynamic maxClassTestMark;
  final dynamic maxReviewMark;
  final dynamic maxAssignmentMark;
  final dynamic maxFinalMark;
  final dynamic rawClassTestMark;
  final dynamic rawReviewMark;
  final dynamic rawAssignmentMark;
  final dynamic rawFinalMark;
  final dynamic metaMediaId;
  final dynamic metaMediaExpiredAt;
  final dynamic wtSingleClassTest;
  final String? grade;
  final bool? certificate;
  final List<ModuleReport> moduleReports;
  final CourseMaster? courseMaster;

  factory GradeViewModel.fromJson(Map<String, dynamic> json){
    return GradeViewModel(
      id: json["id"],
      courseMasterId: json["course_master_id"],
      courseCandidateId: json["course_candidate_id"],
      startDate: DateTime.tryParse(json["start_date"] ?? ""),
      endDate: json["end_date"],
      percentage: json["percentage"],
      method: json["method"],
      type: json["type"],
      createdAt: DateTime.tryParse(json["created_at"] ?? ""),
      updatedAt: DateTime.tryParse(json["updated_at"] ?? ""),
      deletedAt: json["deleted_at"],
      classTestMark: json["class_test_mark"],
      reviewMark: json["review_mark"],
      assignmentMark: json["assignment_mark"],
      finalMark: json["final_mark"],
      totalMark: json["total_mark"],
      completedAt: json["completed_at"],
      maxClassTestMark: json["max_class_test_mark"],
      maxReviewMark: json["max_review_mark"],
      maxAssignmentMark: json["max_assignment_mark"],
      maxFinalMark: json["max_final_mark"],
      rawClassTestMark: json["raw_class_test_mark"],
      rawReviewMark: json["raw_review_mark"],
      rawAssignmentMark: json["raw_assignment_mark"],
      rawFinalMark: json["raw_final_mark"],
      metaMediaId: json["meta_media_id"],
      metaMediaExpiredAt: json["meta_media_expired_at"],
      wtSingleClassTest: json["wt_single_class_test"],
      certificate: json["certificate"],
      grade: json['grade'],
      moduleReports: json["module_reports"] == null ? [] : List<ModuleReport>.from(json["module_reports"]!.map((x) => ModuleReport.fromJson(x))),
      courseMaster: json["course_master"] == null ? null : CourseMaster.fromJson(json["course_master"]),
    );
  }

}

class CourseMaster {
  CourseMaster({
    required this.id,
    required this.facultyId,
    required this.type,
    required this.courseName,
    required this.courseNameEng,
    required this.scholar,
    required this.courseDescription,
    required this.totalModules,
    required this.createdAt,
    required this.updatedAt,
    required this.userId,
    required this.deletedAt,
    required this.status,
    required this.featuredType,
    required this.wtClassTest,
    required this.wtReview,
    required this.wtAssignment,
    required this.wtFinal,
    required this.startTime,
    required this.endTime,
    required this.availableDays,
    required this.classTestLastDate,
    required this.publishDate,
    required this.isChecked,
    required this.oldCourseId,
    required this.groupType,
    required this.image,
    required this.introVideoLink,
    required this.duration,
    required this.price,
    required this.bannerImage,
    required this.logoImage,
    required this.code,
    required this.codeDiscount,
    required this.feedbackDate,
    required this.modelExamDate,
    required this.finalExamDate,
    required this.passMark,
    required this.isFeatured,
    required this.imageUrl,
    required this.bannerImageUrl,
    required this.logoImageUrl,
    required this.gradeVideo,
    required this.resultVideo,
  });

  final int? id;
  final int? facultyId;
  final String? type;
  final String? courseName;
  final String? courseNameEng;
  final String? scholar;
  final String? courseDescription;
  final int? totalModules;
  final DateTime? createdAt;
  final DateTime? updatedAt;
  final int? userId;
  final dynamic deletedAt;
  final dynamic status;
  final String? featuredType;
  final dynamic wtClassTest;
  final dynamic wtReview;
  final dynamic wtAssignment;
  final dynamic wtFinal;
  final dynamic startTime;
  final DateTime? endTime;
  final String? availableDays;
  final DateTime? classTestLastDate;
  final DateTime? publishDate;
  final int? isChecked;
  final int? oldCourseId;
  final dynamic groupType;
  final String? image;
  final dynamic introVideoLink;
  final String? duration;
  final dynamic price;
  final dynamic bannerImage;
  final dynamic logoImage;
  final dynamic code;
  final dynamic codeDiscount;
  final dynamic feedbackDate;
  final dynamic modelExamDate;
  final dynamic finalExamDate;
  final dynamic passMark;
  final int? isFeatured;
  final String? imageUrl;
  final dynamic bannerImageUrl;
  final String? logoImageUrl;
  final List<ResultVideo> resultVideo;
  final List<GradeVideo> gradeVideo;

  factory CourseMaster.fromJson(Map<String, dynamic> json){
    return CourseMaster(
      id: json["id"],
      facultyId: json["faculty_id"],
      type: json["type"],
      courseName: json["course_name"],
      courseNameEng: json["course_name_eng"],
      scholar: json["scholar"],
      courseDescription: json["course_description"],
      totalModules: json["total_modules"],
      createdAt: DateTime.tryParse(json["created_at"] ?? ""),
      updatedAt: DateTime.tryParse(json["updated_at"] ?? ""),
      userId: json["user_id"],
      deletedAt: json["deleted_at"],
      status: json["status"],
      featuredType: json["featured_type"],
      wtClassTest: json["wt_class_test"],
      wtReview: json["wt_review"],
      wtAssignment: json["wt_assignment"],
      wtFinal: json["wt_final"],
      startTime: json["start_time"],
      endTime: DateTime.tryParse(json["end_time"] ?? ""),
      availableDays: json["available_days"],
      classTestLastDate: DateTime.tryParse(json["class_test_last_date"] ?? ""),
      publishDate: DateTime.tryParse(json["publish_date"] ?? ""),
      isChecked: json["is_checked"],
      oldCourseId: json["old_course_id"],
      groupType: json["group_type"],
      image: json["image"],
      introVideoLink: json["intro_video_link"],
      duration: json["duration"],
      price: json["price"],
      bannerImage: json["banner_image"],
      logoImage: json["logo_image"],
      code: json["code"],
      codeDiscount: json["code_discount"],
      feedbackDate: json["feedback_date"],
      modelExamDate: json["model_exam_date"],
      finalExamDate: json["final_exam_date"],
      passMark: json["pass_mark"],
      isFeatured: json["is_featured"],
      imageUrl: json["image_url"],
      bannerImageUrl: json["banner_image_url"],
      logoImageUrl: json["logo_image_url"],
      resultVideo: json["result_video"] == null ? [] : List<ResultVideo>.from(json["result_video"]!.map((x) => ResultVideo.fromJson(x))),
      gradeVideo: json["grade_video"] == null ? [] : List<GradeVideo>.from(json["grade_video"]!.map((x) => GradeVideo.fromJson(x))),
    );
  }

}

class ModuleReport {
  ModuleReport({
    required this.id,
    required this.courseModuleId,
    required this.courseCandidateId,
    required this.courseMasterId,
    required this.xMarkValue,
    required this.mark,
    required this.wtMark,
    required this.remark,
    required this.startAt,
    required this.endAt,
    required this.createdAt,
    required this.updatedAt,
    required this.moduleType,
    required this.outOfMark,
  });

  final int? id;
  final int? courseModuleId;
  final int? courseCandidateId;
  final int? courseMasterId;
  final String? xMarkValue;
  final dynamic mark;
  final String? wtMark;
  final String? remark;
  final DateTime? startAt;
  final DateTime? endAt;
  final DateTime? createdAt;
  final DateTime? updatedAt;
  final String? moduleType;
  final dynamic outOfMark;

  factory ModuleReport.fromJson(Map<String, dynamic> json){
    return ModuleReport(
      id: json["id"],
      courseModuleId: json["course_module_id"],
      courseCandidateId: json["course_candidate_id"],
      courseMasterId: json["course_master_id"],
      xMarkValue: json["x_mark_value"],
      mark: json["mark"],
      wtMark: json["wt_mark"],
      remark: json["remark"],
      startAt: DateTime.tryParse(json["start_at"] ?? ""),
      endAt: DateTime.tryParse(json["end_at"] ?? ""),
      createdAt: DateTime.tryParse(json["created_at"] ?? ""),
      updatedAt: DateTime.tryParse(json["updated_at"] ?? ""),
      moduleType: json["module_type"],
      outOfMark: json["out_of_mark"],
    );
  }
}
class GradeVideo {
  final int? coursesMasterId;
  final int? helpContentId;
  final String? title;
  final dynamic youtubeLink;
  final dynamic file;
  final String? type;
  final dynamic fileUrl;
  final dynamic filePath;

  GradeVideo({
    this.coursesMasterId,
    this.helpContentId,
    this.title,
    this.youtubeLink,
    this.file,
    this.type,
    this.fileUrl,
    this.filePath,
  });

  factory GradeVideo.fromJson(Map<String, dynamic> json) =>
      GradeVideo(
        coursesMasterId: json["courses_master_id"],
        helpContentId: json["help_content_id"],
        title: json["title"],
        youtubeLink: json["youtube_link"],
        file: json["file"],
        type: json["type"],
        fileUrl: json["file_url"],
        filePath: json["file_path"],
      );
}

class ResultVideo {
  final int? coursesMasterId;
  final int? helpContentId;
  final String? title;
  final dynamic youtubeLink;
  final String? file;
  final String? type;
  final dynamic fileUrl;
  final dynamic filePath;

  ResultVideo({
    this.coursesMasterId,
    this.helpContentId,
    this.title,
    this.youtubeLink,
    this.file,
    this.type,
    this.fileUrl,
    this.filePath,
  });

  factory ResultVideo.fromJson(Map<String, dynamic> json) =>
      ResultVideo(
        coursesMasterId: json["courses_master_id"],
        helpContentId: json["help_content_id"],
        title: json["title"],
        youtubeLink: json["youtube_link"],
        file: json["file"],
        type: json["type"],
        fileUrl: json["file_url"],
        filePath: json["file_path"],
      );
}