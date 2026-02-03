import 'package:flutter/material.dart';
import 'package:peace_radio/feature/course/core/theme/app_color.dart';
import 'package:peace_radio/feature/course/utils/constant/default.dart';

class ProfileViewCard extends StatelessWidget {
  final IconData prefixIcon;
  final String title;
  final VoidCallback onTap;
  final String? rank;
  final bool isAchievement;

  const ProfileViewCard({
    super.key,
    required this.prefixIcon,
    required this.title,
    required this.onTap,
    this.rank,
    this.isAchievement = false,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 8,
      shape: RoundedRectangleBorder(borderRadius: Default.borderRadius12),
      child: ListTile(
        onTap: onTap,
        leading: Icon(prefixIcon, color: AppColors.accent),
        title:
            isAchievement
                ? Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(title),
                    const SizedBox(width: 10),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          colors: [Colors.amber, Colors.orange],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                        borderRadius: BorderRadius.circular(8),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.amber.withValues(alpha: 0.3),
                            blurRadius: 6,
                            offset: const Offset(0, 2),
                          ),
                        ],
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(
                            Icons.military_tech,
                            color: Colors.white,
                            size: 14,
                          ),
                          const SizedBox(width: 4),
                          Text(
                            'Rank $rank',
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 14,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                )
                : Text(title),
        titleTextStyle: const TextStyle(fontSize: 18, color: Colors.black),
        trailing: const Icon(Icons.chevron_right),
      ),
    );
  }
}
