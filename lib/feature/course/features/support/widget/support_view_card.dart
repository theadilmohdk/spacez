import 'package:flutter/material.dart';
import 'package:peace_radio/feature/course/core/theme/app_color.dart';
import 'package:peace_radio/feature/course/utils/constant/default.dart';

class SupportViewCard extends StatelessWidget {
  final IconData prefixIcon;
  final String title;
  final VoidCallback onTap;

  const SupportViewCard({
    super.key,
    required this.prefixIcon,
    required this.title,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 8,
      shape: RoundedRectangleBorder(borderRadius: Default.borderRadius12),
      child: ListTile(
        onTap: onTap,
        leading: Icon(prefixIcon, color: AppColors.accent),
        title: Text(title),
        trailing: const Icon(Icons.chevron_right),
      ),
    );
  }
}
