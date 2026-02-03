class MyActiveCourseListModel {
  MyActiveCourseListModel({
    required this.id,
    required this.courseName,
    required this.courseNameEng,
    required this.imageUrl,
    required this.bannerImageUrl,
    required this.logoImageUrl,
  });

  final int? id;
  final String? courseName;
  final String? courseNameEng;
  final String? imageUrl;
  final dynamic bannerImageUrl;
  final String? logoImageUrl;

  factory MyActiveCourseListModel.fromJson(Map<String, dynamic> json) {
    return MyActiveCourseListModel(
      id: json["id"],
      courseName: json["course_name"],
      courseNameEng: json["course_name_eng"],
      imageUrl: json["image_url"],
      bannerImageUrl: json["banner_image_url"],
      logoImageUrl: json["logo_image_url"],
    );
  }
}
