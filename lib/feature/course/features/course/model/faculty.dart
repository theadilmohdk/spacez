class FacultyModel {
  final int? id;
  final String? name;
  final String? email;
  final String? mobile;
  final String? description;
  final dynamic photoUrl;

  FacultyModel({
    this.id,
    this.name,
    this.email,
    this.mobile,
    this.description,
    this.photoUrl,
  });

  factory FacultyModel.fromJson(Map<String, dynamic> json) => FacultyModel(
    id: json["id"],
    name: json["name"],
    email: json["email"],
    mobile: json["mobile"],
    description: json["description"],
    photoUrl: json['photo_url'],
  );
}
