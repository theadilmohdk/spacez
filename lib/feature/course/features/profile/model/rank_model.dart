class RankModel {
  RankModel({
    required this.id,
    required this.name,
    required this.totalPoints,
    required this.rank,
    required this.photoUrl,
    required this.districtName,
  });

  final int? id;
  final String? name;
  final dynamic totalPoints;
  final dynamic rank;
  final dynamic photoUrl;
  final String? districtName;

  factory RankModel.fromJson(Map<String, dynamic> json) {
    return RankModel(
      id: json["id"],
      name: json["name"],
      totalPoints: json["total_points"],
      rank: json["rank"],
      photoUrl: json["photo_url"],
      districtName: json['district_name'],
    );
  }
}
