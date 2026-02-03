import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:peace_radio/feature/course/core/widget/error_widget.dart';
import 'package:peace_radio/feature/course/core/widget/my_carousel_slider.dart';
import 'package:peace_radio/feature/course/features/auth/viewmodel/auth_provider.dart';


class LoginSlider extends StatelessWidget {
  const LoginSlider({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer(
      builder: (context, ref, child) {
        final sliders = ref.watch(loginSliderProvider);
        return sliders.when(
          data: (data) {
            return MyCarouselSlider(
              images: data,
              // height: MediaQuery.sizeOf(context).height * 0.2,
            );
          },
          error:
              (error, stackTrace) => MyErrorWidget(
                height: 100,
                error: error.toString(),
              ),
          loading: () => const SizedBox(),
        );
      },
    );
  }
}
