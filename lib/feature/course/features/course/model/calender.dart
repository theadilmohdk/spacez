class CourseCalenderModel {
  CourseCalenderModel({
    required this.id,
    required this.tittle,
    required this.date,
    required this.courseMasterId,
    required this.createdBy,
    required this.createdAt,
    required this.updatedAt,
  });

  final int? id;
  final String? tittle;
  final DateTime? date;
  final int? courseMasterId;
  final int? createdBy;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  factory CourseCalenderModel.fromJson(Map<String, dynamic> json){
    return CourseCalenderModel(
      id: json["id"],
      tittle: json["tittle"],
      date: DateTime.tryParse(json["date"] ?? ""),
      courseMasterId: json["course_master_id"],
      createdBy: json["created_by"],
      createdAt: DateTime.tryParse(json["created_at"] ?? ""),
      updatedAt: DateTime.tryParse(json["updated_at"] ?? ""),
    );
  }

}
