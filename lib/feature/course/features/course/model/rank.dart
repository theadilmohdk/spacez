class CourseRankModel {
  CourseRankModel({
    required this.id,
    required this.rank,
    required this.courseCandidateId,
    required this.courseMasterId,
    required this.certificate,
    required this.candidate,
  });

  final int? id;
  final int? rank;
  final int? courseCandidateId;
  final int? courseMasterId;
  final bool? certificate;
  final Candidate? candidate;

  factory CourseRankModel.fromJson(Map<String, dynamic> json){
    return CourseRankModel(
      id: json["id"],
      rank: json["rank"],
      courseCandidateId: json["course_candidate_id"],
      courseMasterId: json["course_master_id"],
      certificate: json["certificate"],
      candidate: json["candidate"] == null ? null : Candidate.fromJson(json["candidate"]),
    );
  }

}

class Candidate {
  Candidate({
    required this.id,
    required this.name,
    required this.rollNumber,
    required this.photoUrl,
    required this.courseUser,
  });

  final int? id;
  final String? name;
  final int? rollNumber;
  final dynamic photoUrl;
  final CourseUser? courseUser;

  factory Candidate.fromJson(Map<String, dynamic> json){
    return Candidate(
      id: json["id"],
      name: json["name"],
      rollNumber: json["roll_number"],
      photoUrl: json["photo_url"],
      courseUser: json['course_user'] == null ? null : CourseUser.fromJson(json['course_user'])
    );
  }

}


class CourseUser {
  final int? id;
  final int? districtId;
  final District? district;

  CourseUser({
    this.id,
    this.districtId,
    this.district,
  });

  factory CourseUser.fromJson(Map<String, dynamic> json) => CourseUser(
    id: json["id"],
    districtId: json["district_id"],
    district: json["district"] == null ? null : District.fromJson(json["district"]),
  );
}

class District {
  final int? id;
  final String? name;

  District({
    this.id,
    this.name,
  });

  factory District.fromJson(Map<String, dynamic> json) => District(
    id: json["id"],
    name: json["name"],
  );
}

