import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:get/get.dart';
import 'package:peace_radio/feature/course/core/provider/user_profile_provider.dart';
import 'package:peace_radio/feature/course/core/routes/app_routes.dart';
import 'package:peace_radio/feature/course/core/theme/app_color.dart';
import 'package:peace_radio/feature/course/features/course/repository/course_repository.dart';
import 'package:peace_radio/feature/course/features/home/viewmodel/home_provider.dart';
import 'package:peace_radio/feature/course/features/profile/view/grade_details_screen.dart';
import 'package:peace_radio/feature/course/features/profile/viewmodel/grade_provider.dart';
import 'package:peace_radio/feature/course/utils/helper/helper.dart';

class GradeScreen extends ConsumerStatefulWidget {
  const GradeScreen({super.key});

  static const String route = '/grade-screen';

  @override
  ConsumerState<GradeScreen> createState() => _GradeScreenState();
}

class _GradeScreenState extends ConsumerState<GradeScreen> {
  final ScrollController scrollController = ScrollController();
  final TextEditingController promoCon = TextEditingController();

  @override
  void initState() {
    scrollController.addListener(scrollListener);
    Future.microtask(() => fetchGrades());
    super.initState();
  }

  void scrollListener() {
    if (scrollController.position.pixels ==
        scrollController.position.maxScrollExtent) {
      fetchGrades();
    }
  }

  void fetchGrades() {
    ref.read(gradeNotifierProvider.notifier).fetchGrades();
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(gradeNotifierProvider);

    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA),
      appBar: AppBar(
        elevation: 0,
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
        centerTitle: true,
        title: const Text(
          'Academic Performance',
          style: TextStyle(
            color: Colors.white,
            fontSize: 20,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      body: Column(
        children: [
          // Header section with user info
          Container(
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
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 0, 20, 30),
              child: Column(
                children: [


                  // User Info Card
                  Consumer(
                    builder: (context, ref, child) {
                      final user = ref.watch(userProfileProvider);
                      if (user.value != null) {
                        return Container(
                          width: double.infinity,
                          padding: const EdgeInsets.all(20),
                          decoration: BoxDecoration(
                            color: Colors.white.withValues(alpha: 0.15),
                            borderRadius: BorderRadius.circular(16),
                            border: Border.all(
                              color: Colors.white.withValues(alpha: 0.2),
                              width: 1,
                            ),
                          ),
                          child: Row(
                            children: [
                              Container(
                                width: 50,
                                height: 50,
                                decoration: BoxDecoration(
                                  color: Colors.white.withValues(alpha: 0.2),
                                  borderRadius: BorderRadius.circular(12),
                                  image: user.value?.photoUrl !=null && user.value?.photoUrl!=false? DecorationImage(
                                    fit: BoxFit.cover,
                                      image: NetworkImage(user.value?.photoUrl??'')):null
                                ),
                                child: user.value?.photoUrl !=null && user.value?.photoUrl!=false?null:const Icon(
                                  Icons.school,
                                  color: Colors.white,
                                  size: 24,
                                ),
                              ),
                              const SizedBox(width: 16),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      user.value?.name ?? 'Student',
                                      style: const TextStyle(
                                        color: Colors.white,
                                        fontSize: 18,
                                        fontWeight: FontWeight.w700,
                                      ),
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      "Roll #${user.value?.rollNumber ?? 'N/A'}",
                                      style: const TextStyle(
                                        color: Colors.white70,
                                        fontSize: 14,
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        );
                      } else {
                        return const SizedBox.shrink();
                      }
                    },
                  ),
                  const SizedBox(height: 20),

                  const Text(
                    'Track your course grades and progress',
                    style: TextStyle(
                      color: Colors.white70,
                      fontSize: 14,
                    ),
                  ),
                ],
              ),
            ),
          ),

          // Content section
          Expanded(
            child: Container(
              decoration: const BoxDecoration(
                color: Color(0xFFF8F9FA),
              ),
              child: _buildBody(state),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBody(GradeState state) {
    if (state.isError) {
      return _buildErrorState();
    }

    if (state.grades.isEmpty && state.isLoading) {
      return _buildLoadingState();
    }

    if (state.grades.isEmpty && !state.isLoading) {
      return _buildEmptyState();
    }

    return RefreshIndicator(
      onRefresh: () async {
        fetchGrades();
      },
      color: AppColors.primary,
      child: ListView.builder(
        controller: scrollController,
        padding: const EdgeInsets.all(20),
        itemCount: state.grades.length,
        itemBuilder: (context, index) {
          final grade = state.grades[index];
          return _buildGradeCard(grade, index);
        },
      ),
    );
  }

  Widget _buildGradeCard(dynamic grade, int index) {
    final hasGrade = grade.grade != null;
    final isPassed = grade.grade != null && grade.grade != 'Failed';
    final canViewDetails = grade.isEnrolled == 1 && grade.grade != null;
    final isPaid = grade.groupType == 'paid';

    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withValues(alpha: 0.08),
            blurRadius: 15,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(20),
          onTap: () => _handleCardTap(grade, canViewDetails),
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Row(
              children: [
                // Course Image with Status Badge
                Stack(
                  children: [
                    Container(
                      width: 70,
                      height: 70,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(8),
                        color: AppColors.primary.withValues(alpha: 0.1),
                      ),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(8),
                        child: CachedNetworkImage(
                          imageUrl: grade.imageUrl ?? grade.logoImageUrl ?? '',
                          fit: BoxFit.contain,
                          placeholder: (context, url) => Container(
                            decoration: BoxDecoration(
                              color: AppColors.primary.withValues(alpha: 0.1),
                              borderRadius: BorderRadius.circular(16),
                            ),
                            child: const Icon(
                              Icons.book,
                              color: AppColors.primary,
                              size: 28,
                            ),
                          ),
                          errorWidget: (context, url, error) => Container(
                            decoration: BoxDecoration(
                              color: AppColors.primary.withValues(alpha: 0.1),
                              borderRadius: BorderRadius.circular(16),
                            ),
                            child: const Icon(
                              Icons.book,
                              color: AppColors.primary,
                              size: 28,
                            ),
                          ),
                        ),
                      ),
                    ),

                    // Status Badge
                    Positioned(
                      top: -5,
                      right: -5,
                      child: Container(
                        width: 24,
                        height: 24,
                        decoration: BoxDecoration(
                          color: hasGrade
                              ? (isPassed ? Colors.green : Colors.red)
                              : (isPaid ? Colors.orange : AppColors.primary),
                          shape: BoxShape.circle,
                          border: Border.all(color: Colors.white, width: 2),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withValues(alpha: 0.2),
                              blurRadius: 4,
                              offset: const Offset(0, 2),
                            ),
                          ],
                        ),
                        child: Icon(
                          hasGrade
                              ? (isPassed ? Icons.check : Icons.close)
                              : (isPaid ? Icons.lock : Icons.play_arrow),
                          color: Colors.white,
                          size: 12,
                        ),
                      ),
                    ),
                  ],
                ),

                const SizedBox(width: 20),

                // Course Info
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        grade.courseName ?? 'Course Name',
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                          color: Colors.black87,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 6),
                      Text(
                        grade.courseDescription ?? 'Course Description',
                        style: TextStyle(
                          fontSize: 13,
                          color: Colors.grey[600],
                          height: 1.3,
                        ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 12),

                      // Status Row
                      Row(
                        children: [
                          if (hasGrade) ...[
                            // Grade Display
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 10,
                                vertical: 4,
                              ),
                              decoration: BoxDecoration(
                                color: isPassed
                                    ? Colors.green.withValues(alpha: 0.1)
                                    : Colors.red.withValues(alpha: 0.1),
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Text(
                                grade.grade ?? '-',
                                style: TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w700,
                                  color: isPassed
                                      ? Colors.green[600]
                                      : Colors.red[600],
                                ),
                              ),
                            ),
                            const SizedBox(width: 8),
                            if (canViewDetails)
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 10,
                                  vertical: 4,
                                ),
                                decoration: BoxDecoration(
                                  color: AppColors.primary.withValues(alpha: 0.1),
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: const Text(
                                  'View Details',
                                  style: TextStyle(
                                    fontSize: 11,
                                    fontWeight: FontWeight.w600,
                                    color: AppColors.primary,
                                  ),
                                ),
                              ),
                          ] else ...[
                            // Enrollment Status
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 10,
                                vertical: 4,
                              ),
                              decoration: BoxDecoration(
                                color: isPaid
                                    ? Colors.orange.withValues(alpha: 0.1)
                                    : AppColors.primary.withValues(alpha: 0.1),
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Text(
                                isPaid ? 'Premium' : 'Free',
                                style: TextStyle(
                                  fontSize: 11,
                                  fontWeight: FontWeight.w600,
                                  color: isPaid
                                      ? Colors.orange[600]
                                      : AppColors.primary,
                                ),
                              ),
                            ),
                            const SizedBox(width: 8),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 10,
                                vertical: 4,
                              ),
                              decoration: BoxDecoration(
                                color: Colors.blue.withValues(alpha: 0.1),
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Text(
                                'Enroll Now',
                                style: TextStyle(
                                  fontSize: 11,
                                  fontWeight: FontWeight.w600,
                                  color: Colors.blue[600],
                                ),
                              ),
                            ),
                          ],
                        ],
                      ),
                    ],
                  ),
                ),

                // Arrow Icon
                Icon(
                  Icons.arrow_forward_ios,
                  color: Colors.grey[400],
                  size: 16,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildErrorState() {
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
              'Something went wrong',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w600,
                color: Colors.black87,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Failed to load grades. Please try again.',
              style: TextStyle(
                fontSize: 14,
                color: Colors.grey[600],
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 24),
            ElevatedButton.icon(
              onPressed: fetchGrades,
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primary,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              ),
              icon: const Icon(Icons.refresh, size: 20),
              label: const Text('Retry', style: TextStyle(fontWeight: FontWeight.w600)),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLoadingState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 60,
            height: 60,
            decoration: BoxDecoration(
              color: AppColors.primary.withValues(alpha: 0.1),
              shape: BoxShape.circle,
            ),
            child: const Center(
              child: SizedBox(
                width: 30,
                height: 30,
                child: CircularProgressIndicator(
                  strokeWidth: 3,
                  valueColor: AlwaysStoppedAnimation<Color>(AppColors.primary),
                ),
              ),
            ),
          ),
          const SizedBox(height: 24),
          Text(
            'Loading grades...',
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
                color: Colors.grey[100],
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.school_outlined,
                size: 60,
                color: Colors.grey[400],
              ),
            ),
            const SizedBox(height: 24),
            const Text(
              'No Grades Yet',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w600,
                color: Colors.black87,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Complete a course to see your grades here',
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

  void _handleCardTap(dynamic grade, bool canViewDetails) {
    if (canViewDetails) {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => GradeDetailsScreen(courseId: grade.id ?? 1),
        ),
      );
    } else if (grade.grade == null) {
      _handleEnrollment(grade);
    } else {
      Helper.showSheet(message: 'Please Complete This Course',icon: Icons.circle_notifications_outlined,color: Colors.orange);
    }
  }

  void _handleEnrollment(dynamic grade) async {
    if (grade.groupType == 'paid') {
      _showPromoCodeBottomSheet(grade);
    } else {
      final result = await ref.read(courseRepositoryProvider).enrollCourse(grade.id ?? 1);
      result.when(
        success: (data) {
          Get.offAllNamed(AppRoutes.dashboard);
        },
        failure: (error) => Helper.showSheet(
          message: error,
          failure: true
        ),
      );
    }
  }

  void _showPromoCodeBottomSheet(dynamic grade) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => Container(
        height: MediaQuery.of(context).size.height * 0.5,
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(25),
            topRight: Radius.circular(25),
          ),
        ),
        child: Padding(
          padding: EdgeInsets.only(
            left: 20,
            right: 20,
            top: 20,
            bottom: MediaQuery.of(context).viewInsets.bottom + 20,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Handle bar
              Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: Colors.grey[300],
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              const SizedBox(height: 30),

              // Icon
              Container(
                width: 80,
                height: 80,
                decoration: BoxDecoration(
                  color: AppColors.primary.withValues(alpha: 0.1),
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.local_offer,
                  color: AppColors.primary,
                  size: 40,
                ),
              ),
              const SizedBox(height: 20),

              // Title
              const Text(
                'Enter Promo Code',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.w700,
                  color: AppColors.primary,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'Get access to premium content with your promo code',
                style: TextStyle(
                  fontSize: 15,
                  color: Colors.grey[600],
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 30),

              // Promo code input
              Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: Colors.grey[300]!),
                  color: Colors.grey[50],
                ),
                child: TextField(
                  controller: promoCon,
                  style: const TextStyle(fontSize: 16),
                  decoration: InputDecoration(
                    hintText: 'Enter your promo code',
                    hintStyle: TextStyle(color: Colors.grey[500]),
                    prefixIcon: const Icon(Icons.local_offer, color: AppColors.primary),
                    border: InputBorder.none,
                    contentPadding: const EdgeInsets.all(20),
                  ),
                ),
              ),
              const SizedBox(height: 30),

              // Apply button
              SizedBox(
                width: double.infinity,
                child: Consumer(
                  builder: (_, ref, __) => ElevatedButton(
                    onPressed: () async {
                      FocusScope.of(context).unfocus();
                      final result = await ref
                          .read(courseRepositoryProvider)
                          .enrollPaidCoursePromo(grade.id ?? 0, promoCon.text.trim());

                      if (result?['amount'] == 0) {
                        Navigator.pop(context);
                        final status = await ref
                            .read(courseRepositoryProvider)
                            .enrollPaidCourse(grade.id ?? 0, promoCon.text.trim());

                        if (status) {
                          ref.invalidate(homeProvider);
                          Get.offAllNamed(AppRoutes.dashboard);
                        }
                      }
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primary,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 18),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                      elevation: 0,
                    ),
                    child: const Text(
                      'Apply Code',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    promoCon.dispose();
    scrollController.dispose();
    super.dispose();
  }
}

// import 'package:cached_network_image/cached_network_image.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:get/get.dart';
// import 'package:peace_radio/feature/course/core/provider/user_profile_provider.dart';
// import 'package:peace_radio/feature/course/core/routes/app_routes.dart';
// import 'package:peace_radio/feature/course/core/theme/app_color.dart';
// import 'package:peace_radio/feature/course/core/widget/error_widget.dart';
// import 'package:peace_radio/feature/course/core/widget/my_button.dart';
// import 'package:peace_radio/feature/course/features/course/repository/course_repository.dart';
// import 'package:peace_radio/feature/course/features/home/viewmodel/home_provider.dart';
// import 'package:peace_radio/feature/course/features/playlist/widget/shimmer.dart';
// import 'package:peace_radio/feature/course/features/profile/view/grade_details_screen.dart';
// import 'package:peace_radio/feature/course/features/profile/viewmodel/grade_provider.dart';
// import 'package:peace_radio/feature/course/utils/constant/default.dart';
// import 'package:peace_radio/feature/course/utils/helper/toaster.dart';
//
// class GradeScreen extends ConsumerStatefulWidget {
//   const GradeScreen({super.key});
//
//   static const String route = '/grade-screen';
//
//   @override
//   ConsumerState<GradeScreen> createState() => _GradeScreenState();
// }
//
// class _GradeScreenState extends ConsumerState<GradeScreen> {
//   final ScrollController scrollController = ScrollController();
//   final TextEditingController promoCon = TextEditingController();
//
//   @override
//   void initState() {
//     scrollController.addListener(scrollListener);
//     Future.microtask(() => fetchGrades());
//     super.initState();
//   }
//
//   void scrollListener() {
//     if (scrollController.position.pixels ==
//         scrollController.position.maxScrollExtent) {
//       fetchGrades();
//     }
//   }
//
//   void fetchGrades() {
//     ref.read(gradeNotifierProvider.notifier).fetchGrades();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     final state = ref.watch(gradeNotifierProvider);
//
//     return Scaffold(
//       appBar: AppBar(title: const Text('My Grades')),
//       body: _buildBody(state)
//     );
//   }
//
//   Widget _buildBody(GradeState state){
//     if(state.isError){
//       return ListView(
//         physics: const AlwaysScrollableScrollPhysics(),
//         children: [
//           const SizedBox(height: 80),
//           const MyErrorWidget(),
//         ],
//       );
//     }
//     if(state.grades.isEmpty && state.isLoading){
//       if(state.isLoading){
//         return const PlaylistTabViewShimmer();
//       }
//       if(state.grades.isEmpty){
//         return const Center(child: Text('No Grades'));
//       }
//       return const SizedBox.shrink();
//     } else{
//       return SafeArea(
//         child: Column(
//           children: [
//             Padding(
//               padding: const EdgeInsets.symmetric(horizontal: 8.0,vertical: 10),
//               child: Consumer(
//                 builder: (context, ref, child) {
//                   final user = ref.watch(userProfileProvider);
//                   if (user.value != null) {
//                     return Row(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         const Column(
//                           crossAxisAlignment: CrossAxisAlignment.start,
//                           children: [
//                             Text(
//                               "Name",
//                               style: TextStyle(
//                                 fontSize: 20,
//                                 fontWeight: FontWeight.w500,
//                               ),
//                             ),
//                             Text(
//                               "Register No",
//                               style: TextStyle(fontSize: 16),
//                             ),
//                           ],
//                         ),
//                         const Column(
//                           crossAxisAlignment: CrossAxisAlignment.start,
//                           children: [
//                             Text(
//                               " : ",
//                               style: TextStyle(
//                                 fontSize: 20,
//                                 fontWeight: FontWeight.w500,
//                               ),
//                             ),
//                             Text(" : ", style: TextStyle(fontSize: 16)),
//                           ],
//                         ),
//                         Expanded(
//                           child: Column(
//                             crossAxisAlignment: CrossAxisAlignment.start,
//                             children: [
//                               Text(
//                                 "${user.value?.name}",
//                                 style: const TextStyle(
//                                   fontSize: 20,
//                                   fontWeight: FontWeight.w500,
//                                 ),
//                               ),
//                               Text(
//                                 "${user.value?.rollNumber}",
//                                 style: const TextStyle(fontSize: 16),
//                               ),
//                             ],
//                           ),
//                         ),
//                       ],
//                     );
//                   } else {
//                     return const SizedBox.shrink();
//                   }
//                 },
//               ),
//             ),
//             Expanded(
//               child: ListView.builder(
//                 padding: const EdgeInsets.all(12),
//                 shrinkWrap: true,
//                 controller: scrollController,
//                 itemCount: state.grades.length,
//                 itemBuilder: (context, index) {
//                   final grade = state.grades[index];
//                   return InkWell(
//                     onTap: () {
//                       if(grade.isEnrolled == 1 && grade.grade != null){
//                         Navigator.push(context, MaterialPageRoute(
//                           builder: (context) => GradeDetailsScreen(courseId: grade.id ?? 1),
//                         ));
//                       }else{
//                         Toast.show(message: 'Please Complete This Course');
//                       }
//                     },
//                     child: Card(
//                       child: Padding(
//                         padding: const EdgeInsets.all(10.0),
//                         child: Row(
//                           children: [
//                             Container(
//                               height: 50,
//                               width: 50,
//                               alignment: Alignment.topRight,
//                               decoration: BoxDecoration(
//                                   borderRadius: Default.borderRadius5,
//                                   image: DecorationImage(
//                                       fit: BoxFit.contain,
//                                       image: CachedNetworkImageProvider(grade.imageUrl??grade.logoImageUrl??'')
//                                   )
//                               ),
//                             ),
//                             const SizedBox(width: 10),
//                             Expanded(
//                               child: Column(
//                                 crossAxisAlignment: CrossAxisAlignment.start,
//                                 children: [
//                                   Text("${grade.courseName}",style: const TextStyle(fontSize: 16),overflow: TextOverflow.ellipsis,),
//                                   Text('${grade.courseDescription}',style: TextStyle(color: Colors.grey.shade800)),
//                                 ],
//                               ),
//                             ),
//                             const SizedBox(width: 5),
//                             grade.grade != null ?Column(
//                               mainAxisSize: MainAxisSize.min,
//                               children: [
//                                 const Text(
//                                   'My Grade ',
//                                   style: TextStyle(fontSize: 15,color: AppColors.accent),
//                                 ),
//                                 Text(
//                                   '${grade.grade ?? '-'}',
//                                   style:  TextStyle(
//                                     fontSize: 24,
//                                     color: grade.grade == 'Failed' ? Colors.red : AppColors.secondaryAccent,
//                                     fontWeight: FontWeight.bold,
//                                   ),
//                                 ),
//                               ],
//                             ) : MaterialButton(
//                               onPressed: () async {
//                                 if (grade.groupType == 'paid') {
//                                   // Navigator.push(
//                                   //   context,
//                                   //   MaterialPageRoute(
//                                   //     builder:
//                                   //         (context) => PaymentScreen(
//                                   //       courseId: grade.id ?? 1,
//                                   //       price: grade.price ?? 0,
//                                   //     ),
//                                   //   ),
//                                   // );
//                                   showModalBottomSheet(
//                                     context: context,
//                                     builder: (context) {
//                                       return SafeArea(
//                                         child: Container(
//                                           margin: EdgeInsets.only(
//                                             bottom: MediaQuery.viewInsetsOf(context).bottom,
//                                           ),
//                                           padding: const EdgeInsets.all(18.0),
//                                           decoration: const BoxDecoration(
//                                             color: Colors.white,
//                                             borderRadius: BorderRadius.vertical(top: Radius.circular(25)),
//                                           ),
//                                           child: SingleChildScrollView(
//                                             child: Column(
//                                               mainAxisSize: MainAxisSize.min,
//                                               spacing: 12,
//                                               children: [
//                                                 const Text(
//                                                   'Enter Promo Code',
//                                                   style: TextStyle(fontWeight: FontWeight.w600, fontSize: 18),
//                                                 ),
//                                                 TextField(
//                                                   controller: promoCon,
//                                                   decoration: InputDecoration(
//                                                     hintText: 'Enter your promo code',
//                                                     border: OutlineInputBorder(
//                                                       borderRadius: Default.borderRadius8,
//                                                     ),
//                                                   ),
//                                                 ),
//                                                 Consumer(
//                                                   builder: (_, ref, __) => MyButton(
//                                                     onTap: () async {
//                                                       FocusScope.of(context).unfocus();
//                                                       final result = await ref.read(courseRepositoryProvider).enrollPaidCoursePromo(grade.id??0, promoCon.text.trim(),);
//                                                       if(result?['amount']==0){
//                                                         Navigator.pop(context);
//                                                         final status = await ref.read(courseRepositoryProvider).enrollPaidCourse(grade.id??0, promoCon.text.trim());
//                                                         if(status){
//                                                           ref.invalidate(homeProvider);
//                                                           Get.offAllNamed(AppRoutes.dashboard);
//                                                         }
//                                                       }
//                                                     },
//                                                     label: 'Apply Code',
//                                                   ),
//                                                 ),
//                                               ],
//                                             ),
//                                           ),
//                                         ),
//                                       );
//                                     },
//                                   );
//                                 } else {
//                                   final r =await ref.read(courseRepositoryProvider).enrollCourse(grade.id ?? 1);
//                                   r.when(success: (data) {
//                                     Get.offAllNamed(AppRoutes.dashboard);
//                                   }, failure: (error) => Toast.show(message: error,backgroundColor: AppColors.errorToastColor));
//
//                                 }
//                               },
//                               textColor: AppColors.onPrimary,
//                               color: AppColors.primary,
//                               shape: RoundedRectangleBorder(
//                                   borderRadius: BorderRadius.circular(8)
//                               ),
//                               child: const Text('Enroll Now'),
//                             )
//                           ],
//                         ),
//                       ),
//                     ),
//                   );
//                 },
//               ),
//             ),
//           ],
//         ),
//       );
//     }
//   }
//
//   @override
//   void dispose() {
//     promoCon.dispose();
//     super.dispose();
//   }
// }
