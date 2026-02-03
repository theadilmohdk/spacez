class StudyPlannerModel {
  final int? id;
  final String? time;
  final String? type;
  final int? courseCandidateId;
  final int? courseMasterId;
  final DateTime? createdAt;
  final DateTime? updatedAt;
  final String? days;
  final CourseMaster? courseMaster;

  StudyPlannerModel({
    this.id,
    this.time,
    this.type,
    this.courseCandidateId,
    this.courseMasterId,
    this.createdAt,
    this.updatedAt,
    this.days,
    this.courseMaster,
  });

  factory StudyPlannerModel.fromJson(
    Map<String, dynamic> json,
  ) => StudyPlannerModel(
    id: json["id"],
    time: json["time"],
    type: json["type"],
    courseCandidateId: json["course_candidate_id"],
    courseMasterId: json["course_master_id"],
    createdAt:
        json["created_at"] == null ? null : DateTime.parse(json["created_at"]),
    updatedAt:
        json["updated_at"] == null ? null : DateTime.parse(json["updated_at"]),
    days: json["days"],
    courseMaster:
        json["course_master"] == null
            ? null
            : CourseMaster.fromJson(json["course_master"]),
  );
}

class CourseMaster {
  final int? id;
  final String? courseName;
  final String? courseNameEng;
  final String? scholar;
  final String? courseDescription;
  final int? totalModules;
  final String? imageUrl;
  final dynamic bannerImageUrl;
  final String? logoImageUrl;

  CourseMaster({
    this.id,
    this.courseName,
    this.courseNameEng,
    this.scholar,
    this.courseDescription,
    this.totalModules,
    this.imageUrl,
    this.bannerImageUrl,
    this.logoImageUrl,
  });

  factory CourseMaster.fromJson(Map<String, dynamic> json) => CourseMaster(
    id: json["id"],
    courseName: json["course_name"],
    courseNameEng: json["course_name_eng"],
    scholar: json["scholar"],
    courseDescription: json["course_description"],
    totalModules: json["total_modules"],
    imageUrl: json["image_url"],
    bannerImageUrl: json["banner_image_url"],
    logoImageUrl: json["logo_image_url"],
  );
}
