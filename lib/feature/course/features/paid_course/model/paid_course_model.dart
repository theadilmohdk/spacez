class PaidCourseModel {
  final int? id;
  final String? groupType;
  final int? price;
  final String? courseName;
  final String? courseNameEng;
  final String? courseDescription;
  final String? scholar;
  final int? totalModules;
  final String? type;
  final int? isEnrolled;
  final String? courseTypeName;
  final int? averageRating;
  final String? imageUrl;

  PaidCourseModel({
    this.id,
    this.groupType,

    this.price,
    this.courseName,
    this.courseNameEng,
    this.courseDescription,
    this.scholar,
    this.totalModules,
    this.type,

    this.isEnrolled,

    this.courseTypeName,
    this.averageRating,
    this.imageUrl,
  });

  factory PaidCourseModel.fromJson(Map<String, dynamic> json) =>
      PaidCourseModel(
        id: json["id"],
        groupType: json["group_type"],

        price: json["price"],
        courseName: json["course_name"],
        courseNameEng: json["course_name_eng"],
        courseDescription: json["course_description"],
        scholar: json["scholar"],
        totalModules: json["total_modules"],
        type: json["type"],

        isEnrolled: json["is_enrolled"],
        courseTypeName: json["course_type_name"],
        averageRating: json["average_rating"],
        imageUrl: json["image_url"],
      );
}
