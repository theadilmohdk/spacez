class CourseAnnouncementModel {
  CourseAnnouncementModel({
    required this.coursesMasterId,
    required this.helpContentId,
    required this.title,
    required this.html,
    required this.youtubeLink,
    required this.createdAt,
    required this.fileUrl,
  });

  final int? coursesMasterId;
  final int? helpContentId;
  final String? title;
  final String? html;
  final dynamic youtubeLink;
  final DateTime? createdAt;
  final dynamic fileUrl;

  factory CourseAnnouncementModel.fromJson(Map<String, dynamic> json) {
    return CourseAnnouncementModel(
      coursesMasterId: json["courses_master_id"],
      helpContentId: json["help_content_id"],
      title: json["title"],
      html: json["html"],
      youtubeLink: json["youtube_link"],
      createdAt: DateTime.tryParse(json["created_at"] ?? ""),
      fileUrl: json["file_url"],
    );
  }
}
