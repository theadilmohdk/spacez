import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:get/get.dart';

import 'package:peace_radio/feature/course/config/local_database/local_pref.dart';
import 'package:peace_radio/feature/course/core/provider/course_helper.dart';
import 'package:peace_radio/feature/course/core/provider/user_profile_provider.dart';
import 'package:peace_radio/feature/course/core/routes/app_routes.dart';
import 'package:peace_radio/feature/course/core/service/url_launcher_service.dart';
import 'package:peace_radio/feature/course/core/theme/app_color.dart';
import 'package:peace_radio/feature/course/core/widget/app_app_bar.dart';
import 'package:peace_radio/feature/course/core/widget/my_button.dart';
import 'package:peace_radio/feature/course/features/auth/viewmodel/auth_provider.dart';
import 'package:peace_radio/feature/course/features/auth/viewmodel/auth_state.dart';
import 'package:peace_radio/feature/course/features/profile/view/achievement_screen.dart';
import 'package:peace_radio/feature/course/features/profile/view/edi_profile_screen.dart';
import 'package:peace_radio/feature/course/features/profile/view/family_profile_screen.dart';
import 'package:peace_radio/feature/course/features/profile/view/font_size_setting_screen.dart';
import 'package:peace_radio/feature/course/features/profile/view/grade_screen.dart';
import 'package:peace_radio/feature/course/features/profile/viewmodel/system_data.dart';
import 'package:peace_radio/feature/course/features/profile/widget/profile_view_card.dart';
import 'package:peace_radio/feature/course/features/profile/widget/shimmer.dart';
import 'package:peace_radio/feature/course/features/support/view/privacy_policy_screen.dart';
import 'package:peace_radio/feature/course/utils/constant/app_strings.dart';

import '../viewmodel/profile_provider.dart';

class ProfileScreen extends ConsumerWidget {
  const ProfileScreen({super.key});

  static const String route = '/profile-screen';

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final profile = ref.watch(userProfileProvider);

    ref.listen(authNotifierProvider, (_, next) async {
      if (next is UnAuthenticated) {
        await LocalPref.clearAuthToken();
        Get.offAllNamed(AppRoutes.login);
      }
    });

    return Scaffold(
      body: Column(
        children: [
          const AppAppBar(title: 'My Profile'),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(12.0),
              child: Column(
                spacing: 10,
                children: [
                  profile.when(
                    data:
                        (data) => Center(
                          child: Column(
                            spacing: 10,
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              const SizedBox(height: 5),
                              CircleAvatar(
                                radius: 50,
                                backgroundImage: NetworkImage(
                                  data.photoUrl != false
                                      ? data.photoUrl
                                      : 'https://img.freepik.com/free-vector/blue-circle-with-white-user_78370-4707.jpg',
                                ),
                              ),
                              Text(
                                '${data.name}',
                                style: const TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              InkWell(
                                onTap:
                                    () => Get.toNamed(EditProfileScreen.route),
                                child: RichText(
                                  text: const TextSpan(
                                    text: 'Edit Profile  ',
                                    style: TextStyle(
                                      color: AppColors.primaryTextColor,
                                    ),
                                    children: [
                                      WidgetSpan(
                                        child: Icon(Icons.edit, size: 16),
                                      ),
                                    ],
                                  ),
                                  textAlign: TextAlign.center,
                                ),
                              ),
                            ],
                          ),
                        ),
                    error: (error, stackTrace) => const SizedBox.shrink(),
                    loading: () => const ProfileShimmer(),
                  ),
                  const SizedBox(height: 10),
                  Consumer(
                    builder: (_, ref, _) {
                      final myPoint = ref.watch(myPointProvider);
                      return ProfileViewCard(
                        rank: "${myPoint.value?.rank}",
                        isAchievement: myPoint.hasValue,
                        prefixIcon: Icons.military_tech_rounded,
                        title: 'Achievements',
                        onTap: () {
                          Get.toNamed(AchievementScreen.route);
                        },
                      );
                    },
                  ),
                  // Add this after the Privacy Policy card
                  ProfileViewCard(
                    prefixIcon: Icons.text_fields,
                    title: 'Font Size',
                    onTap: () {
                      Get.toNamed(FontSizeSettingsScreen.route);
                    },
                  ),
                  ProfileViewCard(
                    prefixIcon: Icons.grade,
                    title: 'Grades',
                    onTap: () {
                      Get.toNamed(GradeScreen.route);
                    },
                  ),
                  ProfileViewCard(
                    prefixIcon: Icons.family_restroom_outlined,
                    title: 'Family',
                    onTap: () {
                      Get.toNamed(FamilyProfileScreen.route);
                    },
                  ),
                  Consumer(
                    builder: (context, ref, child) {
                      final privacy = ref.watch(
                        courseHelperProvider(AppStrings.privacyPolicyKey),
                      );
                      return ProfileViewCard(
                        prefixIcon: Icons.lock_outline,
                        title: 'Privacy Policy',
                        onTap: () {
                          privacy.whenData((value) async {
                            Get.to(
                              () => PrivacyPolicyScreen(html: value['html']),
                            );
                          });
                        },
                      );
                    },
                  ),
                  // ProfileViewCard(
                  //   prefixIcon: Icons.thumb_up_alt_outlined,
                  //   title: 'Feedback',
                  //   onTap: () {
                  //     Get.toNamed(FeedbackScreen.route);
                  //   },
                  // ),
                  Consumer(
                    builder: (context, ref, child) {
                      final privacy = ref.watch(systemDataProvider);
                      return ProfileViewCard(
                        prefixIcon: Icons.favorite_border,
                        title: 'Rate Us',
                        onTap: () {
                          privacy.whenData((value) async {
                            final link = value.firstWhere(
                              (element) =>
                                  element['title'] == AppStrings.rateUsKey,
                            );
                            await UrlLauncherService.launchURL(link['link']);
                          });
                        },
                      );
                    },
                  ),
                  const SizedBox(height: 20),
                  MyButton(
                    onTap: () {
                      exitDialog(context, ref);
                    },
                    label: 'Logout',
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Future<dynamic> exitDialog(BuildContext context, WidgetRef ref) {
    return showDialog(
      context: context,
      builder:
          (context) => AlertDialog.adaptive(
            insetPadding: const EdgeInsets.all(12),
            title: const Text('Logout'),
            backgroundColor: Colors.white,
            content: const Text('Are you sure you want to logout'),
            actions: [
              TextButton(
                onPressed: () async {
                  Navigator.pop(context);
                  // await ref
                  //     .read(notificationStateProvider.notifier)
                  //     .cancelAllNotifications();
                  await ref.read(authNotifierProvider.notifier).logoutUser();
                },
                child: const Text('Yes'),
              ),
              TextButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                child: const Text('No'),
              ),
            ],
          ),
    );
  }
}
