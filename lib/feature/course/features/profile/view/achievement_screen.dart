import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:get/get.dart';
import 'package:peace_radio/feature/course/config/local_database/local_pref.dart';
import 'package:peace_radio/feature/course/core/provider/user_profile_provider.dart';
import 'package:peace_radio/feature/course/core/theme/app_color.dart';
import 'package:peace_radio/feature/course/core/widget/error_widget.dart';
import 'package:peace_radio/feature/course/core/widget/loader.dart';
import 'package:peace_radio/feature/course/core/widget/see_all_widget.dart';
import 'package:peace_radio/feature/course/features/course/view/certificate_display_screen.dart';
import 'package:peace_radio/feature/course/features/profile/view/certification_screen.dart';
import 'package:peace_radio/feature/course/features/profile/view/point_ranking_screen.dart';
import 'package:peace_radio/feature/course/features/profile/viewmodel/profile_provider.dart';

class AchievementScreen extends StatelessWidget {
  const AchievementScreen({super.key});

  static const String route = '/achievement-screen';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xff00A881),
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Achievements',
          style: TextStyle(
            color: Colors.white,
            fontSize: 20,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Top section with green background - User Profile Header
            Container(
              width: double.infinity,
              padding: const EdgeInsets.fromLTRB(20, 10, 20, 30),
              decoration: const BoxDecoration(
                color: AppColors.primary,
                borderRadius: BorderRadius.vertical(
                  bottom: Radius.circular(25),
                ),
              ),
              child: Consumer(
                builder: (context, ref, child) {
                  final user = ref.watch(userProfileProvider);
                  final myPoint = ref.watch(myPointProvider);

                  if (user.value != null) {
                    return Column(
                      children: [
                        // User Profile Section
                        InkWell(
                          onTap: () async {
                            final id = await LocalPref.getCandidateId();
                            Get.to(
                              () => PointsRankingScreen(
                                myPoints: myPoint.value!,
                                candidateId: int.parse("$id"),
                              ),
                            );
                          },
                          child: Container(
                            width: double.infinity,
                            padding: const EdgeInsets.all(20),
                            decoration: BoxDecoration(
                              color: Colors.white.withValues(alpha: 0.15),
                              borderRadius: BorderRadius.circular(20),
                              border: Border.all(
                                color: Colors.white.withValues(alpha: 0.2),
                                width: 1,
                              ),
                            ),
                            child: Row(
                              children: [
                                // User Avatar
                                Container(
                                  width: 70,
                                  height: 70,
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    border: Border.all(
                                      color: Colors.white.withValues(
                                        alpha: 0.3,
                                      ),
                                      width: 2,
                                    ),
                                    boxShadow: [
                                      BoxShadow(
                                        color: Colors.black.withValues(
                                          alpha: 0.1,
                                        ),
                                        blurRadius: 10,
                                        offset: const Offset(0, 4),
                                      ),
                                    ],
                                  ),
                                  child: ClipOval(
                                    child:
                                        user.value?.photoUrl != null &&
                                                user.value!.photoUrl != false
                                            ? Image.network(
                                              user.value!.photoUrl ??
                                                  'https://img.freepik.com/free-vector/blue-circle-with-white-user_78370-4707.jpg',
                                              fit: BoxFit.cover,
                                              errorBuilder:
                                                  (
                                                    context,
                                                    error,
                                                    stackTrace,
                                                  ) => _buildDefaultAvatar(
                                                    user.value?.name,
                                                  ),
                                            )
                                            : _buildDefaultAvatar(
                                              user.value?.name,
                                            ),
                                  ),
                                ),
                                const SizedBox(width: 20),
                                // User Info
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        user.value?.name ?? 'Unknown User',
                                        style: const TextStyle(
                                          color: Colors.white,
                                          fontSize: 20,
                                          fontWeight: FontWeight.w700,
                                        ),
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                      const SizedBox(height: 4),
                                      Row(
                                        children: [
                                          Container(
                                            padding: const EdgeInsets.symmetric(
                                              horizontal: 8,
                                              vertical: 4,
                                            ),
                                            decoration: BoxDecoration(
                                              color: Colors.white.withValues(
                                                alpha: 0.2,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(12),
                                            ),
                                            child: Text(
                                              "${user.value?.rollNumber ?? 'N/A'}",
                                              style: const TextStyle(
                                                color: Colors.white,
                                                fontSize: 12,
                                                fontWeight: FontWeight.w600,
                                              ),
                                            ),
                                          ),
                                          const SizedBox(width: 8),
                                          if (myPoint.value?.rank != null) ...[
                                            Container(
                                              padding:
                                                  const EdgeInsets.symmetric(
                                                    horizontal: 8,
                                                    vertical: 4,
                                                  ),
                                              decoration: BoxDecoration(
                                                color: Colors.amber.withValues(
                                                  alpha: 0.9,
                                                ),
                                                borderRadius:
                                                    BorderRadius.circular(12),
                                              ),
                                              child: Row(
                                                mainAxisSize: MainAxisSize.min,
                                                children: [
                                                  const Icon(
                                                    Icons.military_tech,
                                                    color: Colors.white,
                                                    size: 12,
                                                  ),
                                                  const SizedBox(width: 4),
                                                  Text(
                                                    "Rank #${myPoint.value!.rank}",
                                                    style: const TextStyle(
                                                      color: Colors.white,
                                                      fontSize: 12,
                                                      fontWeight:
                                                          FontWeight.w600,
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ],
                                        ],
                                      ),
                                      const SizedBox(height: 8),
                                      Text(
                                        "${myPoint.value?.totalPoints ?? 0} Points Earned",
                                        style: const TextStyle(
                                          color: Colors.white70,
                                          fontSize: 14,
                                          fontWeight: FontWeight.w500,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),

                                const SizedBox(width: 10),
                                const Icon(
                                  Icons.arrow_forward_ios,
                                  color: Colors.white60,
                                  size: 30,
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    );
                  } else {
                    return const SizedBox.shrink();
                  }
                },
              ),
            ),

            Padding(
              padding: const EdgeInsets.all(12.0),
              child: Consumer(
                builder: (context, ref, child) {
                  final provider = ref.watch(achievementProvider);
                  return provider.when(
                    data: (data) {
                      return Column(
                        spacing: 10,
                        children: [
                          // My Points Card
                          const SizedBox(height: 10),

                          // Certificates Section
                          SeeAllWidget(
                            title: 'Certificates',
                            onTap: () {
                              Get.toNamed(CertificationScreen.route);
                            },
                            showMore: data.certificates.isNotEmpty,
                          ),
                          if (data.certificates.isEmpty)
                            const Text(
                              'You have not earned any certificate yet.',
                              style: TextStyle(fontSize: 16),
                            ),
                          if (data.certificates.isNotEmpty)
                            _buildCertificatesSection(
                              data.certificates,
                              context,
                            ),
                          const SizedBox(height: 10),

                          // Awards Section
                          SeeAllWidget(
                            title: 'Awards',
                            onTap: () {},
                            showMore: false,
                          ),
                          if (data.awards.isEmpty)
                            const Text(
                              'You have not yet received any awards',
                              style: TextStyle(fontSize: 16),
                            ),
                          if (data.awards.isNotEmpty)
                            _buildAwardsSection(data.awards),
                          const SizedBox(height: 10),

                          // Learning Stats Section
                          SeeAllWidget(
                            title: 'Learning Stats',
                            showMore: false,
                            onTap: () {},
                          ),
                          _buildStatsSection(data.statistics),
                        ],
                      );
                    },
                    error:
                        (error, stackTrace) =>
                            MyErrorWidget(error: error.toString(), height: 250, onRetry: () {
                              ref.invalidate(achievementProvider);
                            },),
                    loading: () => const Loader(),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDefaultAvatar(String? name) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            Colors.white.withValues(alpha: 0.3),
            Colors.white.withValues(alpha: 0.1),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        shape: BoxShape.circle,
      ),
      child: Center(
        child: Text(
          (name?.isNotEmpty == true) ? name![0].toUpperCase() : 'U',
          style: const TextStyle(
            fontSize: 28,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
      ),
    );
  }

  Widget _buildCertificatesSection(List certificates, BuildContext context) {
    return SizedBox(
      height: 180,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: certificates.length,
        itemBuilder: (context, index) {
          final certificate = certificates[index];
          return GestureDetector(
            onTap: () {
              Get.to(
                () => CertificateDisplayScreen(courseId: certificate.id ?? 1),
              );
            },
            child: Container(
              width: 140,
              margin: const EdgeInsets.only(right: 15),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.withValues(alpha: 0.15),
                    blurRadius: 15,
                    offset: const Offset(0, 8),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  const SizedBox(height: 20),
                  // Certificate Image Container with proper sizing
                  Container(
                    width: 80,
                    height: 80,
                    padding: const EdgeInsets.all(8),
                    // Add padding for better fit
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(15),
                      gradient: const LinearGradient(
                        colors: [Color(0xFFFFD700), Color(0xFFFFA500)],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(10),
                      child:
                          certificate.courseType?.certificateLogoUrl != null &&
                                  certificate.courseType!.certificateLogoUrl !=
                                      false
                              ? Image.network(
                                certificate.courseType!.certificateLogoUrl!,
                                fit: BoxFit.contain,
                                errorBuilder:
                                    (context, error, stackTrace) =>
                                        _buildCertificateIcon(),
                              )
                              : certificate.imageUrl != null &&
                                  certificate.imageUrl!.isNotEmpty
                              ? Image.network(
                                certificate.imageUrl!,
                                fit: BoxFit.contain,
                                errorBuilder:
                                    (context, error, stackTrace) =>
                                        _buildCertificateIcon(),
                              )
                              : _buildCertificateIcon(),
                    ),
                  ),
                  const SizedBox(height: 15),
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 12),
                      child: Text(
                        certificate.courseName ?? 'Certificate',
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: Colors.black87,
                        ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ),
                  const SizedBox(height: 15),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildAwardsSection(List awards) {
    return SizedBox(
      height: 180,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: awards.length,
        itemBuilder: (context, index) {
          final award = awards[index];
          return GestureDetector(
            onTap: () {
              showDialog(
                context: context,
                builder: (context) {
                  return Dialog(
                    backgroundColor: Colors.white,

                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Container(
                          width: double.maxFinite,
                          padding: const EdgeInsets.all(12),
                          decoration: const BoxDecoration(
                            borderRadius: BorderRadius.vertical(
                              top: Radius.circular(12),
                            ),
                            color: AppColors.primary,
                          ),
                          child: Text(
                            award.award?.name ?? 'Award',
                            textAlign: TextAlign.center,
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                              color: Colors.white,
                            ),
                          ),
                        ),
                        const SizedBox(height: 20),
                        if (award.award?.logoUrl != null)
                          Image.network(
                            award.award?.logoUrl ?? '',
                            height: 300,
                            width: double.maxFinite,
                          ),

                        Padding(
                          padding: const EdgeInsets.all(20.0),
                          child: Text(
                            award.award?.desc ?? '',
                            textAlign: TextAlign.center,
                            style: const TextStyle(fontSize: 16),
                          ),
                        ),
                      ],
                    ),
                  );
                },
              );
            },
            child: Container(
              width: 140,
              margin: const EdgeInsets.only(right: 15),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.withValues(alpha: 0.15),
                    blurRadius: 15,
                    offset: const Offset(0, 8),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  const SizedBox(height: 20),
                  // Award Image Container with proper sizing
                  Container(
                    width: 80,
                    height: 80,
                    padding: const EdgeInsets.all(8),
                    // Add padding for better fit
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(15),
                      gradient: LinearGradient(
                        colors: [
                          Colors.amber.withValues(alpha: 0.2),
                          Colors.orange.withValues(alpha: 0.1),
                        ],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(10),
                      child:
                          award.award?.logoUrl != null &&
                                  award.award!.logoUrl!.isNotEmpty
                              ? Image.network(
                                award.award!.logoUrl!,
                                fit:
                                    BoxFit
                                        .contain, // Changed from cover to contain
                                errorBuilder:
                                    (context, error, stackTrace) =>
                                        _buildAwardIcon(),
                              )
                              : _buildAwardIcon(),
                    ),
                  ),
                  const SizedBox(height: 15),
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 12),
                      child: Text(
                        award.award?.name ?? 'Award',
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: Colors.black87,
                        ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ),
                  const SizedBox(height: 15),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildCertificateIcon() {
    return const Icon(Icons.workspace_premium, color: Colors.white, size: 40);
  }

  Widget _buildAwardIcon() {
    return const Icon(Icons.emoji_events, color: Colors.amber, size: 40);
  }

  Widget _buildStatsSection(dynamic statistics) {
    final List<Map<String, dynamic>> statsData = [
      {
        'title': 'Total Learning Minutes',
        'value': "${statistics?.learningMins ?? 0}",
        'icon': Icons.timer_outlined,
        'color': const Color(0xff00A881),
        'bgColor': const Color(0xff00A881),
      },
      {
        'title': 'Class Tests Attended',
        'value': "${statistics?.totalClassTest ?? 0}",
        'icon': Icons.quiz_outlined,
        'color': Colors.orange,
        'bgColor': Colors.orange,
      },
      {
        'title': 'Courses Completed',
        'value': "${statistics?.courseCompleted ?? 0}",
        'icon': Icons.check_circle_outline,
        'color': Colors.green,
        'bgColor': Colors.green,
      },
    ];

    return Column(
      children: List.generate(statsData.length, (index) {
        final stat = statsData[index];
        return Container(
          margin: const EdgeInsets.only(bottom: 15),
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(
              color: (stat['bgColor'] as Color).withAlpha(55),
              width: 1.5,
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.grey.withAlpha(55),
                blurRadius: 15,
                offset: const Offset(0, 5),
              ),
            ],
          ),
          child: Row(
            children: [
              Container(
                width: 60,
                height: 60,
                decoration: BoxDecoration(
                  color: (stat['bgColor'] as Color).withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(18),
                ),
                child: Icon(
                  stat['icon'] as IconData,
                  color: stat['color'] as Color,
                  size: 28,
                ),
              ),
              const SizedBox(width: 20),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      stat['title'] as String,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: Colors.black87,
                      ),
                    ),
                    const SizedBox(height: 5),
                    Text(
                      stat['value'] as String,
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: stat['color'] as Color,
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: (stat['bgColor'] as Color).withValues(alpha: 0.1),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.trending_up,
                  color: stat['color'] as Color,
                  size: 20,
                ),
              ),
            ],
          ),
        );
      }),
    );
  }
}
