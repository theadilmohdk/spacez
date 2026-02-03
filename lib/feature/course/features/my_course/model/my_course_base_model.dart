class MyCourseBaseModel {
  final int? id;
  final String? courseName;
  final String? scholar;
  final int? totalModules;
  final int? completedModules;
  final dynamic percentage;
  final String? imageUrl;
  final int? isChecked;
  final DateTime? endDate;
  final DateTime? certificateDate;
  final DateTime? resultDate;

  MyCourseBaseModel({
    this.id,
    this.courseName,
    this.scholar,
    this.totalModules,
    this.completedModules,
    this.percentage,
    this.imageUrl,
    this.isChecked,
    this.endDate,
    this.certificateDate,
    this.resultDate,
  });

  factory MyCourseBaseModel.fromJson(Map<String, dynamic> json) =>
      MyCourseBaseModel(
        id: json["id"],
        courseName: json["course_name"],
        scholar: json["scholar"],
        totalModules: json["total_modules"],
        completedModules: json["completed_modules"],
        percentage: json["percentage"],
        imageUrl: json["image_url"],
        isChecked: json["is_checked"],
        endDate: json["end_date"] == null ? null : DateTime.tryParse(json['end_date']),
        certificateDate: json["certificate_date"] == null ? null : DateTime.tryParse(json['certificate_date']),
        resultDate: json["result_date"] == null ? null : DateTime.tryParse(json['result_date']),
      );
}
