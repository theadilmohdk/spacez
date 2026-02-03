class UserModel {
  final int? id;
  final String? name;
  final String? username;
  final String? email;
  final dynamic listenerId;
  final String? countryCode;
  final String? phone;
  final dynamic avatar;
  final int? disabled;
  final dynamic emailVerifiedAt;
  final dynamic deletedAt;
  final DateTime? createdAt;
  final DateTime? updatedAt;
  final int? districtId;
  final int? panchayatId;
  final String? ward;
  final String? pin;
  final String? address;
  final String? presentAddress;

  UserModel({
    this.id,
    this.name,
    this.username,
    this.email,
    this.listenerId,
    this.countryCode,
    this.phone,
    this.avatar,
    this.disabled,
    this.emailVerifiedAt,
    this.deletedAt,
    this.createdAt,
    this.updatedAt,
    this.districtId,
    this.panchayatId,
    this.ward,
    this.pin,
    this.address,
    this.presentAddress,
  });

  UserModel copyWith({
    int? id,
    String? name,
    String? username,
    String? email,
    dynamic listenerId,
    String? countryCode,
    String? phone,
    dynamic avatar,
    int? disabled,
    dynamic emailVerifiedAt,
    dynamic deletedAt,
    DateTime? createdAt,
    DateTime? updatedAt,
    int? districtId,
    int? panchayatId,
    String? ward,
    String? pin,
    String? address,
    String? presentAddress,
  }) => UserModel(
    id: id ?? this.id,
    name: name ?? this.name,
    username: username ?? this.username,
    email: email ?? this.email,
    listenerId: listenerId ?? this.listenerId,
    countryCode: countryCode ?? this.countryCode,
    phone: phone ?? this.phone,
    avatar: avatar ?? this.avatar,
    disabled: disabled ?? this.disabled,
    emailVerifiedAt: emailVerifiedAt ?? this.emailVerifiedAt,
    deletedAt: deletedAt ?? this.deletedAt,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    districtId: districtId ?? this.districtId,
    panchayatId: panchayatId ?? this.panchayatId,
    ward: ward ?? this.ward,
    pin: pin ?? this.pin,
    address: address ?? this.address,
    presentAddress: presentAddress ?? this.presentAddress,
  );

  factory UserModel.fromJson(Map<String, dynamic> json) => UserModel(
    id: json["id"],
    name: json["name"],
    username: json["username"],
    email: json["email"],
    listenerId: json["listener_id"],
    countryCode: json["country_code"],
    phone: json["phone"],
    avatar: json["avatar"],
    disabled: json["disabled"],
    emailVerifiedAt: json["email_verified_at"],
    deletedAt: json["deleted_at"],
    createdAt:
        json["created_at"] == null ? null : DateTime.parse(json["created_at"]),
    updatedAt:
        json["updated_at"] == null ? null : DateTime.parse(json["updated_at"]),
    districtId: json["district_id"],
    panchayatId: json["panchayat_id"],
    ward: json["ward"],
    pin: json["pin"],
    address: json["address"],
    presentAddress: json["present_address"],
  );
}
