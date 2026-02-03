import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:peace_radio/feature/course/core/service/native_helper.dart';
import 'package:peace_radio/feature/course/core/theme/app_color.dart';
import 'package:peace_radio/feature/course/features/support/model/study_planner_model.dart';
import 'package:peace_radio/feature/course/features/support/model/study_planner_type_model.dart';
import 'package:peace_radio/feature/course/features/support/repository/support_repository.dart';
import 'package:peace_radio/feature/course/features/support/viewmodel/study_planner.dart';
import 'package:peace_radio/feature/course/utils/constant/assets.dart';
import 'package:peace_radio/feature/course/utils/constant/default.dart';

import 'alarm_bottom_sheet.dart';

class AlarmCard extends StatelessWidget {
  final StudyPlannerModel alarm;
  final List<StudyPlannerTypeModel> type;

  const AlarmCard({super.key, required this.alarm, required this.type});

  @override
  Widget build(BuildContext context) {
    final dayNames = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];

    return InkWell(
      onTap: () {
        Default.defaultBottomSheet(
          context: context,
          initial: 0.9,
          child: AlarmBottomSheet(
            courseId: alarm.courseMaster?.id ?? 0,
            courseName: alarm.courseMaster?.courseName ?? '',
            studyPlanner: alarm,
            type: type,
          ),
        );
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withAlpha(55),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8),
                    color: AppColors.primary.withValues(alpha: 0.2)
                  ),
                  child: _getNotificationIcon(alarm.type ?? ''),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        alarm.courseMaster?.courseName ?? '',
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      Text(
                        alarm.courseMaster?.scholar ?? '',
                        style: const TextStyle(
                          fontSize: 12,
                          color: AppColors.primary,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),

            const SizedBox(height: 5),

            Row(
              children: [
                Icon(Icons.access_time, size: 16, color: Colors.grey[600]),
                const SizedBox(width: 4),
                Text(
                  formatTime(alarm.time??''),
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: AppColors.primary,
                  ),
                ),
                const Spacer(),
                Consumer(
                  builder: (context, ref, child) {
                    return Switch.adaptive(
                      value: true,
                      onChanged: (value) async{
                        showDialog(
                          context: context,
                          builder:
                              (context) => AlertDialog(
                            title: const Text('Delete Alarm'),
                            content: Text(
                              'Are you sure you want to delete the alarm for ${alarm.courseMaster?.courseName}?',
                            ),
                            actions: [
                              TextButton(
                                onPressed: () => Navigator.pop(context),
                                child: const Text('Cancel'),
                              ),
                              TextButton(
                                onPressed: () async {
                                  Navigator.pop(context);
                                  await NativeHelper.removeReminder('${alarm.courseMaster?.id}');
                                  await ref.read(supportRepositoryProvider).deleteStudyPlanner(alarm.id??0);
                                  ref.invalidate(getStudyPlannersProvider);
                                },
                                style: TextButton.styleFrom(foregroundColor: Colors.red),
                                child: const Text('Delete'),
                              ),
                            ],
                          ),
                        );
                      },
                      activeColor: AppColors.primary,
                    );
                  },
                )
              ],
            ),

            if (alarm.days?.split(',') != []) ...[
              const SizedBox(height: 12),
              Wrap(
                spacing: 6,
                children: List.generate(7, (index) {
                  final isSelected = alarm.days
                      ?.split(',')
                      .contains("${index + 1}");
                  return Container(
                    width: 32,
                    height: 32,
                    decoration: BoxDecoration(
                      color:
                          isSelected == true
                              ? AppColors.primary
                              : Colors.grey[200],
                      shape: BoxShape.circle,
                    ),
                    child: Center(
                      child: Text(
                        dayNames[index],
                        style: TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.w600,
                          color:
                              isSelected == true
                                  ? Colors.white
                                  : Colors.grey[600],
                        ),
                      ),
                    ),
                  );
                }),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _getNotificationIcon(String type) {
    switch (type) {
      case 'reminder_call':
        return const Icon(Icons.call);
      case 'alarm':
        return const Icon(Icons.alarm);
      case 'notification':
        return const Icon(Icons.notifications_active);
      case 'sms':
        return const Icon(Icons.phone_android);
      case 'email':
        return const Icon(Icons.email);
      case 'whatsApp':
        return Image.asset(AppAssets.whatsappIconBW);
      default:
        return const Icon(Icons.alarm);
    }
  }

  String formatTime(String time){
    int hour = int.parse(time.split(':')[0]);
    String minute = time.split(':')[1].padLeft(2,'0');
    String period = hour >= 12 ? 'PM' : "AM";
    hour = hour % 12;
    if (hour == 0) hour = 12;
    return "${hour.toString().padLeft(2,'0')}:$minute $period";
  }
}
