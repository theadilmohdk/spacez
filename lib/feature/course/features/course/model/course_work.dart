class CourseWorkModel {
  CourseWorkModel({
    required this.coursesMasterId,
    required this.helpContentId,
    required this.title,
    required this.html,
    required this.file,
    required this.preparedBy,
    required this.verifiedBy,
    required this.fileUrl,
    required this.filePath,
  });

  final int? coursesMasterId;
  final int? helpContentId;
  final String? title;
  final String? html;
  final String? file;
  final String? preparedBy;
  final String? verifiedBy;
  final String? fileUrl;
  final String? filePath;

  factory CourseWorkModel.fromJson(Map<String, dynamic> json){
    return CourseWorkModel(
      coursesMasterId: json["courses_master_id"],
      helpContentId: json["help_content_id"],
      title: json["title"],
      html: json["html"],
      file: json["file"],
      preparedBy: json["prepared_by"],
      verifiedBy: json["verified_by"],
      fileUrl: json["file_url"].runtimeType==bool ? null : json["file_url"],
      filePath: json["file_path"].runtimeType==bool? null :json["file_path"],
    );
  }

}
