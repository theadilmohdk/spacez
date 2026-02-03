import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:peace_radio/feature/course/features/auth/view/login_screen.dart';
import 'package:peace_radio/feature/course/features/auth/view/otp_verification_screen.dart';
import 'package:peace_radio/feature/course/features/auth/view/user_new_profile_screen.dart';
import 'package:peace_radio/feature/course/features/course/view/course_screen.dart';
import 'package:peace_radio/feature/course/features/dashboard/view/dashboard_screen.dart';
import 'package:peace_radio/feature/course/features/exclusive_course/view/exclusive_course_screen.dart';
import 'package:peace_radio/feature/course/features/landing/view/on_boarding_screen.dart';
import 'package:peace_radio/feature/course/features/landing/view/splash_screen.dart';
import 'package:peace_radio/feature/course/features/my_course/view/my_course_screen.dart';
import 'package:peace_radio/feature/course/features/paid_course/view/paid_course_screen.dart';
import 'package:peace_radio/feature/course/features/playlist/view/class_playlist_screen.dart';
import 'package:peace_radio/feature/course/features/profile/view/achievement_screen.dart';
import 'package:peace_radio/feature/course/features/profile/view/certification_screen.dart';
import 'package:peace_radio/feature/course/features/profile/view/edi_profile_screen.dart';
import 'package:peace_radio/feature/course/features/profile/view/family_profile_screen.dart';
import 'package:peace_radio/feature/course/features/profile/view/feedback_screen.dart';
import 'package:peace_radio/feature/course/features/profile/view/font_size_setting_screen.dart';
import 'package:peace_radio/feature/course/features/profile/view/grade_screen.dart';
import 'package:peace_radio/feature/course/features/profile/view/profile_screen.dart';
import 'package:peace_radio/feature/course/features/search/view/search_screen.dart';
import 'package:peace_radio/feature/course/features/support/view/faculties_screen.dart';
import 'package:peace_radio/feature/course/features/support/view/chat_screen.dart';
import 'package:peace_radio/feature/course/features/support/view/faq_screen.dart';
import 'package:peace_radio/feature/course/features/support/view/testimonial_screen.dart';
import 'package:peace_radio/feature/course/features/support/view/tutorial_screen.dart';

class AppRoutes {
  static const String splash = '/';
  static const String onBoarding = '/on-boarding-screen';
  static const String login = '/login-screen';
  static const String otpScreen = '/otp-screen';
  static const String dashboard = '/dashboard';

  static final List<GetPage> appPages = [
    GetPage(name: splash, page: () => const SplashScreen()),
    GetPage(name: onBoarding, page: () => const OnBoardingScreen()),
    GetPage(name: login, page: () => const LoginScreen()),
    GetPage(
      name: otpScreen,
      page: () {
        final arg = Get.arguments as Map;
        return OtpVerificationScreen(
          phoneNumber: arg['number'],
          countryCode: arg['country_code'],
        );
      },
    ),
    GetPage(
      name: UserNewProfileScreen.route,
      page: () {
        final args = Get.arguments as Map;
        return UserNewProfileScreen(
          number: args['number'],
          countryCode: args['country_code'],
        );
      },
    ),
    GetPage(name: dashboard, page: () => const DashboardScreen()),
    GetPage(name: SearchScreen.route, page: () => const SearchScreen()),
    GetPage(name: ProfileScreen.route, page: () => const ProfileScreen()),
    GetPage(name: MyCourseScreen.route, page: () => const MyCourseScreen()),
    GetPage(
      name: ExclusiveCourseScreen.route,
      page: () => const ExclusiveCourseScreen(),
    ),
    GetPage(name: PaidCourseScreen.route, page: () => const PaidCourseScreen()),
    GetPage(
      name: CourseScreen.route,
      page: () {
        final args = Get.arguments as Map;
        return CourseScreen(courseId: args['course_id']);
      },
    ),
    GetPage(name: FaqScreen.route, page: () => const FaqScreen()),
    GetPage(
      name: CertificationScreen.route,
      page: () => const CertificationScreen(),
    ),
    GetPage(name: GradeScreen.route, page: () => const GradeScreen()),
    GetPage(
      name: FamilyProfileScreen.route,
      page: () => const FamilyProfileScreen(),
    ),
    GetPage(name: FeedbackScreen.route, page: () => const FeedbackScreen()),
    GetPage(
      name: EditProfileScreen.route,
      page: () => const EditProfileScreen(),
    ),
    GetPage(name: TutorialScreen.route, page: () => const TutorialScreen()),
    GetPage(
      name: TestimonialScreen.route,
      page: () => const TestimonialScreen(),
    ),
    GetPage(
      name: ClassPlaylistScreen.route,
      page: () {
        final data = Get.arguments as Map;
        return ClassPlaylistScreen(moduleId: data['module_id']);
      },
    ),
    GetPage(name: ChatScreen.route, page: () => const ChatScreen()),
    GetPage(
      name: AchievementScreen.route,
      page: () => const AchievementScreen(),
    ),
    GetPage(name: FacultiesScreen.route, page: () => const FacultiesScreen()),
    GetPage(name: '/not-found', page: () => const ErrorPage()),
    GetPage(
      name: FontSizeSettingsScreen.route,
      page: () => const FontSizeSettingsScreen(),
    ),
  ];
}

class ErrorPage extends StatelessWidget {
  const ErrorPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text('Page Not Found!....'),
            TextButton(
              onPressed: () {
                Get.offAllNamed(AppRoutes.login);
              },
              child: const Text('Back to Login'),
            ),
          ],
        ),
      ),
    );
  }
}
