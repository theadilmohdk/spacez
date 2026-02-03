import 'package:flutter/material.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:get/get.dart';

import 'package:peace_radio/feature/course/config/local_database/local_pref.dart';
import 'package:peace_radio/feature/course/core/routes/app_routes.dart';
import 'package:peace_radio/feature/course/core/theme/app_color.dart';
import 'package:peace_radio/feature/course/core/widget/my_button.dart';
import 'package:peace_radio/feature/course/features/landing/provider/landing_provider.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:peace_radio/feature/course/utils/constant/assets.dart';


class OnBoardingScreen extends ConsumerStatefulWidget {
  const OnBoardingScreen({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() =>
      _OnBoardingScreenState();
}

class _OnBoardingScreenState extends ConsumerState<OnBoardingScreen> {
  final PageController pageController = PageController();
  int pageIndex = 0;

  @override
  Widget build(BuildContext context) {
    final provider = ref.watch(landingProvider);
    return Scaffold(
      backgroundColor: Colors.white,
      body: provider.when(
        data: (data) {
          return Column(
            children: [
              SizedBox(
                height: MediaQuery.sizeOf(context).height * 0.85,
                width: MediaQuery.sizeOf(context).width,
                child: PageView.builder(
                  onPageChanged: (value) {
                    setState(() => pageIndex = value);
                  },
                  physics: const ClampingScrollPhysics(),
                  controller: pageController,
                  itemCount: data.length,
                  itemBuilder: (context, index) {
                    return Stack(
                      children: [
                        Column(
                          children: [
                            Expanded(
                              child: CachedNetworkImage(
                                width: double.maxFinite,
                                fit: BoxFit.cover,
                                imageUrl: data[index].fileUrl ?? '',
                                placeholder:
                                    (context, url) => Image.asset(
                                      AppAssets.onBoarding1,
                                      fit: BoxFit.cover,
                                      width: double.maxFinite,
                                      height:
                                          MediaQuery.sizeOf(context).height / 2,
                                    ),
                                errorWidget:
                                    (context, url, error) => Image.asset(
                                      AppAssets.onBoarding1,
                                      fit: BoxFit.cover,
                                      width: double.maxFinite,
                                      height:
                                          MediaQuery.sizeOf(context).height / 2,
                                    ),
                              ),
                            ),
                            const SizedBox(height: 10),
                            Text(
                              data[index].title ?? 'data',
                              textAlign: TextAlign.center,
                              style: const TextStyle(
                                fontWeight: FontWeight.w700,
                                color: Color(0XFF000000),
                                fontSize: 20,
                              ),
                            ),
                            SizedBox(
                              height: 200,
                              child: SingleChildScrollView(
                                padding: const EdgeInsets.symmetric(horizontal: 10.0),
                                child: Html(
                                  data: data[index].html ?? '',
                                  style: {
                                    "body": Style(
                                      fontSize: FontSize(15),
                                      color: const Color(0XFF000000),
                                      textAlign: TextAlign.center,
                                    ),
                                  },
                                ),
                              ),
                            ),
                          ],
                        ),
                        pageIndex != data.length - 1
                            ? Positioned(
                              top: 70,
                              right: 30,
                              child: InkWell(
                                onTap: () {
                                  pageController.animateToPage(
                                    data.length - 1,
                                    duration: const Duration(milliseconds: 400),
                                    curve: Easing.legacy,
                                  );
                                },
                                child: const Text(
                                  'Skip',
                                  style: TextStyle(
                                    color: AppColors.secondaryAccent,
                                    fontSize: 20,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            )
                            : const SizedBox(),
                      ],
                    );
                  },
                ),
              ),

              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 25.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: List.generate(data.length, (index) {
                        return AnimatedContainer(
                          duration: const Duration(milliseconds: 300),
                          height: 7,
                          width: index == pageIndex ? 40 : 10,
                          margin: const EdgeInsets.symmetric(
                            horizontal: 5,
                            vertical: 30,
                          ),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(5),
                            color:
                                index == pageIndex
                                    ? AppColors.primary
                                    : AppColors.disabledTextColor,
                          ),
                        );
                      }),
                    ),
                    MyButton(
                      width: 150,
                      onTap: () {
                        LocalPref.setFirstOpen(true);
                        if (pageIndex == data.length - 1) {
                          Get.offAllNamed(AppRoutes.login);
                        } else {
                          pageController.animateToPage(
                            pageIndex + 1,
                            duration: const Duration(milliseconds: 400),
                            curve: Easing.legacy,
                          );
                        }
                      },
                      label:
                          pageIndex == data.length - 1 ? 'Get Started' : 'Next',
                    ),
                  ],
                ),
              ),
            ],
          );
        },
        error: (error, stackTrace) => Center(child: Text(error.toString())),
        loading: () => const SizedBox(),
      ),
    );
  }

  @override
  void dispose() {
    pageController.dispose();
    super.dispose();
  }
}
