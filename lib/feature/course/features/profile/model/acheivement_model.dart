class AchievementsModel {
  AchievementsModel({
    required this.certificates,
    required this.awards,
    required this.statistics,
  });

  final List<Certificate> certificates;
  final List<AwardElement> awards;
  final Statistics? statistics;

  factory AchievementsModel.fromJson(Map<String, dynamic> json) {
    return AchievementsModel(
      certificates:
          json["certificates"] == null
              ? []
              : List<Certificate>.from(
                json["certificates"]!.map((x) => Certificate.fromJson(x)),
              ),
      awards:
          json["awards"] == null
              ? []
              : List<AwardElement>.from(
                json["awards"]!.map((x) => AwardElement.fromJson(x)),
              ),
      statistics:
          json["statistics"] == null
              ? null
              : Statistics.fromJson(json["statistics"]),
    );
  }
}

class AwardElement {
  AwardElement({required this.award});

  final AwardAward? award;

  factory AwardElement.fromJson(Map<String, dynamic> json) {
    return AwardElement(
      award: json["award"] == null ? null : AwardAward.fromJson(json["award"]),
    );
  }
}

class AwardAward {
  AwardAward({required this.id, required this.name,required this.desc, required this.logoUrl});

  final int? id;
  final String? name;
  final String? desc;
  final String? logoUrl;

  factory AwardAward.fromJson(Map<String, dynamic> json) {
    return AwardAward(
      id: json["id"],
      name: json["name"],
      desc: json["desc"],
      logoUrl: json["logo_url"],
    );
  }
}

class Certificate {
  Certificate({
    required this.id,
    required this.courseName,
    required this.courseNameEng,
    required this.courseType,
    required this.imageUrl,
  });

  final int? id;
  final String? courseName;
  final String? courseNameEng;
  final CertificateCourseType? courseType;
  final String? imageUrl;

  factory Certificate.fromJson(Map<String, dynamic> json) {
    return Certificate(
      id: json['id'],
      courseName: json["course_name"],
      courseNameEng: json["course_name_eng"],
      courseType:
          json["course_type"] == null
              ? null
              : CertificateCourseType.fromJson(json["course_type"]),
      imageUrl: json["image_url"],
    );
  }
}

class CertificateCourseType {
  CertificateCourseType({required this.certificateLogoUrl});

  final dynamic certificateLogoUrl;

  factory CertificateCourseType.fromJson(Map<String, dynamic> json) {
    return CertificateCourseType(
      certificateLogoUrl: json["certificate_logo_url"],
    );
  }
}

class Statistics {
  Statistics({
    required this.totalClassTest,
    required this.learningMins,
    required this.courseCompleted,
  });

  final dynamic totalClassTest;
  final dynamic learningMins;
  final dynamic courseCompleted;

  factory Statistics.fromJson(Map<String, dynamic> json) {
    return Statistics(
      totalClassTest: json["total_class_test"],
      learningMins: json["learning_mins"],
      courseCompleted: json["course_completed"],
    );
  }
}
