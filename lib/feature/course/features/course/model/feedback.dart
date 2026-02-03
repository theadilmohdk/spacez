class CourseFeedBackModel {
  CourseFeedBackModel({
    required this.id,
    required this.comment,
    required this.createdAt,
    required this.updatedAt,
    required this.star,
    required this.candidate,
  });

  final int? id;
  final String? comment;
  final DateTime? createdAt;
  final DateTime? updatedAt;
  final int? star;
  final Candidate? candidate;

  factory CourseFeedBackModel.fromJson(Map<String, dynamic> json) {
    return CourseFeedBackModel(
      id: json["id"],
      comment: json["comment"],
      createdAt: DateTime.tryParse(json["created_at"] ?? ""),
      updatedAt: DateTime.tryParse(json["updated_at"] ?? ""),
      star: json["star"],
      candidate:
          json["candidate"] == null
              ? null
              : Candidate.fromJson(json["candidate"]),
    );
  }
}

class Candidate {
  Candidate({required this.name, required this.photoUrl});

  final String? name;
  final dynamic photoUrl;

  factory Candidate.fromJson(Map<String, dynamic> json) {
    return Candidate(name: json["name"], photoUrl: json["photo_url"]);
  }
}
