class CourseSummaryModel {
  CourseSummaryModel({
    required this.coursesMasterId,
    required this.helpContentId,
    required this.title,
    required this.html,
    required this.file,
    required this.type,
    required this.fileUrl,
    required this.filePath,
  });

  final int? coursesMasterId;
  final int? helpContentId;
  final String? title;
  final String? html;
  final dynamic file;
  final String? type;
  final String? fileUrl;
  final String? filePath;

  factory CourseSummaryModel.fromJson(Map<String, dynamic> json) {
    return CourseSummaryModel(
      coursesMasterId: json["courses_master_id"],
      helpContentId: json["help_content_id"],
      title: json["title"],
      html: json["html"],
      file: json["file"],
      type: json["type"],
      fileUrl: json["file_url"].runtimeType==bool ? null : json["file_url"],
      filePath: json["file_path"].runtimeType==bool? null :json["file_path"],
    );
  }
}
