import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:peace_radio/feature/course/core/provider/course_type_provider.dart';
import 'package:peace_radio/feature/course/core/theme/app_color.dart';
import 'package:peace_radio/feature/course/features/profile/widget/certificate_tab_view.dart';

class CertificationScreen extends ConsumerWidget {
  const CertificationScreen({super.key});

  static const String route = '/certification-screen';

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final type = ref.watch(courseTypeProvider);

    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA),
      appBar: AppBar(
        elevation: 0,
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
        centerTitle: true,
        title: const Text(
          'My Certificates',
          style: TextStyle(
            color: Colors.white,
            fontSize: 20,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      body: type.when(
        data: (data) {
          if (data.isEmpty) {
            return _buildEmptyState();
          }

          return Column(
            children: [
              // Header section
              Container(
                width: double.maxFinite,
                decoration: BoxDecoration(
                  borderRadius: const BorderRadius.vertical(
                      bottom: Radius.circular(25)
                  ),
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      AppColors.primary,
                      AppColors.primary.withValues(alpha: 0.8),
                    ],
                  ),
                ),
                child: const Padding(
                  padding: EdgeInsets.fromLTRB(20, 0, 20, 30),
                  child: Column(
                    children: [
                      Text(
                        'View and download your earned certificates and achievements',
                        style: TextStyle(
                          color: Colors.white70,
                          fontSize: 14,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
                ),
              ),

              // Content section with tabs
              Expanded(
                child: Container(
                  decoration: const BoxDecoration(
                    color: Color(0xFFF8F9FA),
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(25),
                      topRight: Radius.circular(25),
                    ),
                  ),
                  child: DefaultTabController(
                    length: data.length,
                    child: Column(
                      children: [
                        // Custom Tab Bar
                        Container(
                          margin: const EdgeInsets.fromLTRB(20, 20, 20, 0),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(16),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.grey.withValues(alpha: 0.08),
                                blurRadius: 12,
                                offset: const Offset(0, 4),
                              ),
                            ],
                          ),
                          child: TabBar(
                            isScrollable: data.length > 2,
                            tabAlignment: data.length > 2 ? TabAlignment.start : TabAlignment.fill,
                            indicator: BoxDecoration(
                              color: AppColors.primary,
                              borderRadius: BorderRadius.circular(12),
                            ),
                            indicatorSize: TabBarIndicatorSize.tab,
                            indicatorPadding: const EdgeInsets.all(4),
                            dividerColor: Colors.transparent,
                            labelColor: Colors.white,
                            unselectedLabelColor: Colors.grey[600],
                            labelStyle: const TextStyle(
                              fontWeight: FontWeight.w600,
                              fontSize: 14,
                            ),
                            unselectedLabelStyle: const TextStyle(
                              fontWeight: FontWeight.w500,
                              fontSize: 14,
                            ),
                            tabs: List.generate(
                              data.length,
                                  (index) => Tab(
                                height: 60,
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Container(
                                      width: 24,
                                      height: 24,
                                      decoration: BoxDecoration(
                                        color: Colors.white.withValues(alpha: 0.2),
                                        borderRadius: BorderRadius.circular(6),
                                      ),
                                      child: ClipRRect(
                                        borderRadius: BorderRadius.circular(6),
                                        child: CachedNetworkImage(
                                          imageUrl: data[index].logoUrl ?? '',
                                          width: 24,
                                          height: 24,
                                          fit: BoxFit.cover,
                                          placeholder: (context, url) => Container(
                                            color: Colors.grey[200],
                                          ),
                                          errorWidget: (context, url, error) => Icon(
                                            Icons.school,
                                            size: 16,
                                            color: Colors.grey[400],
                                          ),
                                        ),
                                      ),
                                    ),
                                    const SizedBox(width: 8),
                                    Flexible(
                                      child: Text(
                                        data[index].name ?? '',
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ),

                        // Tab Content
                        Expanded(
                          child: TabBarView(
                            children: List.generate(
                              data.length,
                                  (index) => CertificateTabView(type: data[index].value ?? ''),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          );
        },
        error: (error, stackTrace) => _buildErrorState(error.toString()),
        loading: () => _buildLoadingState(),
      ),
    );
  }

  Widget _buildLoadingState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 80,
            height: 80,
            decoration: BoxDecoration(
              color: AppColors.primary.withValues(alpha: 0.1),
              shape: BoxShape.circle,
            ),
            child: const Center(
              child: SizedBox(
                width: 40,
                height: 40,
                child: CircularProgressIndicator(
                  strokeWidth: 3,
                  valueColor: AlwaysStoppedAnimation<Color>(AppColors.primary),
                ),
              ),
            ),
          ),
          const SizedBox(height: 24),
          Text(
            'Loading certificates...',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w500,
              color: Colors.grey[600],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildErrorState(String error) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(40),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 120,
              height: 120,
              decoration: BoxDecoration(
                color: Colors.red[50],
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.error_outline,
                size: 60,
                color: Colors.red[400],
              ),
            ),
            const SizedBox(height: 24),
            const Text(
              'Unable to Load Certificates',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w600,
                color: Colors.black87,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'There was an issue loading your certificates. Please try again.',
              style: TextStyle(
                fontSize: 14,
                color: Colors.grey[600],
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(40),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 120,
              height: 120,
              decoration: BoxDecoration(
                color: AppColors.primary.withValues(alpha: 0.1),
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.school_outlined,
                size: 60,
                color: AppColors.primary,
              ),
            ),
            const SizedBox(height: 24),
            const Text(
              'No Course Categories',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w600,
                color: Colors.black87,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Complete courses to earn certificates and track your achievements.',
              style: TextStyle(
                fontSize: 14,
                color: Colors.grey[600],
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}



// import 'package:cached_network_image/cached_network_image.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:peace_radio/feature/course/core/provider/course_type_provider.dart';
// import 'package:peace_radio/feature/course/core/theme/app_color.dart';
// import 'package:peace_radio/feature/course/core/widget/loader.dart';
// import 'package:peace_radio/feature/course/features/profile/widget/certificate_tab_view.dart';
//
// class CertificationScreen extends ConsumerWidget {
//   const CertificationScreen({super.key});
//
//   static const String route = '/certification-screen';
//
//   @override
//   Widget build(BuildContext context, WidgetRef ref) {
//     final type = ref.watch(courseTypeProvider);
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text("My Certificates"),
//       ),
//       body: type.when(
//         data: (data) {
//           return DefaultTabController(
//             length: data.length,
//             child: CustomScrollView(
//               slivers: [
//                 SliverAppBar(
//                   automaticallyImplyLeading: false,
//                   floating: true,
//                   flexibleSpace: TabBar(
//                     isScrollable: true,
//                     tabAlignment: TabAlignment.start,
//                     indicatorSize: TabBarIndicatorSize.tab,
//                     indicatorColor: AppColors.primary,
//                     indicatorWeight: 2,
//                     dividerColor: Colors.transparent,
//                     labelColor: AppColors.primary,
//                     unselectedLabelColor: AppColors.secondaryGrey,
//                     labelStyle: const TextStyle(
//                       fontWeight: FontWeight.w600,
//                       fontSize: 15,
//                     ),
//                     unselectedLabelStyle: const TextStyle(
//                       fontWeight: FontWeight.w500,
//                       fontSize: 14,
//                     ),
//                     tabs: List.generate(
//                       data.length,
//                       (index) => Tab(
//                         text: data[index].name ?? '',
//                         icon: CachedNetworkImage(
//                           imageUrl: data[index].logoUrl ?? '',
//                           height: 20,
//                           width: 20,
//                         ),
//                       ),
//                     ),
//                   ),
//                 ),
//                 SliverFillRemaining(
//                   child: TabBarView(
//                     children: List.generate(
//                       data.length,
//                       (index) => CertificateTabView(type: data[index].value ?? ''),
//                     ),
//                   ),
//                 ),
//               ],
//             ),
//           );
//         },
//         error: (error, stackTrace) => Center(child: Text(error.toString())),
//         loading: () => const Loader(),
//       ),
//     );
//   }
// }
