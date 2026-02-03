class UserRegisterModel {
  final String name;
  final String email;
  final String age;
  final String districtId;
  final String panchayathId;
  final String ward;
  final String address;
  final String pin;
  final String presentAddress;
  final String sex;
  final String qualification;
  final String defectedEye;
  final String mobile;
  final String countryCode;

  UserRegisterModel({
    required this.name,
    required this.email,
    required this.age,
    required this.districtId,
    required this.panchayathId,
    required this.ward,
    required this.address,
    required this.pin,
    required this.presentAddress,
    required this.sex,
    required this.qualification,
    required this.defectedEye,
    required this.mobile,
    required this.countryCode,
  });

  Map<String, dynamic> toJson() => {
    "name": name,
    "email": email,
    "age": age,
    "district_id": districtId,
    "panchayat_id": panchayathId,
    "ward": ward,
    "address": address,
    "pin": pin,
    "present_address": presentAddress,
    "sex": sex,
    "qualification": qualification,
    "defect_eye": defectedEye,
    "mobile": mobile,
    "country_code": countryCode,
  };
}