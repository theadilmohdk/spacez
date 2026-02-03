import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:peace_radio/feature/course/core/theme/app_color.dart';
import 'package:peace_radio/feature/course/core/widget/error_widget.dart';
import 'package:peace_radio/feature/course/core/widget/loader.dart';
import 'package:peace_radio/feature/course/features/course/view/certificate_display_screen.dart';
import 'package:peace_radio/feature/course/features/profile/viewmodel/certificate_provider.dart';
import 'package:peace_radio/feature/course/utils/constant/app_strings.dart';
import 'package:peace_radio/feature/course/utils/helper/date_formater.dart';

class CertificateTabView extends ConsumerStatefulWidget {
  final String type;

  const CertificateTabView({super.key, required this.type});

  @override
  ConsumerState<CertificateTabView> createState() => _CertificateTabViewState();
}

class _CertificateTabViewState extends ConsumerState<CertificateTabView> {

  final ScrollController scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    scrollController.addListener(_scrollListener);
    Future.microtask(
          () => ref.read(certificateNotifierProvider(widget.type).notifier).fetchCertificates(),
    );
  }

  void _scrollListener() {
    if (scrollController.position.pixels == scrollController.position.maxScrollExtent) {
      ref.read(certificateNotifierProvider(widget.type).notifier).fetchCertificates();
    }
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(certificateNotifierProvider(widget.type));
    if(state.isLoading && state.certificate.isEmpty){
      return const Loader();
    } else if (state.isError){
      return ListView(
        physics: const AlwaysScrollableScrollPhysics(),
        children: [
          SizedBox(height: MediaQuery.of(context).size.height*0.1),
           MyErrorWidget(height: 250,error: AppStrings.defaultErrorMessage, onRetry: (){
            ref.read(certificateNotifierProvider(widget.type).notifier).fetchCertificates();
          },)
        ],
      );
    } else if(state.certificate.isEmpty){
      return const Center(child: Text('No Certificates'));
    } else {
      return SafeArea(
        child: ListView.separated(
          shrinkWrap: true,
          padding: const EdgeInsets.symmetric(horizontal: 12,vertical: 5),
          itemCount: state.certificate.length,
          itemBuilder: (context, index) {
            final certificate = state.certificate[index];
            return Card(
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Row(
                  children: [
                    Icon(Icons.military_tech_outlined,size: 35,color: getIconColor(certificate.certificateType??'-'),),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            certificate.courseName ?? '',
                            style: TextTheme.of(context).titleMedium,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                          Text('Completed : ${defaultDateFormat(certificate.courseCompletedAt?? DateTime.now())}',overflow: TextOverflow.ellipsis,)
                        ],
                      ),
                    ),
                    const SizedBox(width: 5),
                    MaterialButton(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8)
                      ),
                      onPressed: () {
                        Navigator.push(
                            context, MaterialPageRoute(
                            builder: (_) => CertificateDisplayScreen(courseId: certificate.id ?? 1),
                          )
                        );
                      },
                      color: AppColors.primary,
                      textColor: AppColors.onPrimary,
                      child: const Text('Certificate'),
                    )
                  ],
                ),
              ),
            );
          },
          separatorBuilder: (context, index) => const SizedBox(height: 10),
        ),
      );
    }
  }

  @override
  void dispose() {
    scrollController.dispose();
    super.dispose();
  }

  Color getIconColor(String status){
    switch (status){
      case 'SILVER':
        return const Color(0xffC0C0C0);
      case 'GOLD':
        return const Color(0xffFFD700);
      default:
        return Colors.black;
    }
  }
}
