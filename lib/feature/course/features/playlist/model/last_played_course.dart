class LastPlayedCourseModel {
  LastPlayedCourseModel({
    required this.id,
    required this.courseCandidateId,
    required this.coursesReferenceId,
    required this.moduleId,
    required this.coursesMasterId,
    required this.time,
    required this.percentage,
    required this.createdAt,
    required this.updatedAt,
    required this.reference,
  });

  final int? id;
  final int? courseCandidateId;
  final int? coursesReferenceId;
  final int? moduleId;
  final int? coursesMasterId;
  final String? time;
  final dynamic percentage;
  final DateTime? createdAt;
  final DateTime? updatedAt;
  final Reference? reference;

  factory LastPlayedCourseModel.fromJson(Map<String, dynamic> json){
    return LastPlayedCourseModel(
      id: json["id"],
      courseCandidateId: json["course_candidate_id"],
      coursesReferenceId: json["courses_reference_id"],
      moduleId: json["module_id"],
      coursesMasterId: json["courses_master_id"],
      time: json["time"],
      percentage: json["percentage"],
      createdAt: DateTime.tryParse(json["created_at"] ?? ""),
      updatedAt: DateTime.tryParse(json["updated_at"] ?? ""),
      reference: json["reference"] == null ? null : Reference.fromJson(json["reference"]),
    );
  }

}

class Reference {
  Reference({
    required this.id,
    required this.moduleId,
    required this.classAudio,
    required this.classVideoLink,
    required this.classAudioUrl,
    required this.classYoutubeLink,
    required this.module,
  });

  final int? id;
  final String? moduleId;
  final String? classAudio;
  final dynamic classVideoLink;
  final String? classAudioUrl;
  final bool? classYoutubeLink;
  final Module? module;

  factory Reference.fromJson(Map<String, dynamic> json){
    return Reference(
      id: json["id"],
      moduleId: json["module_id"],
      classAudio: json["class_audio"],
      classVideoLink: json["class_video_link"],
      classAudioUrl: json["class_audio_url"],
      classYoutubeLink: json["class_youtube_link"],
      module: json["module"] == null ? null : Module.fromJson(json["module"]),
    );
  }

}

class Module {
  Module({
    required this.id,
    required this.coursesMasterId,
    required this.className,
    required this.logoImage,
    required this.moduleNo,
    required this.imageUrl,
    required this.bannerImageUrl,
    required this.logoImageUrl,
    required this.master,
  });

  final int? id;
  final int? coursesMasterId;
  final String? className;
  final dynamic logoImage;
  final int? moduleNo;
  final bool? imageUrl;
  final bool? bannerImageUrl;
  final bool? logoImageUrl;
  final Master? master;

  factory Module.fromJson(Map<String, dynamic> json){
    return Module(
      id: json["id"],
      coursesMasterId: json["courses_master_id"],
      className: json["class_name"],
      logoImage: json["logo_image"],
      moduleNo: json["module_no"],
      imageUrl: json["image_url"],
      bannerImageUrl: json["banner_image_url"],
      logoImageUrl: json["logo_image_url"],
      master: json["master"] == null ? null : Master.fromJson(json["master"]),
    );
  }

}

class Master {
  Master({
    required this.id,
    required this.courseName,
    required this.type,
    required this.logoImage,
    required this.imageUrl,
    required this.bannerImageUrl,
    required this.logoImageUrl,
  });

  final int? id;
  final String? courseName;
  final String? type;
  final dynamic logoImage;
  final String? imageUrl;
  final dynamic bannerImageUrl;
  final String? logoImageUrl;

  factory Master.fromJson(Map<String, dynamic> json){
    return Master(
      id: json["id"],
      courseName: json["course_name"],
      type: json["type"],
      logoImage: json["logo_image"],
      imageUrl: json["image_url"],
      bannerImageUrl: json["banner_image_url"],
      logoImageUrl: json["logo_image_url"],
    );
  }
}
