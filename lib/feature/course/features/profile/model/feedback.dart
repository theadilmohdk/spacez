class FeedbackModel {
  FeedbackModel({
    required this.id,
    required this.comment,
    required this.star,
    required this.userName,
    required this.rollNumber,
  });

  final int? id;
  final String? comment;
  final dynamic star;
  final String? userName;
  final int? rollNumber;

  factory FeedbackModel.fromJson(Map<String, dynamic> json){
    return FeedbackModel(
      id: json["id"],
      comment: json["comment"],
      star: json["star"],
      userName: json["user_name"],
      rollNumber: json["roll_number"],
    );
  }

}
