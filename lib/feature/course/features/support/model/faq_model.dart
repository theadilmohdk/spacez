class FAQModel {
  final int? id;
  final String? title;
  final String? html;

  FAQModel({this.id, this.title, this.html});

  factory FAQModel.fromJson(Map<String,dynamic>json)=>FAQModel(
    id: json['id'],
    title: json['title'],
    html: json['html']
  );
}
