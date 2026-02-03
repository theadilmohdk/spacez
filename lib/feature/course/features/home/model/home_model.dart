class HomeModel {
  HomeModel({
    required this.enrolledCourse,
    required this.courses,
    required this.paidCourse,
  });

  final List<HomeEnrolledCourseModel> enrolledCourse;
  final List<HomeCourseModel> courses;
  final List<HomePaidCourseModel> paidCourse;

  factory HomeModel.fromJson(Map<String, dynamic> json) {
    return HomeModel(
      enrolledCourse:
          json["Entrolled course"] == null
              ? []
              : List<HomeEnrolledCourseModel>.from(
                json["Entrolled course"]!.map(
                  (x) => HomeEnrolledCourseModel.fromJson(x),
                ),
              ),
      courses:
          json["Courses"] == null
              ? []
              : List<HomeCourseModel>.from(
                json["Courses"]!.map((x) => HomeCourseModel.fromJson(x)),
              ),
      paidCourse:
          json["Paid course"] == null
              ? []
              : List<HomePaidCourseModel>.from(
                json["Paid course"]!.map(
                  (x) => HomePaidCourseModel.fromJson(x),
                ),
              ),
    );
  }
}

class HomeCourseModel {
  HomeCourseModel({
    required this.id,
    required this.courseName,
    required this.courseNameEng,
    required this.courseDescription,
    required this.scholar,
    required this.price,
    required this.totalModules,
    required this.isChecked,
    required this.averageRating,
    required this.imageUrl,
  });

  final int? id;
  final String? courseName;
  final String? courseNameEng;
  final String? courseDescription;
  final String? scholar;
  final dynamic price;
  final int? totalModules;
  final int? isChecked;
  final dynamic averageRating;
  final String? imageUrl;

  factory HomeCourseModel.fromJson(Map<String, dynamic> json) {
    return HomeCourseModel(
      id: json["id"],
      courseName: json["course_name"],
      courseNameEng: json["course_name_eng"],
      courseDescription: json["course_description"],
      scholar: json["scholar"],
      totalModules: json["total_modules"],
      price: json['price'],
      isChecked: json["is_checked"],
      averageRating: json["average_rating"],
      imageUrl: json["image_url"],
    );
  }
}

class HomeEnrolledCourseModel {
  HomeEnrolledCourseModel({
    required this.id,
    required this.courseName,
    required this.isChecked,
    required this.isEnrolled,
    required this.percentage,
    required this.completedModules,
    required this.totalModules,
    required this.imageUrl,
    required this.endDate,
    required this.resultDate,
    required this.certificateDate,
    required this.publishDate,
    required this.feedbackDate,
    this.nextModule,
  });

  final int? id;
  final String? courseName;
  final int? isChecked;
  final String? isEnrolled;
  final dynamic percentage;
  final int? completedModules;
  final int? totalModules;
  final String? imageUrl;
  final DateTime? endDate;
  final DateTime? resultDate;
  final DateTime? feedbackDate;
  final DateTime? certificateDate;
  final DateTime? publishDate;
  final NextModule? nextModule;

  factory HomeEnrolledCourseModel.fromJson(Map<String, dynamic> json) {
    return HomeEnrolledCourseModel(
      id: json["id"],
      courseName: json["course_name"],
      isChecked: json["is_checked"],
      isEnrolled: json["is_enrolled"],
      percentage: json["percentage"],
      completedModules: json["completed_modules"],
      totalModules: json["total_modules"],
      imageUrl: json["image_url"],
      endDate: json['end_date'] == null ? null : DateTime.tryParse(json['end_date']),
      resultDate: json['result_date'] == null ? null : DateTime.tryParse(json['result_date']),
      feedbackDate: json['feedback_date'] == null ? null : DateTime.tryParse(json['feedback_date']),
      certificateDate: json['certificate_date'] == null ? null : DateTime.tryParse(json['certificate_date']),
      publishDate: json['publish_date'] == null ? null : DateTime.tryParse(json['publish_date']),
      nextModule: json['next_module_to_answer'] == null ? null : NextModule.fromJson(json['next_module_to_answer']),
    );
  }
}

class NextModule {
  final String? moduleType;

  NextModule({this.moduleType});

  factory NextModule.fromJson(Map<String, dynamic> json) {
    return NextModule(
      moduleType: json["module_type"],
    );
  }

}


class HomePaidCourseModel {
  final int? id;
  final String? courseName;
  final String? scholar;
  final dynamic price;
  final dynamic averageRating;
  final String? imageUrl;

  HomePaidCourseModel({
    this.id,
    this.courseName,
    this.scholar,
    this.price,
    this.averageRating,
    this.imageUrl,
  });

  factory HomePaidCourseModel.fromJson(Map<String, dynamic> json) {
    return HomePaidCourseModel(
      id: json["id"],
      courseName: json["course_name"],
      scholar: json["scholar"],
      price: double.parse(json['price'].toString()),
      imageUrl: json["image_url"],
      averageRating: double.parse(json['average_rating'].toString()),
    );
  }
}
