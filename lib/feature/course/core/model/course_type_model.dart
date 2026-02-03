class CourseTypeModel {
  final int? id;
  final String? name;
  final String? value;
  final String? logoUrl;

  CourseTypeModel({this.id, this.name, this.value, this.logoUrl});

  factory CourseTypeModel.fromJson(Map<String, dynamic> json) =>
      CourseTypeModel(
        id: json["id"],
        name: json["name"],
        value: json["value"],
        logoUrl: json["logo_url"],
      );
}
