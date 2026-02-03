class SearchModel {
  SearchModel({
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
    required this.isEnrolled,
    required this.percentage,
    required this.endDate,
    required this.courseTypeName,
    required this.averageRating,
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
  final String? isEnrolled;
  final dynamic percentage;
  final dynamic endDate;
  final String? courseTypeName;
  final dynamic averageRating;
  final String? imageUrl;
  final dynamic bannerImageUrl;
  final String? logoImageUrl;

  factory SearchModel.fromJson(Map<String, dynamic> json){
    return SearchModel(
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
      isEnrolled: json["is_enrolled"],
      percentage: json["percentage"],
      endDate: json["end_date"],
      courseTypeName: json["course_type_name"],
      averageRating: json["average_rating"],
      imageUrl: json["image_url"],
      bannerImageUrl: json["banner_image_url"],
      logoImageUrl: json["logo_image_url"],
    );
  }

}
