class CourseLateExamModel {
  final int? id;
  final String? comments;
  final String? startDate;
  final String? endDate;
  final int? courseMasterId;
  final int? status;
  final String? statusText;
  final String? replay;

  CourseLateExamModel({
    this.id,
    this.comments,
    this.startDate,
    this.endDate,
    this.courseMasterId,
    this.status,
    this.statusText,
    this.replay,
  });

  factory CourseLateExamModel.fromJson(Map<String, dynamic> json) =>
      CourseLateExamModel(
        id: json["id"],
        comments: json["comments"],
        startDate: json["start_date"].toString(),
        endDate: json["end_date"].toString(),
        courseMasterId: json["course_master_id"],
        status: json["status"],
        statusText: json["status_text"],
        replay: json["replay"] ?? json["status_text"],
      );
}
