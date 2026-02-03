class MyPointModel {
  MyPointModel({
    required this.learningTimePoints,
    required this.classPoints,
    required this.reviewPoints,
    required this.classReviewPoints,
    required this.assignmentPoints,
    required this.feedbackPoints,
    required this.testimonialPoints,
    required this.activityPoints,
    required this.awardPoints,
    required this.awardData,
    required this.totalPoints,
    required this.rank,
    required this.rawData,
  });

  final dynamic learningTimePoints;
  final dynamic classPoints;
  final dynamic reviewPoints;
  final dynamic classReviewPoints;
  final dynamic assignmentPoints;
  final dynamic feedbackPoints;
  final dynamic testimonialPoints;
  final dynamic activityPoints;
  final dynamic awardPoints;
  final AwardData? awardData;
  final dynamic rank;
  final dynamic totalPoints;
  final RawData? rawData;

  factory MyPointModel.fromJson(Map<String, dynamic> json) {
    return MyPointModel(
      learningTimePoints: json["learning_time_points"],
      classPoints: json["class_points"],
      reviewPoints: json["review_points"],
      classReviewPoints: json["class_review_points"],
      assignmentPoints: json["assignment_points"],
      feedbackPoints: json["feedback_points"],
      testimonialPoints: json["testimonial_points"],
      activityPoints: json["activity_points"],
      awardPoints: json["award_points"],
      awardData:
          json["award_data"] == null
              ? null
              : AwardData.fromJson(json["award_data"]),
      totalPoints: json["total_points"],
      rank: json["rank"],
      rawData:
          json["raw_data"] == null ? null : RawData.fromJson(json["raw_data"]),
    );
  }
}

class AwardData {
  AwardData({
    required this.totalPoints,
    required this.totalAwards,
  });

  final dynamic totalPoints;
  final dynamic totalAwards;

  factory AwardData.fromJson(Map<String, dynamic> json) {
    return AwardData(
      totalPoints: json["total_points"],
      totalAwards: json["total_awards"],
    );
  }
}

class Breakdown {
  Breakdown({
    required this.starOfTheWeek,
    required this.annoorExcellenceAward25,
  });

  final AnnoorExcellenceAward25? starOfTheWeek;
  final AnnoorExcellenceAward25? annoorExcellenceAward25;

  factory Breakdown.fromJson(Map<String, dynamic> json) {
    return Breakdown(
      starOfTheWeek:
          json["Star of the Week"] == null
              ? null
              : AnnoorExcellenceAward25.fromJson(json["Star of the Week"]),
      annoorExcellenceAward25:
          json["Annoor Excellence Award '25"] == null
              ? null
              : AnnoorExcellenceAward25.fromJson(
                json["Annoor Excellence Award '25"],
              ),
    );
  }
}

class AnnoorExcellenceAward25 {
  AnnoorExcellenceAward25({
    required this.count,
    required this.pointsPerAward,
    required this.totalPoints,
  });

  final dynamic count;
  final dynamic pointsPerAward;
  final dynamic totalPoints;

  factory AnnoorExcellenceAward25.fromJson(Map<String, dynamic> json) {
    return AnnoorExcellenceAward25(
      count: json["count"],
      pointsPerAward: json["points_per_award"],
      totalPoints: json["total_points"],
    );
  }
}

class RawData {
  RawData({
    required this.learningTimeSeconds,
    required this.classCount,
    required this.reviewCount,
    required this.classReviewCount,
    required this.assignmentCount,
    required this.feedbackCount,
    required this.testimonialCount,
  });

  final dynamic learningTimeSeconds;
  final dynamic classCount;
  final dynamic reviewCount;
  final dynamic classReviewCount;
  final dynamic assignmentCount;
  final dynamic feedbackCount;
  final dynamic testimonialCount;

  factory RawData.fromJson(Map<String, dynamic> json) {
    return RawData(
      learningTimeSeconds: json["learning_time_seconds"],
      classCount: json["class_count"],
      reviewCount: json["review_count"],
      classReviewCount: json["class_review_count"],
      assignmentCount: json["assignment_count"],
      feedbackCount: json["feedback_count"],
      testimonialCount: json["testimonial_count"],
    );
  }
}
