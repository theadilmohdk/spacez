class FamilyMemberModel {
  final int? id;
  final String? name;
  final String? sex;
  final int? defectEye;
  final String? age;
  final String? countryCodeMobile;
  final String? mobile;
  final int? rollNumber;
  final String? parentFlag;
  final String? email;
  final DateTime? dob;
  final String? qualification;
  final dynamic photoUrl;

  FamilyMemberModel({
    this.id,
    this.name,
    this.sex,
    this.defectEye,
    this.age,
    this.countryCodeMobile,
    this.mobile,
    this.rollNumber,
    this.parentFlag,
    this.email,
    this.dob,
    this.qualification,
    this.photoUrl,
  });

  factory FamilyMemberModel.fromJson(Map<String, dynamic> json) =>
      FamilyMemberModel(
        id: json["id"],
        name: json["name"],
        sex: json["sex"],
        defectEye: json["defect_eye"],
        age: json["age"],
        countryCodeMobile: json["country_code_mobile"],
        mobile: json["mobile"],
        rollNumber: json["roll_number"],
        parentFlag: json["parent_flag"],
        email: json["email"],
        dob: json["dob"] == null ? null : DateTime.parse(json["dob"]),
        qualification: json["qualification"],
        photoUrl: json["photo_url"],
      );

  Map<String, dynamic> toJson() => {
    "name": name,
    "sex": sex,
    "defect_eye": defectEye,
    "age": age,
    "email": email ?? "",
    "dob": dob?.toIso8601String(),
    "qualification": qualification ?? "",
    // "photo_url": photoUrl ?? '',
  };
}
