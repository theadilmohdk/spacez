class CourseCourseCalenderModel {
  CourseCourseCalenderModel({
    required this.helpContentId,
    required this.coursesMasterId,
    required this.title,
    required this.html,
    required this.file,
    required this.fileUrl,
    required this.filePath,
  });

  final int? helpContentId;
  final int? coursesMasterId;
  final String? title;
  final String? html;
  final String? file;
  final String? fileUrl;
  final String? filePath;

  factory CourseCourseCalenderModel.fromJson(Map<String, dynamic> json){
    return CourseCourseCalenderModel(
      helpContentId: json["help_content_id"],
      coursesMasterId: json["courses_master_id"],
      title: json["title"],
      html: json["html"],
      file: json["file"],
      fileUrl: json["file_url"].runtimeType==bool ? null : json["file_url"],
      filePath: json["file_path"].runtimeType==bool? null :json["file_path"],
    );
  }

}
