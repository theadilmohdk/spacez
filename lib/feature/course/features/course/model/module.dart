class CourseModuleModel {
  CourseModuleModel({
    required this.moduleId,
    required this.courseType,
    required this.moduleNo,
    required this.moduleType,
    required this.className,
    required this.featured,
    required this.startTime,
    required this.endTime,
    required this.coursesMasterId,
    required this.examstatus,
    required this.isActive,
    required this.imageUrl,
    required this.bannerImageUrl,
    required this.logoImageUrl,
    required this.reference,
  });

  final int? moduleId;
  final String? courseType;
  final int? moduleNo;
  final String? moduleType;
  final String? className;
  final int? featured;
  final String? startTime;
  final String? endTime;
  final int? coursesMasterId;
  final String? examstatus;
  final bool? isActive;
  final dynamic imageUrl;
  final dynamic bannerImageUrl;
  final dynamic logoImageUrl;
  final Reference? reference;

  factory CourseModuleModel.fromJson(Map<String, dynamic> json) {
    return CourseModuleModel(
      moduleId: json["module_id"],
      courseType: json["course_type"],
      moduleNo: json["module_no"],
      moduleType: json["module_type"],
      className: json["class_name"],
      featured: json["featured"],
      startTime: json["start_time"],
      endTime: json["end_time"],
      coursesMasterId: json["courses_master_id"],
      examstatus: json["examstatus"],
      isActive: json["is_active"],
      imageUrl: json["image_url"],
      bannerImageUrl: json["banner_image_url"],
      logoImageUrl: json["logo_image_url"],
      reference:
          json["reference"] == null
              ? null
              : Reference.fromJson(json["reference"]),
    );
  }
}

class Reference {
  Reference({
    required this.referenceId,
    required this.moduleId,
    required this.referenceText,
    required this.classVideoLink,
    required this.classAudio,
    required this.time,
    required this.classAudioUrl,
    required this.classYoutubeLink,
    required this.documentUrl,
  });

  final int? referenceId;
  final String? moduleId;
  final String? referenceText;
  final dynamic classVideoLink;
  final String? classAudio;
  final dynamic time;
  final dynamic classAudioUrl;
  final dynamic classYoutubeLink;
  final dynamic documentUrl;

  factory Reference.fromJson(Map<String, dynamic> json) {
    return Reference(
      referenceId: json["reference_id"],
      moduleId: json["module_id"],
      referenceText: json["reference_text"],
      classVideoLink: json["class_video_link"],
      classAudio: json["class_audio"],
      time: json["time"],
      classAudioUrl: json["class_audio_url"],
      classYoutubeLink: json["class_youtube_link"],
      documentUrl: json['document_url']
    );
  }
}
