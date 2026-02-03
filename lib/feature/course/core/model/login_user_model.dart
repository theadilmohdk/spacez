class LoginUserModel {
  LoginUserModel({
    required this.id,
    required this.name,
    required this.sex,
    required this.defectEye,
    required this.age,
    required this.rollNumber,
    required this.parentFlag,
    required this.email,
    required this.dob,
    required this.qualification,
    required this.photo,
    required this.mobile,
    required this.countryCodeMobile,
    required this.districtId,
    required this.panchayatId,
    required this.ward,
    required this.pin,
    required this.address,
    required this.presentAddress,
    required this.photoUrl,
  });

  final int? id;
  final String? name;
  final String? sex;
  final int? defectEye;
  final String? age;
  final int? rollNumber;
  final String? parentFlag;
  final String? email;
  final dynamic dob;
  final String? qualification;
  final dynamic photo;
  final String? mobile;
  final String? countryCodeMobile;
  final int? districtId;
  final int? panchayatId;
  final String? ward;
  final String? pin;
  final String? address;
  final String? presentAddress;
  final dynamic photoUrl;

  factory LoginUserModel.fromJson(Map<String, dynamic> json){
    return LoginUserModel(
      id: json["id"],
      name: json["name"],
      sex: json["sex"],
      defectEye: json["defect_eye"],
      age: json["age"],
      rollNumber: json["roll_number"],
      parentFlag: json["parent_flag"],
      email: json["email"],
      dob: json["dob"],
      qualification: json["qualification"],
      photo: json["photo"],
      mobile: json["mobile"],
      countryCodeMobile: json["country_code_mobile"],
      districtId: json["district_id"],
      panchayatId: json["panchayat_id"],
      ward: json["ward"],
      pin: json["pin"],
      address: json["address"],
      presentAddress: json["present_address"],
      photoUrl: json["photo_url"],
    );
  }

}
