class StudyPlannerTypeModel {
  final String? value;
  final String? label;

  StudyPlannerTypeModel({this.value, this.label});

  factory StudyPlannerTypeModel.fromJson(Map<String, dynamic> json) {
    return StudyPlannerTypeModel(
      value: json['value'] ?? '',
      label: json['label'] ?? '',
    );
  }
}
