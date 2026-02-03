class TestmonialModel {
  TestmonialModel({
    required this.testimonial,
    required this.courseCandidateId,
    required this.candidateName,
    required this.id,
    required this.districtName,
  });

  final String? testimonial;
  final int? id;
  final int? courseCandidateId;
  final String? candidateName;
  final String? districtName;

  factory TestmonialModel.fromJson(Map<String, dynamic> json) {
    return TestmonialModel(
      testimonial: json["testimonial"],
      courseCandidateId: json["course_candidate_id"],
      candidateName: json["candidate_name"],
      id: json['testimonial_id'],
      districtName: json['district_name'],
    );
  }
}
