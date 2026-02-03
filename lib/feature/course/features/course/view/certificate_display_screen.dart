import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:peace_radio/feature/course/core/widget/error_widget.dart';
import 'package:peace_radio/feature/course/core/widget/loader.dart';
import 'package:peace_radio/feature/course/core/widget/my_button.dart';
import 'package:peace_radio/feature/course/features/course/viewmodel/course_provider.dart';
import 'package:peace_radio/feature/course/utils/helper/download_bottom_sheet.dart';
import 'package:peace_radio/feature/course/utils/helper/share_content.dart';


class CertificateDisplayScreen extends ConsumerWidget {
  final int courseId;

  const CertificateDisplayScreen({super.key, required this.courseId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final provider = ref.watch(fetchMyCourseCertificateProvider(courseId));
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        elevation: 0,
        foregroundColor: Colors.white,
        actions: [
          provider.value != null
              ? IconButton(
                icon: Icon(Icons.adaptive.share),
                onPressed: () {
                  shareCertificate(provider.value?? '');
                  // shareRadio(title: 'Course Certificate', description: 'Download your certificate',link: provider.value);
                },
              )
              : Icon(Icons.adaptive.share),
          const SizedBox(width: 10),
        ],
      ),
      body: SafeArea(
        child: provider.when(
          data: (data) {
            return Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const SizedBox(width: double.maxFinite,),
                Image(
                  image: NetworkImage(data),
                  fit: BoxFit.contain,
                ),
                const SizedBox(height: 20),
                MyButton(
                  width: 250,
                  onTap: ()  {
                    showModalBottomSheet(
                      context: context,
                      isScrollControlled: true,
                      backgroundColor: Colors.white,
                      shape: const RoundedRectangleBorder(
                        borderRadius: BorderRadius.vertical(
                          top: Radius.circular(20),
                        ),
                      ),
                      builder:
                          (context) => DownloadBottomSheet(
                            url: data,
                            fileName: 'course certificate $courseId.png'
                          ),
                    );
                  },
                  label: 'Download',
                )
              ],
            );
          },
          error: (error, stackTrace) =>  MyErrorWidget(height: 250,error: error.toString(),),
          loading: () => const Loader(),
        ),
      ),
    );
  }
}
