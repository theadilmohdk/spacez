class SavedPlaylistModel {
  SavedPlaylistModel({
    required this.id,
    required this.courseName,
    required this.courseNameEng,
    required this.scholar,
    required this.courseDescription,
    required this.type,
    required this.lastPlayedModuleId,
    required this.lastPlayedTime,
    required this.imageUrl,
    required this.bannerImageUrl,
    required this.logoImageUrl,
    required this.modules,
  });

  final int? id;
  final String? courseName;
  final String? courseNameEng;
  final String? scholar;
  final String? courseDescription;
  final String? type;
  final dynamic lastPlayedModuleId;
  final dynamic lastPlayedTime;
  final String? imageUrl;
  final dynamic bannerImageUrl;
  final String? logoImageUrl;
  final List<Module> modules;

  factory SavedPlaylistModel.fromJson(Map<String, dynamic> json){
    return SavedPlaylistModel(
      id: json["id"],
      courseName: json["course_name"],
      courseNameEng: json["course_name_eng"],
      scholar: json["scholar"],
      courseDescription: json["course_description"],
      type: json["type"],
      lastPlayedModuleId: json["last_played_module_id"],
      lastPlayedTime: json["last_played_time"],
      imageUrl: json["image_url"],
      bannerImageUrl: json["banner_image_url"],
      logoImageUrl: json["logo_image_url"],
      modules: json["modules"] == null ? [] : List<Module>.from(json["modules"]!.map((x) => Module.fromJson(x))),
    );
  }

}

class Module {
  Module({
    required this.moduleId,
    required this.courseType,
    required this.moduleNo,
    required this.moduleType,
    required this.className,
    required this.coursesMasterId,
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
  final int? coursesMasterId;
  final bool? imageUrl;
  final bool? bannerImageUrl;
  final bool? logoImageUrl;
  final Reference? reference;

  factory Module.fromJson(Map<String, dynamic> json){
    return Module(
      moduleId: json["module_id"],
      courseType: json["course_type"],
      moduleNo: json["module_no"],
      moduleType: json["module_type"],
      className: json["class_name"],
      coursesMasterId: json["courses_master_id"],
      imageUrl: json["image_url"],
      bannerImageUrl: json["banner_image_url"],
      logoImageUrl: json["logo_image_url"],
      reference: json["reference"] == null ? null : Reference.fromJson(json["reference"]),
    );
  }

}

class Reference {
  Reference({
    required this.referenceId,
    required this.coursesMasterId,
    required this.classAudio,
    required this.moduleId,
    required this.classVideoLink,
    required this.referenceText,
    required this.time,
    required this.classAudioUrl,
    required this.classYoutubeLink,
  });

  final int? referenceId;
  final int? coursesMasterId;
  final String? classAudio;
  final String? moduleId;
  final dynamic classVideoLink;
  final dynamic referenceText;
  final dynamic time;
  final String? classAudioUrl;
  final bool? classYoutubeLink;

  factory Reference.fromJson(Map<String, dynamic> json){
    return Reference(
      referenceId: json["reference_id"],
      coursesMasterId: json["courses_master_id"],
      classAudio: json["class_audio"],
      moduleId: json["module_id"],
      classVideoLink: json["class_video_link"],
      referenceText: json["reference_text"],
      time: json["time"],
      classAudioUrl: json["class_audio_url"],
      classYoutubeLink: json["class_youtube_link"],
    );
  }

}
