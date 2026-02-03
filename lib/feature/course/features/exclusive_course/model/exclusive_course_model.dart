class ExclusiveCourseModel {
  final int? id;
  final dynamic groupType;
  final String? image;
  final String? introVideoLink;
  final String? duration;
  final int? price;
  final String? courseName;
  final String? courseNameEng;
  final String? courseDescription;
  final String? scholar;
  final int? totalModules;
  final String? type;
  final DateTime? createdAt;
  final DateTime? courseEndTime;
  final int? isEnrolled;
  final int? percentage;
  final dynamic endDate;
  final String? courseTypeName;
  final double? averageRating;
  final String? imageUrl;
  final dynamic bannerImageUrl;
  final String? logoImageUrl;
  final int? isChecked;

  ExclusiveCourseModel({
    this.id,
    this.groupType,
    this.image,
    this.introVideoLink,
    this.duration,
    this.price,
    this.courseName,
    this.courseNameEng,
    this.courseDescription,
    this.scholar,
    this.totalModules,
    this.type,
    this.createdAt,
    this.courseEndTime,
    this.isEnrolled,
    this.percentage,
    this.endDate,
    this.courseTypeName,
    this.averageRating,
    this.imageUrl,
    this.bannerImageUrl,
    this.logoImageUrl,
    this.isChecked,
  });

  factory ExclusiveCourseModel.fromJson(Map<String, dynamic> json) =>
      ExclusiveCourseModel(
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
        createdAt:
            json["created_at"] == null
                ? null
                : DateTime.parse(json["created_at"]),
        courseEndTime:
            json["course_end_time"] == null
                ? null
                : DateTime.parse(json["course_end_time"]),
        isEnrolled: json["is_enrolled"],
        percentage: json["percentage"],
        endDate: json["end_date"],
        courseTypeName: json["course_type_name"],
        averageRating: json["average_rating"]?.toDouble(),
        imageUrl: json["image_url"],
        bannerImageUrl: json["banner_image_url"],
        logoImageUrl: json["logo_image_url"],
        isChecked: json["is_checked"],
      );
}
