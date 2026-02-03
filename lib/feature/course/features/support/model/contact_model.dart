class ContactModel {
  final String? title;
  final String? link;
  final dynamic fileUrl;

  ContactModel({this.title, this.link,this.fileUrl});

  factory ContactModel.fromJson(Map<String, dynamic> json) => ContactModel(
    title: json["title"],
    link: json["link"],
    fileUrl: json["file_url"],
  );
}
