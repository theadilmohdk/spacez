class CourseDoubtModel {
  CourseDoubtModel({
    required this.id,
    required this.courseCandidateId,
    required this.coursesMasterId,
    required this.doubt,
    required this.answer,
    required this.answeredBy,
    required this.answeredAt,
    required this.createdAt,
    required this.updatedAt,
    required this.public,
    required this.candidate,
  });

  final int? id;
  final int? courseCandidateId;
  final int? coursesMasterId;
  final String? doubt;
  final dynamic answer;
  final dynamic answeredBy;
  final dynamic answeredAt;
  final DateTime? createdAt;
  final DateTime? updatedAt;
  final int? public;
  final Candidate? candidate;

  factory CourseDoubtModel.fromJson(Map<String, dynamic> json){
    return CourseDoubtModel(
      id: json["id"],
      courseCandidateId: json["course_candidate_id"],
      coursesMasterId: json["courses_master_id"],
      doubt: json["doubt"],
      answer: json["answer"],
      answeredBy: json["answered_by"],
      answeredAt: DateTime.tryParse(json["answered_at"]??''),
      createdAt: DateTime.tryParse(json["created_at"] ?? ""),
      updatedAt: DateTime.tryParse(json["updated_at"] ?? ""),
      public: json["public"],
      candidate: json["candidate"] == null ? null : Candidate.fromJson(json["candidate"]),
    );
  }

}

class Candidate {
  Candidate({
    required this.id,
    required this.name,
    required this.photoUrl,
  });

  final int? id;
  final String? name;
  final dynamic photoUrl;

  factory Candidate.fromJson(Map<String, dynamic> json){
    return Candidate(
      id: json["id"],
      name: json["name"],
      photoUrl: json["photo_url"],
    );
  }

}
