class TutorialModel {
  TutorialModel({
    required this.title,
    required this.html,
    required this.file,
    required this.type,
    required this.youtubeLink,
    required this.link,
    required this.fileUrl,
    required this.filePath,
  });

  final String? title;
  final String? html;
  final dynamic file;
  final String? type;
  final String? youtubeLink;
  final String? link;
  final bool? fileUrl;
  final bool? filePath;

  factory TutorialModel.fromJson(Map<String, dynamic> json) {
    return TutorialModel(
      title: json["title"],
      html: json["html"],
      file: json["file"],
      type: json["type"],
      youtubeLink: json["youtube_link"],
      link: json["link"],
      fileUrl: json["file_url"],
      filePath: json["file_path"],
    );
  }
}
