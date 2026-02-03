class PlaylistCourseType {
  final int? id;
  final String? name;
  final String? value;
  final String? logoUrl;

  PlaylistCourseType({this.id, this.name, this.value, this.logoUrl});

  factory PlaylistCourseType.fromJson(Map<String, dynamic> json) {
    return PlaylistCourseType(
      id: json['id'],
      name: json['name'],
      value: json['value'],
      logoUrl: json['logo_url'],
    );
  }
}
