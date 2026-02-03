import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:get/get.dart';
import 'package:peace_radio/feature/course/config/local_database/local_pref.dart';
import 'package:peace_radio/feature/course/core/provider/user_profile_provider.dart';
import 'package:peace_radio/feature/course/core/routes/app_routes.dart';
import 'package:peace_radio/feature/course/core/theme/app_color.dart';
import 'package:peace_radio/feature/course/features/profile/model/family_model.dart';
import 'package:peace_radio/feature/course/features/profile/viewmodel/profile_provider.dart';
import 'package:peace_radio/feature/course/features/profile/widget/add_family_widget.dart';
import 'package:peace_radio/feature/course/features/profile/widget/detach_family_widget.dart';
import 'package:peace_radio/feature/course/utils/constant/default.dart';
import 'package:peace_radio/feature/course/utils/helper/helper.dart';

class FamilyCard extends ConsumerStatefulWidget {
  final FamilyMemberModel family;
  final WidgetRef ref;

  const FamilyCard({super.key, required this.family, required this.ref});

  @override
  ConsumerState<FamilyCard> createState() => _FamilyCardState();
}

class _FamilyCardState extends ConsumerState<FamilyCard> {
  bool isCurrentUser = false;

  @override
  void initState() {
    super.initState();
    _checkCurrentUser();
  }

  void _checkCurrentUser() async {
    final currentCandidate = await LocalPref.getCandidateId();
    setState(() {
      isCurrentUser = currentCandidate == widget.family.id.toString();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border:
            isCurrentUser
                ? Border.all(
                  color: AppColors.primary.withValues(alpha: 0.3),
                  width: 2,
                )
                : null,
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withValues(alpha: 0.08),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          // Header Section
          Container(
            padding: const EdgeInsets.all(20),
            child: Column(
              children: [
                _buildNameHeader(),
                const SizedBox(height: 16),
                _buildInfoSection(),
              ],
            ),
          ),

          // Divider
          Container(
            height: 1,
            margin: const EdgeInsets.symmetric(horizontal: 20),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Colors.transparent,
                  Colors.grey[300]!,
                  Colors.transparent,
                ],
              ),
            ),
          ),

          // Action Buttons
          Container(
            padding: const EdgeInsets.all(16),
            child: _buildActionButtons(context),
          ),
        ],
      ),
    );
  }

  Widget _buildNameHeader() {
    return Row(
      children: [
        // Avatar with gradient
        Container(
          width: 50,
          height: 50,
          decoration: BoxDecoration(
            image:
                widget.family.photoUrl == false
                    ? null
                    : DecorationImage(
                      fit: BoxFit.cover,
                      image: NetworkImage(widget.family.photoUrl),
                    ),
            gradient:
                widget.family.photoUrl != false
                    ? null
                    : LinearGradient(
                      colors:
                          isCurrentUser
                              ? [
                                AppColors.primary,
                                AppColors.primary.withValues(alpha: 0.7),
                              ]
                              : [Colors.grey[400]!, Colors.grey[500]!],
                    ),
            borderRadius: BorderRadius.circular(12),
          ),
          child:
              widget.family.photoUrl != false
                  ? null
                  : Center(
                    child: Text(
                      widget.family.name?[0].toUpperCase() ?? 'N',
                      style: const TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ),
        ),

        const SizedBox(width: 16),

        // Name and details
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      widget.family.name ?? 'Unknown',
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                        color: AppColors.primary,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  if (isCurrentUser)
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.primary.withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Text(
                        'Current',
                        style: TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.w600,
                          color: AppColors.primary,
                        ),
                      ),
                    ),
                ],
              ),
              const SizedBox(height: 4),
              Text(
                "Roll #${widget.family.rollNumber ?? 'N/A'}",
                style: TextStyle(
                  fontSize: 12,
                  color: Colors.grey[600],
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ),

        // Switch Login Button
        if (!isCurrentUser)
          Container(
            margin: const EdgeInsets.only(left: 8),
            child: Material(
              color: AppColors.primary.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(25),
              child: InkWell(
                borderRadius: BorderRadius.circular(25),
                onTap: () async {
                  await _switchToUser();
                },
                child: Container(
                  padding: const EdgeInsets.all(12),
                  child: const Icon(
                    Icons.login,
                    size: 20,
                    color: AppColors.primary,
                  ),
                ),
              ),
            ),
          ),
      ],
    );
  }

  Widget _buildInfoSection() {
    return Column(
      children: [
        _buildInfoRow(
          Icons.person_outline,
          "${widget.family.age ?? 'N/A'} Years • ${_formatGender(widget.family.sex)}",
        ),
        const SizedBox(height: 8),
        _buildInfoRow(
          Icons.school_outlined,
          widget.family.qualification ?? 'Not specified',
        ),
        const SizedBox(height: 8),
        _buildInfoRow(
          Icons.email_outlined,
          widget.family.email ?? 'No email provided',
        ),
        const SizedBox(height: 8),
        _buildInfoRow(
          Icons.phone_outlined,
          widget.family.mobile ?? 'No phone provided',
        ),
      ],
    );
  }

  Widget _buildInfoRow(IconData icon, String text) {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(6),
          decoration: BoxDecoration(
            color: Colors.grey[100],
            borderRadius: BorderRadius.circular(8),
          ),
          child: Icon(icon, size: 16, color: Colors.grey[600]),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Text(
            text,
            style: TextStyle(fontSize: 14, color: Colors.grey[700]),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    );
  }

  Widget _buildActionButtons(BuildContext context) {
    return Row(
      children: [
        // Edit Button
        Expanded(
          child: _buildActionButton(
            icon: Icons.edit_outlined,
            label: 'Edit',
            buttonColor: Colors.blue,
            onTap: () {
              Default.defaultBottomSheet(
                context: context,
                initial: 0.65,
                child: AddFamilyWidget(
                  isEdit: true,
                  id: widget.family.id,
                  family: FamilyMemberModel(
                    age: widget.family.age,
                    name: widget.family.name,
                    defectEye: widget.family.defectEye,
                    dob: widget.family.dob,
                    email: widget.family.email,
                    qualification: widget.family.qualification,
                    sex: widget.family.sex,
                  ),
                ),
              );
            },
          ),
        ),

        const SizedBox(width: 12),

        // Detach Button
        Expanded(
          child: _buildActionButton(
            icon: Icons.link_off_outlined,
            label: 'Detach',
            buttonColor: Colors.orange,
            onTap: () {
              _showDetachDialog(context);
            },
          ),
        ),

        const SizedBox(width: 12),

        // Delete Button
        Expanded(
          child: _buildActionButton(
            icon: Icons.delete_outline,
            label: 'Delete',
            buttonColor: Colors.red,
            onTap:
                widget.family.parentFlag == "Y"
                    ? null
                    : () {
                      _showDeleteConfirmation(context);
                    },
          ),
        ),
      ],
    );
  }

  Widget _buildActionButton({
    required IconData icon,
    required String label,
    required Color buttonColor,
    required VoidCallback? onTap,
  }) {
    final color = onTap == null ? Colors.grey.shade400 : buttonColor;
    return Material(
      color: color.withValues(alpha: 0.1),
      borderRadius: BorderRadius.circular(12),
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, size: 20, color: color),
              const SizedBox(height: 4),
              Text(
                label,
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: color,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showDetachDialog(BuildContext context) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder:
          (context) => Dialog(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
            ),
            child: Container(
              padding: const EdgeInsets.all(24),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: Colors.orange.withValues(alpha: 0.1),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: const Icon(
                          Icons.link_off,
                          color: Colors.orange,
                          size: 24,
                        ),
                      ),
                      const SizedBox(width: 16),
                      const Expanded(
                        child: Text(
                          'Detach Family Member',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  DetachFamilyWidget(memberId: widget.family.id ?? 1),
                ],
              ),
            ),
          ),
    );
  }

  void _showDeleteConfirmation(BuildContext context) {
    showDialog(
      context: context,
      builder:
          (context) => Dialog(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
            ),
            child: Container(
              padding: const EdgeInsets.all(24),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.red.withValues(alpha: 0.1),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.delete_outline,
                      color: Colors.red,
                      size: 32,
                    ),
                  ),
                  const SizedBox(height: 20),
                  const Text(
                    'Delete Family Member',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    'Are you sure you want to delete "${widget.family.name}"? This action cannot be undone.',
                    style: TextStyle(fontSize: 14, color: Colors.grey[600]),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 24),
                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton(
                          onPressed: () => Navigator.pop(context),
                          style: OutlinedButton.styleFrom(
                            side: BorderSide(color: Colors.grey[300]!),
                            padding: const EdgeInsets.symmetric(vertical: 12),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          child: Text(
                            'Cancel',
                            style: TextStyle(
                              color: Colors.grey[600],
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: ElevatedButton(
                          onPressed: () {
                            try {
                              ref
                                  .read(memberNotifierProvider.notifier)
                                  .deleteMember(widget.family.id!);
                              Navigator.pop(context);
                              Helper.showSheet(
                                message: 'Deleted Successfully',
                                success: true,
                              );
                            } catch (e) {
                              Helper.showSheet(
                                message: e.toString(),
                                failure: true
                              );
                            }
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.red,
                            foregroundColor: Colors.white,
                            padding: const EdgeInsets.symmetric(vertical: 12),
                            elevation: 0,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          child: const Text(
                            'Delete',
                            style: TextStyle(fontWeight: FontWeight.w600),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
    );
  }

  Future<void> _switchToUser() async {
    try {
      await ref
          .read(memberNotifierProvider.notifier)
          .changeCandidate(widget.family.id ?? 0);
      ref.invalidate(userProfileProvider);
      ref.invalidate(myPointProvider);
      Get.offAllNamed(AppRoutes.dashboard);
    } catch (e) {
      // Handle error if needed
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Failed to switch user: $e'),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  String _formatGender(String? sex) {
    if (sex == null || sex.isEmpty) return 'Not specified';
    return sex[0].toUpperCase() + sex.substring(1).toLowerCase();
  }
}
