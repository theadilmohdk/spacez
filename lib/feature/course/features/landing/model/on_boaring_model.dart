class OnBoardingModel {
  final String? title;
  final String? html;
  final String? fileUrl;

  OnBoardingModel({this.title, this.html, this.fileUrl});

  factory OnBoardingModel.fromJson(Map<String, dynamic> json) =>
      OnBoardingModel(
        title: json["title"],
        html: json["html"],
        fileUrl: json["file_url"],
      );
}
