import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:peace_radio/feature/course/features/profile/model/my_point_model.dart';
import 'package:peace_radio/feature/course/features/profile/viewmodel/profile_provider.dart';
import 'package:peace_radio/feature/course/utils/helper/shimmer.dart';

class PointsRankingScreen extends StatelessWidget {
  final MyPointModel myPoints;
  final int candidateId;

  const PointsRankingScreen({
    super.key,
    required this.myPoints,
    required this.candidateId,
  });

  static const String route = '/points-ranking-screen';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        title: const Text(
          'Points & Rankings',
          style: TextStyle(fontWeight: FontWeight.w600, color: Colors.white),
        ),
        backgroundColor: const Color(0xff00A881),
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: SafeArea(
        child: DefaultTabController(
          length: 2,
          child: Column(
            children: [
              // Header Section with User Points
              Container(
                width: double.infinity,
                padding: const EdgeInsets.fromLTRB(20, 0, 20, 30),
                decoration: const BoxDecoration(
                  color: Color(0xff00A881),
                  borderRadius: BorderRadius.vertical(
                    bottom: Radius.circular(30),
                  ),
                ),
                child: Column(
                  children: [
                    const Icon(
                      Icons.emoji_events,
                      color: Colors.white,
                      size: 50,
                    ),
                    const SizedBox(height: 10),
                    const Text(
                      'Your Total Points',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    const SizedBox(height: 5),
                    // Replace with actual points from your data
                    Text(
                      '${myPoints.totalPoints ?? 0}',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 48,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 5),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 6,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.white24,
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              const Icon(
                                Icons.trending_up,
                                color: Colors.white,
                                size: 16,
                              ),
                              const SizedBox(width: 5),
                              Text(
                                'Rank #${myPoints.rank}',
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 14,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 20),

              // Tab Bar
              Container(
                margin: const EdgeInsets.symmetric(horizontal: 20),
                decoration: BoxDecoration(
                  color: Colors.grey[200],
                  borderRadius: BorderRadius.circular(25),
                ),
                child: TabBar(
                  indicator: BoxDecoration(
                    color: const Color(0xff00A881),
                    borderRadius: BorderRadius.circular(25),
                  ),
                  labelColor: Colors.white,
                  dividerHeight: 0,
                  unselectedLabelColor: Colors.grey[600],
                  labelStyle: const TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: 16,
                  ),
                  unselectedLabelStyle: const TextStyle(
                    fontWeight: FontWeight.w500,
                    fontSize: 16,
                  ),
                  indicatorSize: TabBarIndicatorSize.tab,
                  tabs: const [
                    Tab(text: "Today's Toppers"),
                    Tab(text: 'Toppers'),
                  ],
                ),
              ),
              const SizedBox(height: 20),


              // Tab Content
              Expanded(
                child: TabBarView(
                  children: [
                    _buildTopLearnersTab(
                      candidateId: candidateId,
                      date: todayDate(),
                    ),
                    _buildTopLearnersTab(candidateId: candidateId),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
  Widget _buildTopLearnersTab({required int candidateId, String? date}) {
    return Consumer(
      builder: (context, ref, child) {
        final toppers = ref.watch(topRankProvider(date));
        return toppers.when(
          data: (data) {
            return ListView.builder(
              shrinkWrap: true,
              padding: const EdgeInsets.symmetric(horizontal: 20),
              itemCount: data.length,
              itemBuilder: (context, index) {
                final topper = data[index];
                bool isCurrentUser = topper.id == candidateId;

                return Container(
                  margin: const EdgeInsets.only(bottom: 12),
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: isCurrentUser
                        ? const Color(0xff00A881).withAlpha(55)
                        : Colors.white,
                    borderRadius: BorderRadius.circular(15),
                    border: isCurrentUser
                        ? Border.all(
                      color: const Color(0xff00A881),
                      width: 2,
                    )
                        : null,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.grey.shade50,
                        blurRadius: 10,
                        offset: const Offset(0, 5),
                      ),
                    ],
                  ),
                  child: Row(
                    children: [
                      // Profile Section with Overlapped Rank
                      Stack(
                        clipBehavior: Clip.none,
                        children: [
                          // Profile Avatar
                          Container(
                            width: 50,
                            height: 50,
                            decoration: BoxDecoration(
                              color: isCurrentUser
                                  ? const Color(0xff00A881)
                                  : Colors.grey[300],
                              shape: BoxShape.circle,
                              image: topper.photoUrl != false
                                  ? DecorationImage(
                                image: NetworkImage("${topper.photoUrl}"),
                                fit: BoxFit.cover,
                              )
                                  : null,
                            ),
                            child: topper.photoUrl != false
                                ? null
                                : Icon(
                              Icons.person,
                              color: isCurrentUser
                                  ? Colors.white
                                  : Colors.grey[600],
                              size: 25,
                            ),
                          ),

                          // Rank Badge Overlapped on Top-Right
                          Positioned(
                            top: -5,
                            right: -5,
                            child: Container(
                              width: 24,
                              height: 24,
                              decoration: BoxDecoration(
                                color: _getRankColor(topper.rank ?? 0),
                                shape: BoxShape.circle,
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.black.withValues(alpha: 0.2),
                                    blurRadius: 4,
                                    offset: const Offset(0, 2),
                                  ),
                                ],
                              ),
                              child: Center(
                                child: topper.rank <= 3
                                    ? Icon(
                                  topper.rank == 1
                                      ? Icons.emoji_events
                                      : topper.rank == 2
                                      ? Icons.military_tech
                                      : Icons.workspace_premium,
                                  color: Colors.white,
                                  size: 12,
                                )
                                    : Text(
                                  '${topper.rank}',
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 10,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(width: 20),

                      // Name and District
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              topper.name ?? 'Unknown User',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: isCurrentUser
                                    ? FontWeight.bold
                                    : FontWeight.w600,
                                color: isCurrentUser
                                    ? const Color(0xff00A881)
                                    : Colors.black87,
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                            const SizedBox(height: 4),
                            Row(
                              children: [
                                Icon(
                                  Icons.location_on_outlined,
                                  size: 14,
                                  color: Colors.grey[600],
                                ),
                                const SizedBox(width: 4),
                                Expanded(
                                  child: Text(
                                    topper.districtName?? 'Unknown District',
                                    style: TextStyle(
                                      fontSize: 13,
                                      color: Colors.grey[600],
                                      fontWeight: FontWeight.w500,
                                    ),
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),

                      // Points and Status Section
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          // Points Container
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 6,
                            ),
                            decoration: BoxDecoration(
                              color: isCurrentUser
                                  ? const Color(0xff00A881)
                                  : Colors.grey[100],
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(
                                  Icons.stars_rounded,
                                  size: 16,
                                  color: isCurrentUser
                                      ? Colors.white
                                      : const Color(0xff00A881),
                                ),
                                const SizedBox(width: 4),
                                Text(
                                  '${topper.totalPoints ?? 0}',
                                  style: TextStyle(
                                    fontSize: 14,
                                    color: isCurrentUser
                                        ? Colors.white
                                        : const Color(0xff00A881),
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                          ),

                          const SizedBox(height: 8),

                          // "You" Badge for Current User
                          if (isCurrentUser)
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 10,
                                vertical: 4,
                              ),
                              decoration: BoxDecoration(
                                gradient: const LinearGradient(
                                  colors: [
                                    Color(0xff00A881),
                                    Color(0xff00C896),
                                  ],
                                  begin: Alignment.topLeft,
                                  end: Alignment.bottomRight,
                                ),
                                borderRadius: BorderRadius.circular(15),
                                boxShadow: [
                                  BoxShadow(
                                    color: const Color(0xff00A881).withValues(alpha: 0.3),
                                    blurRadius: 6,
                                    offset: const Offset(0, 2),
                                  ),
                                ],
                              ),
                              child: const Text(
                                'You',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 11,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                        ],
                      ),
                    ],
                  ),
                );
              },
            );
          },
          error: (error, stackTrace) => Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.error_outline,
                  size: 48,
                  color: Colors.grey[400],
                ),
                const SizedBox(height: 16),
                Text(
                  'Failed to load rankings',
                  style: TextStyle(
                    fontSize: 16,
                    color: Colors.grey[600],
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  error.toString(),
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.grey[500],
                  ),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
          loading: () => ListView.separated(
            separatorBuilder: (context, index) => const SizedBox(height: 12),
            itemCount: 6,
            shrinkWrap: true,
            padding: const EdgeInsets.symmetric(horizontal: 20),
            itemBuilder: (context, index) {
              return Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(15),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey.shade50,
                      blurRadius: 10,
                      offset: const Offset(0, 5),
                    ),
                  ],
                ),
                child: const Row(
                  children: [
                    // Loading Profile Section with Stack
                    Stack(
                      clipBehavior: Clip.none,
                      children: [
                        CirclePlaceHolder(radius: 25), // Profile image
                        Positioned(
                          top: -5,
                          right: -5,
                          child: CirclePlaceHolder(radius: 12), // Rank badge
                        ),
                      ],
                    ),
                    SizedBox(width: 20),
                    // Loading Name and District
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          BoxPlaceHolder(height: 16, width: 150),
                          SizedBox(height: 8),
                          BoxPlaceHolder(height: 12, width: 100),
                        ],
                      ),
                    ),
                    // Loading Points Section
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        BoxPlaceHolder(height: 24, width: 60),
                        SizedBox(height: 8),
                        BoxPlaceHolder(height: 16, width: 30),
                      ],
                    ),
                  ],
                ),
              );
            },
          ),
        );
      },
    );
  }

  /*Widget _buildTopLearnersTab({required int candidateId, String? date}) {
    return Consumer(
      builder: (context, ref, child) {
        final toppers = ref.watch(topRankProvider(date));
        return toppers.when(
          data: (data) {
            return ListView.builder(
              shrinkWrap: true,
              padding: const EdgeInsets.symmetric(horizontal: 20),
              itemCount: data.length,
              itemBuilder: (context, index) {
                final topper = data[index];
                bool isCurrentUser = topper.id == candidateId;

                return Container(
                  margin: const EdgeInsets.only(bottom: 12),
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color:
                        isCurrentUser
                            ? const Color(0xff00A881).withAlpha(55)
                            : Colors.white,
                    borderRadius: BorderRadius.circular(15),
                    border:
                        isCurrentUser
                            ? Border.all(
                              color: const Color(0xff00A881),
                              width: 2,
                            )
                            : null,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.grey.shade50,
                        blurRadius: 10,
                        offset: const Offset(0, 5),
                      ),
                    ],
                  ),
                  child: Row(
                    children: [
                      // Rank Badge
                      Container(
                        width: 40,
                        height: 40,
                        decoration: BoxDecoration(
                          color: _getRankColor(topper.rank ?? 0),
                          shape: BoxShape.circle,
                        ),
                        child: Center(
                          child:
                              topper.rank! <= 3
                                  ? Icon(
                                    topper.rank == 1
                                        ? Icons.emoji_events
                                        : topper.rank == 2
                                        ? Icons.military_tech
                                        : Icons.workspace_premium,
                                    color: Colors.white,
                                    size: 20,
                                  )
                                  : Text(
                                    '${topper.rank}',
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontWeight: FontWeight.bold,
                                      fontSize: 16,
                                    ),
                                  ),
                        ),
                      ),

                      const SizedBox(width: 15),

                      // Profile Avatar
                      Container(
                        width: 50,
                        height: 50,
                        decoration: BoxDecoration(
                          color:
                              isCurrentUser
                                  ? const Color(0xff00A881)
                                  : Colors.grey[300],
                          shape: BoxShape.circle,
                          image:
                              topper.photoUrl != false
                                  ? DecorationImage(
                                    image: NetworkImage("${topper.photoUrl}"),
                                  )
                                  : null,
                        ),
                        child:
                            topper.photoUrl != false
                                ? null
                                : Icon(
                                  Icons.person,
                                  color:
                                      isCurrentUser
                                          ? Colors.white
                                          : Colors.grey[600],
                                  size: 25,
                                ),
                      ),

                      const SizedBox(width: 15),

                      // Name and Points
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              topper.name ?? '',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight:
                                    isCurrentUser
                                        ? FontWeight.bold
                                        : FontWeight.w600,
                                color:
                                    isCurrentUser
                                        ? const Color(0xff00A881)
                                        : Colors.black87,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              '${topper.totalPoints ?? 0}',
                              style: TextStyle(
                                fontSize: 14,
                                color: Colors.grey[600],
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
                        ),
                      ),

                      // Points Badge
                      if (isCurrentUser)
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 6,
                          ),
                          decoration: BoxDecoration(
                            color: const Color(0xff00A881),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: const Text(
                            'You',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 12,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                    ],
                  ),
                );
              },
            );
          },
          error: (error, stackTrace) => Text(error.toString()),
          loading:
              () => ListView.separated(
                separatorBuilder: (context, index) => const SizedBox(height: 8),
                itemCount: 6,
                shrinkWrap: true,
                padding: const EdgeInsets.symmetric(horizontal: 20),
                itemBuilder: (context, index) {
                  return const Row(
                    children: [
                      CirclePlaceHolder(radius: 24),
                      SizedBox(width: 15),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          BoxPlaceHolder(height: 20, width: 200),
                          SizedBox(height: 5),
                          BoxPlaceHolder(height: 20, width: 100),
                        ],
                      ),
                    ],
                  );
                },
              ),
        );
      },
    );
  }*/

  /*Widget _buildMyProgressTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Progress Overview
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(15),
              boxShadow: [
                BoxShadow(
                  color: Colors.grey.withValues(alpha: 0.1),
                  blurRadius: 10,
                  offset: const Offset(0, 5),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'This Month\'s Progress',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                  ),
                ),
                const SizedBox(height: 20),
                Row(
                  children: [
                    Expanded(
                      child: _buildProgressStat(
                        title: 'Points Earned',
                        value: '180',
                        icon: Icons.stars,
                        color: const Color(0xff00A881),
                      ),
                    ),
                    const SizedBox(width: 15),
                    Expanded(
                      child: _buildProgressStat(
                        title: 'Rank Change',
                        value: '+2',
                        icon: Icons.trending_up,
                        color: Colors.green,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),

          const SizedBox(height: 20),

          // Recent Activities
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(15),
              boxShadow: [
                BoxShadow(
                  color: Colors.grey.withValues(alpha: 0.1),
                  blurRadius: 10,
                  offset: const Offset(0, 5),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Recent Point Activities',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                  ),
                ),
                const SizedBox(height: 15),
                _buildActivityItem(
                  title: 'Course Completion',
                  subtitle: 'Flutter Basics',
                  points: '+50',
                  date: '2 days ago',
                  icon: Icons.school,
                ),
                _buildActivityItem(
                  title: 'Quiz Completed',
                  subtitle: 'Dart Programming',
                  points: '+25',
                  date: '5 days ago',
                  icon: Icons.quiz,
                ),
                _buildActivityItem(
                  title: 'Perfect Attendance',
                  subtitle: 'Weekly Goal',
                  points: '+30',
                  date: '1 week ago',
                  icon: Icons.calendar_today,
                ),
              ],
            ),
          ),

          const SizedBox(height: 30),
        ],
      ),
    );
  }*/

  /*Widget _buildProgressStat({
    required String title,
    required String value,
    required IconData icon,
    required Color color,
  }) {
    return Container(
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        children: [
          Icon(icon, color: color, size: 30),
          const SizedBox(height: 10),
          Text(
            value,
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: color,
            ),
          ),
          const SizedBox(height: 5),
          Text(
            title,
            style: TextStyle(
              fontSize: 12,
              color: Colors.grey[600],
              fontWeight: FontWeight.w500,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }*/

  /*Widget _buildActivityItem({
    required String title,
    required String subtitle,
    required String points,
    required String date,
    required IconData icon,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 15),
      child: Row(
        children: [
          Container(
            width: 50,
            height: 50,
            decoration: BoxDecoration(
              color: const Color(0xff00A881).withValues(alpha: 0.1),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: const Color(0xff00A881), size: 25),
          ),
          const SizedBox(width: 15),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: Colors.black87,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  subtitle,
                  style: TextStyle(fontSize: 14, color: Colors.grey[600]),
                ),
                const SizedBox(height: 2),
                Text(
                  date,
                  style: TextStyle(fontSize: 12, color: Colors.grey[500]),
                ),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: const Color(0xff00A881),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              points,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 14,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }*/

  Color _getRankColor(int rank) {
    switch (rank) {
      case 1:
        return Colors.amber;
      case 2:
        return Colors.grey[600]!;
      case 3:
        return Colors.brown;
      default:
        return const Color(0xff00A881);
    }
  }

  String todayDate() {
    final now = DateTime.now();
    final day = now.day.toString().padLeft(2, '0');
    final month = now.month.toString().padLeft(2, '0');
    return '${now.year}-$month-$day';
  }
}
