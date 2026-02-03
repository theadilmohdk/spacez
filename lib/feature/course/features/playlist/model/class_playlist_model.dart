class ClassPlaylistModel {
  ClassPlaylistModel({
    required this.id,
    required this.courseName,
    required this.courseNameEng,
    required this.scholar,
    required this.courseDescription,
    required this.type,
    required this.lastPlayedModuleId,
    required this.lastPlayedTime,
    required this.imageUrl,
    required this.logoImageUrl,
    required this.modules,
  });

  final int? id;
  final String? courseName;
  final String? courseNameEng;
  final String? scholar;
  final String? courseDescription;
  final String? type;
  final int? lastPlayedModuleId;
  final String? lastPlayedTime;
  final String? imageUrl;
  final String? logoImageUrl;
  final List<Module> modules;

  factory ClassPlaylistModel.fromJson(Map<String, dynamic> json){
    return ClassPlaylistModel(
      id: json["id"],
      courseName: json["course_name"],
      courseNameEng: json["course_name_eng"],
      scholar: json["scholar"],
      courseDescription: json["course_description"],
      type: json["type"],
      lastPlayedModuleId: json["last_played_module_id"],
      lastPlayedTime: json["last_played_time"],
      imageUrl: json["image_url"],
      logoImageUrl: json["logo_image_url"],
      modules: json["modules"] == null ? [] : List<Module>.from(json["modules"]!.map((x) => Module.fromJson(x))),
    );
  }

}

class Module {
  Module({
    required this.moduleId,
    required this.moduleNo,
    required this.moduleType,
    required this.className,
    required this.coursesMasterId,
    required this.reference,
  });

  final int? moduleId;
  final int? moduleNo;
  final String? moduleType;
  final String? className;
  final int? coursesMasterId;
  final Reference? reference;

  factory Module.fromJson(Map<String, dynamic> json){
    return Module(
      moduleId: json["module_id"],
      moduleNo: json["module_no"],
      moduleType: json["module_type"],
      className: json["class_name"],
      coursesMasterId: json["courses_master_id"],
      reference: json["reference"] == null ? null : Reference.fromJson(json["reference"]),
    );
  }

}

class Reference {
  Reference({
    required this.referenceId,
    required this.coursesMasterId,
    required this.moduleId,
    required this.classAudioUrl,
    required this.classYoutubeLink,
  });

  final int? referenceId;
  final int? coursesMasterId;
  final String? moduleId;
  final dynamic classAudioUrl;
  final dynamic classYoutubeLink;

  factory Reference.fromJson(Map<String, dynamic> json){
    return Reference(
      referenceId: json["reference_id"],
      coursesMasterId: json["courses_master_id"],
      moduleId: json["module_id"],
      classAudioUrl: json["class_audio_url"],
      classYoutubeLink: json["class_youtube_link"],
    );
  }

}
