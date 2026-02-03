import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:get/get.dart';

import 'package:peace_radio/feature/course/core/service/url_launcher_service.dart';
import 'package:peace_radio/feature/course/core/widget/app_app_bar.dart';
import 'package:peace_radio/feature/course/core/widget/loader.dart';
import 'package:peace_radio/feature/course/features/profile/viewmodel/system_data.dart';
import 'package:peace_radio/feature/course/features/support/view/faculties_screen.dart';
import 'package:peace_radio/feature/course/features/support/view/study_planner_screen.dart';
import 'package:peace_radio/feature/course/features/support/view/faq_screen.dart';
import 'package:peace_radio/feature/course/features/support/view/testimonial_screen.dart';
import 'package:peace_radio/feature/course/features/support/view/tutorial_screen.dart';
import 'package:peace_radio/feature/course/features/support/viewmodel/study_planner.dart';
import 'package:peace_radio/feature/course/features/support/viewmodel/support_provider.dart';
import 'package:peace_radio/feature/course/features/support/widget/support_view_card.dart';
import 'package:peace_radio/feature/course/features/support/widget/whatsapp_helpline.dart';
import 'package:peace_radio/feature/course/utils/constant/app_strings.dart';
import 'package:peace_radio/feature/course/utils/constant/assets.dart';

class SupportScreen extends StatelessWidget {
  const SupportScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          const AppAppBar(title: 'Support'),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(12.0),
              child: Column(
                spacing: 10,
                children: [
                  Consumer(
                    builder: (context, ref, child) {
                      final types = ref.watch(getStudyPlannerTypeProvider);
                      return types.when(
                        data: (data) {
                          if (data.isNotEmpty) {
                            return SupportViewCard(
                              title: 'Study Planner',
                              onTap: () {
                                Get.to(() => StudyPlannerScreen(type: data));
                              },
                              prefixIcon: Icons.alarm,
                            );
                          } else {
                            return const SizedBox.shrink();
                          }
                        },
                        error: (error, stackTrace) => const SizedBox.shrink(),
                        loading: () => const SizedBox.shrink(),
                      );
                    },
                  ),
                  SupportViewCard(
                    title: 'FAQ',
                    onTap: () {
                      Get.toNamed(FaqScreen.route);
                    },
                    prefixIcon: Icons.face,
                  ),
                  SupportViewCard(
                    title: 'Tutorials',
                    onTap: () {
                      Get.toNamed(TutorialScreen.route);
                    },
                    prefixIcon: Icons.airplay,
                  ),
                  SupportViewCard(
                    title: 'Community Stories',
                    onTap: () {
                      Get.toNamed(TestimonialScreen.route);
                    },
                    prefixIcon: Icons.connect_without_contact_outlined,
                  ),
                  SupportViewCard(
                    title: 'Our Faculties',
                    onTap: () {
                      Get.toNamed(FacultiesScreen.route);
                    },
                    prefixIcon: Icons.person_pin_outlined,
                  ),
                  Consumer(
                    builder: (context, ref, child) {
                      final privacy = ref.watch(systemDataProvider);
                      return SupportViewCard(
                        title: 'Donation',
                        onTap: () {
                          privacy.whenData((value) async {
                            final link = value.firstWhere(
                              (element) => element['title'] == AppStrings.donationKey,
                            );
                            await UrlLauncherService.launchURL(link['link']);
                          });
                        },
                        prefixIcon: Icons.volunteer_activism_outlined,
                      );
                    },
                  ),
                  Card(
                    elevation: 8,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: ListTile(
                      onTap: () {
                        showModalBottomSheet(
                          context: context,
                          builder: (context) {
                            return const WhatsappHelplineWidget();
                          },
                        );
                      },
                      leading: Image.asset(
                        AppAssets.whatsappIcon,
                        height: 24,
                        width: 24,
                        fit: BoxFit.cover,
                      ),
                      title: const Text('Helpline'),
                      trailing: const Icon(Icons.chevron_right),
                    ),
                  ),
                  const SizedBox(height: 30),
                  Text('Connect with us', style: TextTheme.of(context).titleMedium),
                  Consumer(
                    builder: (context, ref, child) {
                      final contact = ref.watch(facebookProvider);
                      return contact.when(
                        data: (data) {
                          return SingleChildScrollView(
                            scrollDirection: Axis.horizontal,
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: List.generate(data.length, (i) {
                                return Padding(
                                  padding: const EdgeInsets.only(right: 13.0),
                                  child: InkWell(
                                    onTap: () {
                                      contact.whenData((value) {
                                        UrlLauncherService.launchURL(
                                          data[i].link ??
                                              "https://www.facebook.com/Radioforpeace",
                                        );
                                      });
                                    },
                                    child:
                                        data[i].fileUrl != false &&
                                                data[i].fileUrl != null
                                            ? Image.network(
                                              data[i].fileUrl ?? '',
                                              height: 40,
                                              width: 40,
                                              fit: BoxFit.cover,
                                            )
                                            : null,
                                  ),
                                );
                              }),
                            ),
                          );
                        },
                        error: (error, stackTrace) => const SizedBox.shrink(),
                        loading: () => const Loader(),
                      );
                    },
                  ),
                  const SizedBox(height: 10),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
