class CourseTestimonialModel {
  CourseTestimonialModel({
    required this.coursesMasterId,
    required this.title,
    required this.html,
    required this.file,
    required this.type,
    required this.fileUrl,
    required this.filePath,
  });

  final int? coursesMasterId;
  final String? title;
  final String? html;
  final dynamic file;
  final String? type;
  final String? fileUrl;
  final String? filePath;

  factory CourseTestimonialModel.fromJson(Map<String, dynamic> json){
    return CourseTestimonialModel(
      coursesMasterId: json["courses_master_id"],
      title: json["title"],
      html: json["html"],
      file: json["file"],
      type: json["type"],
      fileUrl: json["file_url"].runtimeType==bool ? null : json["file_url"],
      filePath: json["file_path"].runtimeType==bool? null :json["file_path"],
    );
  }

}
