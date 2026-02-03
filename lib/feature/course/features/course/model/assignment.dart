class CourseAssignmentModel {
  CourseAssignmentModel({
    required this.helpContentId,
    required this.title,
    required this.html,
    required this.fileUrl,
    required this.expiryDate,
    required this.submissionStatus,
  });

  final int? helpContentId;
  final String? title;
  final String? html;
  final String? submissionStatus;
  final dynamic fileUrl;
  final DateTime? expiryDate;

  factory CourseAssignmentModel.fromJson(Map<String, dynamic> json){
    return CourseAssignmentModel(
      helpContentId: json["help_content_id"],
      title: json["title"],
      html: json["html"],
      fileUrl: json["file_url"],
      submissionStatus: json['submission_status'],
      expiryDate: json['expiry_date'] == null ? null : DateTime.parse(json["expiry_date"])
    );
  }
}

class CourseAssignmentSubmittedModel {
  CourseAssignmentSubmittedModel({
    required this.id,
    required this.comments,
    required this.status,
    required this.mark,
    required this.assignmentId,
    required this.fileUrls,
  });

  final int? id;
  final dynamic comments;
  final int? status;
  final int? mark;
  final int? assignmentId;
  final List<String> fileUrls;

  factory CourseAssignmentSubmittedModel.fromJson(Map<String, dynamic> json){
    return CourseAssignmentSubmittedModel(
      id: json["id"],
      comments: json["comments"],
      status: json["status"],
      mark: json["mark"],
      assignmentId: json["assignment_id"],
      fileUrls: json["file_urls"] == null ? [] : List<String>.from(json["file_urls"]!.map((x) => x)),
    );
  }
}
