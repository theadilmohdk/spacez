import 'package:peace_radio/feature/course/utils/constant/app_strings.dart';

class ApiConfig {
  static const String baseUrl = '${AppStrings.domain}/v2/api';
  static const String landing = '/get/splash';
  static const String verifyNumber = '/check-user';
  static const String verifyOtp = '/login';
  static const String registerProfile = '/register';
  static const String resendOtp = '/forget-password';
  static const String getDistrict = '/district';
  static const String getPanchayat = '/panchayat';
  static const String getHomeSliders = '/get/slider';
  static const String getSliders = '/home-slider';
  static const String logout = '/logout';
  static const String changePhoneNumber = '/user-phonenumber-change-otp';
  static const String changePhoneNumberVerify = '/user-phonenumber-change-verify';

  static const String getMembersList = '/members-list';
  static const String achievements = '/my-achievements';
  static const String enrollCourse = '/members-course-entroll';
  static const String enrollPaidCoursePromo = '/course-check-code';
  static const String addMember = '/members-store';
  static const String updateProfile = '/members-store';
  static const String detachMember = '/members-detach-otp';
  static const String detachMemberVerify = '/members-detach-verify';
  static const String getProfile = '/home';
  static const String deleteMember = '/members-delete';
  static const String courseType = '/course-types';
  static const String activeCourse = '/my-active-course-list';
  static const String courseReset = '/members-course-reset';
  static const String courseDrop = '/members-course-unentroll';
  static const String homeDetails = '/members-home-list';
  static const String submitModule = '/submit-module';
  static const String startExam = '/start-exam';
  static const String submitDoubt = '/submit-doubt';
  static const String submitAssignment = '/submit-assignment';
  static const String answerQuestion = '/answer-question?course_candidate_id=';
  static const String submitLateExamRequest = '/submit-late-exam-request';
  static const String generalFaq = '/general-faq';
  static const String getTutorials = '/get/tutorial';
  static const String whatsappHelpline = '/get/whatsapphelpline';
  static const String contactUs = '/get/contactus';
  static const String generalFeedback = '/list-general-feedback?page=';
  static const String testimonials = '/list-testimonial?page=';
  static const String savePlaylist = '/update-course-playlist';
  static const String submitTestimonial = '/submit-testimonial';
  static const String submitFeedback = '/submit-feedback';
  static const String getSystemDetails = '/get/SystemData';
  static const String getMedal = '/get-data';
  static const String getMyPoints = '/my-points';
  static const String getTopCandidates = '/get-top-candidates';
  static const String submitStudyPlanner = '/submit-psp';
  static const String deleteStudyPlanner = '/delete-psp';
  static const String getStudyPlannerTypes = '/psp/types';
  static const String getFacultyList = '/list-faculty';
  static const String deleteAssignment = '/delete-assignment';
  static const String featuredPlaylist = '/featured-list';
  static const String saveQuestionAnswer = '/answer-question';

  static String onGoingCourses(String candidateId) {
    return '/my-course-list/$candidateId?status=ongoing';
  }

  static String completedCourses(String candidateId) {
    return '/my-course-list/$candidateId?status=completed';
  }

  static String getCourse(String courseId, String candidateId) {
    return '/course-details/$courseId?course_candidate_id=$candidateId';
  }

  static String courseList(String courseType, int page) {
    return '/course-type-list/0?course_type=$courseType&page=$page';
  }

  static String getPlaylist(String type,int page){
    return'/course-type-list/0?course_type=$type&page=$page';
  }

  static String getMyCertificate(String candidateId ,String type, int page){
    return '/my-certificate-list/$candidateId?course_type=$type&page=$page';
  }

  static String getExclusiveCourseList(String candidateId,String type,int page){
    return '/course-type-list/$candidateId?course_type=$type&page=$page';
  }

  static String getPaidCourses(String candidateId,int page){
    return '/course-group-list/$candidateId?course_group=paid&page=$page';
  }

  static String fetchQuestions(String moduleId, String candidateId){
    return '/module-questions/$moduleId?course_candidate_id=$candidateId';
  }

  static String getModuleWiseQuestion(String moduleId,String candidateId){
    return '/module-questions/$moduleId?course_candidate_id=$candidateId';
  }

  static String getGrades(String candidateId,int page){
    return '/my-grade-list/$candidateId?page=$page';
  }

  static String getCourseFeedback(String candidateId,int courseId){
    return '/list-feedback?course_candidate_id=$candidateId&course_master_id=$courseId';
  }

  static String getCourseDoubt(String candidateId,int courseId){
    return '/list-doubt?course_candidate_id=$candidateId&course_master_id=$courseId';
  }

  static String getClassPlaylists(String candidateId, int moduleId){
    return '/members-course-playlist/$moduleId?course_candidate_id=$candidateId';
  }

  static String getSavedStudyPlanner(String candidateId){
    return '/list-psp?course_candidate_id=$candidateId';
  }

  static String getSavedPlaylist(int moduleId, String candidateId){
    return '/members-course-playlist/$moduleId?course_candidate_id=$candidateId';
  }

  static String getCourseCertificate(String candidateId, int courseId){
    return '/get-certificate-link?course_candidate_id=$candidateId&course_master_id=$courseId';
  }

  static String lastPlayedCourse(String candidateId){
    return '/latest-course-played?course_candidate_id=$candidateId';
  }

  static String getGradeDetails(String candidateId,int courseId){
    return '/course-grade-list?course_candidate_id=$candidateId&course_master_id=$courseId';
  }

  static String searchCourse(String candidateId, String text, int page){
    return '/search?search=$text&course_candidate_id=$candidateId&page=$page';
  }
}
