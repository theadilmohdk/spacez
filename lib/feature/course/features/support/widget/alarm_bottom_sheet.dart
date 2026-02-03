// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:peace_radio/feature/course/core/service/native_helper.dart';
// import 'package:peace_radio/feature/course/core/theme/app_color.dart';
// import 'package:peace_radio/feature/course/core/widget/my_button.dart';
// import 'package:peace_radio/feature/course/features/support/model/study_planner_model.dart';
// import 'package:peace_radio/feature/course/features/support/model/study_planner_type_model.dart';
// import 'package:peace_radio/feature/course/features/support/repository/support_repository.dart';
// import 'package:peace_radio/feature/course/features/support/viewmodel/study_planner.dart';
// import 'package:peace_radio/feature/course/utils/constant/assets.dart';

// class AlarmBottomSheet extends StatefulWidget {
//   final int courseId;
//   final String courseName;
//   final StudyPlannerModel? studyPlanner;
//   final List<StudyPlannerTypeModel> type;

//   const AlarmBottomSheet({
//     super.key,
//     required this.courseId,
//     required this.courseName,
//     this.studyPlanner,
//     required this.type,
//   });

//   @override
//   State<AlarmBottomSheet> createState() => _AlarmBottomSheetState();
// }

// class _AlarmBottomSheetState extends State<AlarmBottomSheet> {
//   String? selectedNotificationType = 'notification';
//   List<StudyPlannerTypeModel> notificationTypes = [];
//   TimeOfDay selectedTime = TimeOfDay.now();
//   Set<int> selectedDays = {1, 2, 3, 4, 5, 6, 7};
//   String courseName = '';
//   int courseId = 0;

//   @override
//   void initState() {
//     getInitialValue();
//     super.initState();
//   }

//   void getInitialValue() {
//     if (widget.studyPlanner != null) {
//       final time = widget.studyPlanner?.time?.split(':');
//       final days =
//           widget.studyPlanner?.days
//               ?.split(',')
//               .map((e) => int.parse(e))
//               .toSet();
//       final type = widget.studyPlanner?.type;
//       setState(() {
//         selectedTime = TimeOfDay(
//           hour: int.parse(time?.first ?? ""),
//           minute: int.parse(time?[1] ?? ''),
//         );
//         selectedDays = days ?? {};
//         courseId = widget.courseId;
//         courseName = widget.courseName;
//         notificationTypes = widget.type;
//         selectedNotificationType = type?? 'alarm';
//       });
//     } else {
//       setState(() {
//         notificationTypes = widget.type;
//         courseId = widget.courseId;
//         courseName = widget.courseName;
//       });
//     }
//   }

//   final List<String> dayNames = [
//     'Monday',
//     'Tuesday',
//     'Wednesday',
//     'Thursday',
//     'Friday',
//     'Saturday',
//     'Sunday',
//   ];

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       height: MediaQuery.of(context).size.height * 0.8,
//       decoration: const BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.only(
//           topLeft: Radius.circular(20),
//           topRight: Radius.circular(20),
//         ),
//       ),
//       child: Column(
//         children: [
//           // Handle bar
//           Container(
//             width: 40,
//             height: 4,
//             margin: const EdgeInsets.symmetric(vertical: 12),
//             decoration: BoxDecoration(
//               color: Colors.grey[300],
//               borderRadius: BorderRadius.circular(2),
//             ),
//           ),

//           // Header
//           Padding(
//             padding: const EdgeInsets.symmetric(horizontal: 20),
//             child: Row(
//               children: [
//                 Expanded(
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       const Text(
//                         'Set Study Alarm',
//                         style: TextStyle(
//                           fontSize: 20,
//                           fontWeight: FontWeight.bold,
//                           color: AppColors.primary,
//                         ),
//                       ),
//                       Text(
//                         widget.courseName,
//                         style: TextStyle(fontSize: 14, color: Colors.grey[600]),
//                       ),
//                     ],
//                   ),
//                 ),
//                 IconButton(
//                   onPressed: () => Navigator.pop(context),
//                   icon: const Icon(Icons.close),
//                 ),
//               ],
//             ),
//           ),

//           Expanded(
//             child: SingleChildScrollView(
//               padding: const EdgeInsets.all(20),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   // Time Selection
//                   _buildSectionTitle('Select Time'),
//                   const SizedBox(height: 12),
//                   GestureDetector(
//                     onTap: _selectTime,
//                     child: Container(
//                       width: double.infinity,
//                       padding: const EdgeInsets.all(16),
//                       decoration: BoxDecoration(
//                         border: Border.all(color: Colors.grey[300]!),
//                         borderRadius: BorderRadius.circular(12),
//                       ),
//                       child: Row(
//                         children: [
//                           const Icon(
//                             Icons.access_time,
//                             color: AppColors.primary,
//                           ),
//                           const SizedBox(width: 12),
//                           Text(
//                             formatTime(selectedTime),
//                             style: const TextStyle(
//                               fontSize: 18,
//                               fontWeight: FontWeight.w600,
//                             ),
//                           ),
//                           const Spacer(),
//                           Icon(
//                             Icons.keyboard_arrow_down,
//                             color: Colors.grey[400],
//                           ),
//                         ],
//                       ),
//                     ),
//                   ),

//                   const SizedBox(height: 15),

//                   // Days Selection
//                   _buildSectionTitle('Select Days'),
//                   const SizedBox(height: 12),
//                   Wrap(
//                     spacing: 8,
//                     runSpacing: 8,
//                     children: List.generate(7, (index) {
//                       final isSelected = selectedDays.contains(
//                         index + 1,
//                       ); // API uses 1-7 for days
//                       return GestureDetector(
//                         onTap: () {
//                           setState(() {
//                             if (isSelected) {
//                               selectedDays.remove(index + 1);
//                             } else {
//                               selectedDays.add(index + 1);
//                             }
//                           });
//                         },
//                         child: Container(
//                           padding: const EdgeInsets.symmetric(
//                             horizontal: 16,
//                             vertical: 12,
//                           ),
//                           decoration: BoxDecoration(
//                             color:
//                                 isSelected
//                                     ? AppColors.primary
//                                     : Colors.grey[100],
//                             borderRadius: BorderRadius.circular(20),
//                             border: Border.all(
//                               color:
//                                   isSelected
//                                       ? AppColors.primary
//                                       : Colors.grey[300]!,
//                             ),
//                           ),
//                           child: Text(
//                             dayNames[index].substring(0, 3),
//                             style: TextStyle(
//                               color: isSelected ? Colors.white : Colors.black87,
//                               fontWeight: FontWeight.w600,
//                             ),
//                           ),
//                         ),
//                       );
//                     }),
//                   ),

//                   const SizedBox(height: 24),

//                   // Notification Type Selection
//                   _buildSectionTitle('Notification Type'),
//                   const SizedBox(height: 12),
//                   Column(
//                     children:
//                         notificationTypes.map((type) {
//                           return Container(
//                             margin: const EdgeInsets.only(bottom: 8),
//                             decoration: BoxDecoration(
//                               border: Border.all(
//                                 color:
//                                     selectedNotificationType == type.value
//                                         ? AppColors.primary
//                                         : Colors.grey[300]!,
//                               ),
//                               borderRadius: BorderRadius.circular(12),
//                             ),
//                             child: RadioListTile<String>(
//                               title: Row(
//                                 children: [
//                                   _getNotificationIcon(type.value ?? ''),
//                                   const SizedBox(width: 12),
//                                   Text(_getNotificationTitle(type.value ?? '')),
//                                 ],
//                               ),
//                               value: type.value ?? '',
//                               groupValue: selectedNotificationType,
//                               onChanged: (value) {
//                                 setState(() {
//                                   selectedNotificationType = value!;
//                                 });
//                               },
//                               activeColor: AppColors.primary,
//                             ),
//                           );
//                         }).toList(),
//                   ),

//                   const SizedBox(height: 10),
//                 ],
//               ),
//             ),
//           ),

//           // Submit Button
//           Consumer(
//             builder: (context, ref, child) {
//               return MyButton(
//                 onTap: () async {
//                   await NativeHelper.setReminder(
//                     moduleId: '${widget.courseId}',
//                     reminderTime: selectedTime.format(context),
//                     title: widget.courseName,
//                     description: "ക്ലാസ് കേൾക്കാനും ക്ലാസ് ടെസ്റ്റ് പൂർത്തിയാക്കാനും ശ്രദ്ധിക്കുമല്ലോ.",
//                     days: selectedDays.toList()
//                   );
//                   await ref.read(supportRepositoryProvider).createStudyPlanner(
//                     courseMasterId: widget.courseId,
//                     time: selectedTime.format(context),
//                     type: selectedNotificationType!,
//                     days: selectedDays.join(',').toString(),
//                   );
//                   ref.invalidate(getStudyPlannersProvider);
//                 },
//                 label: 'Set Study Planner',
//               );
//             },
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _buildSectionTitle(String title) {
//     return Text(
//       title,
//       style: const TextStyle(
//         fontSize: 16,
//         fontWeight: FontWeight.w600,
//         color: Colors.black87,
//       ),
//     );
//   }

//   Widget _getNotificationIcon(String type) {
//     switch (type) {
//       case 'reminder_call':
//         return const Icon(Icons.call, color: AppColors.primary);
//       case 'alarm':
//         return const Icon(Icons.alarm, color: AppColors.primary);
//       case 'notification':
//         return const Icon(Icons.notifications_active, color: AppColors.primary);
//       case 'sms':
//         return const Icon(Icons.phone_android, color: AppColors.primary);
//       case 'email':
//         return const Icon(Icons.email, color: AppColors.primary);
//       case 'whatsApp':
//         return Image.asset(
//           AppAssets.whatsappIconBW,
//           height: 24,
//           width: 24,
//           color: AppColors.primary,
//         );
//       default:
//         return const Icon(Icons.alarm, color: AppColors.primary);
//     }
//   }

//   String _getNotificationTitle(String type) {
//     switch (type) {
//       case 'reminder_call':
//         return 'Reminder Call';
//       case 'alarm':
//         return 'Alarm';
//       case 'notification':
//         return 'Notification';
//       case 'sms':
//         return 'SMS';
//       case 'email':
//         return 'Email';
//       case 'whatsApp':
//         return 'WhatsApp';
//       default:
//         return 'Notification';
//     }
//   }

//   Future<void> _selectTime() async {
//     final TimeOfDay? picked = await showTimePicker(
//       context: context,
//       initialTime: selectedTime,
//       builder: (context, child) {
//         return Localizations.override(
//           context: context,
//           locale: const Locale('en', 'US'),
//           child: Theme(
//             data: Theme.of(context).copyWith(
//               colorScheme: const ColorScheme.light(primary: AppColors.primary),
//             ),
//             child: child!,
//           ),
//         );
//       },
//     );
//     if (picked != null && picked != selectedTime) {
//       setState(() {
//         selectedTime = picked;
//       });
//     }
//   }


//   String formatTime(TimeOfDay time){
//     int hour = time.hour;
//     String minute = time.minute.toString().padLeft(2,'0');
//     String period = hour >= 12 ? 'PM' : "AM";
//     hour = hour % 12;
//     if (hour == 0) hour = 12;
//     return "${hour.toString().padLeft(2,'0')}:$minute $period";
//   }
// }


import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:peace_radio/feature/course/core/service/native_helper.dart';
import 'package:peace_radio/feature/course/core/theme/app_color.dart';
import 'package:peace_radio/feature/course/core/widget/my_button.dart';
import 'package:peace_radio/feature/course/features/support/model/study_planner_model.dart';
import 'package:peace_radio/feature/course/features/support/model/study_planner_type_model.dart';
import 'package:peace_radio/feature/course/features/support/repository/support_repository.dart';
import 'package:peace_radio/feature/course/features/support/viewmodel/study_planner.dart';
import 'package:peace_radio/feature/course/utils/constant/assets.dart';

class AlarmBottomSheet extends StatefulWidget {
  final int courseId;
  final String courseName;
  final StudyPlannerModel? studyPlanner;
  final List<StudyPlannerTypeModel> type;

  const AlarmBottomSheet({
    super.key,
    required this.courseId,
    required this.courseName,
    this.studyPlanner,
    required this.type,
  });

  @override
  State<AlarmBottomSheet> createState() => _AlarmBottomSheetState();
}

class _AlarmBottomSheetState extends State<AlarmBottomSheet> {
  String? selectedNotificationType = 'notification';
  List<StudyPlannerTypeModel> notificationTypes = [];
  TimeOfDay selectedTime = TimeOfDay.now();
  Set<int> selectedDays = {1, 2, 3, 4, 5, 6, 7};
  String courseName = '';
  int courseId = 0;

  @override
  void initState() {
    getInitialValue();
    super.initState();
  }

  void getInitialValue() {
    if (widget.studyPlanner != null) {
      final time = widget.studyPlanner?.time?.split(':');
      final days =
          widget.studyPlanner?.days
              ?.split(',')
              .map((e) => int.parse(e))
              .toSet();
      final type = widget.studyPlanner?.type;
      setState(() {
        selectedTime = TimeOfDay(
          hour: int.parse(time?.first ?? ""),
          minute: int.parse(time?[1] ?? ''),
        );
        selectedDays = days ?? {};
        courseId = widget.courseId;
        courseName = widget.courseName;
        notificationTypes = widget.type;
        selectedNotificationType = type ?? 'alarm';
      });
    } else {
      setState(() {
        notificationTypes = widget.type;
        courseId = widget.courseId;
        courseName = widget.courseName;
      });
    }
  }

  final List<String> dayNames = [
    'Monday',
    'Tuesday',
    'Wednesday',
    'Thursday',
    'Friday',
    'Saturday',
    'Sunday',
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      height: MediaQuery.of(context).size.height * 0.8,
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(20),
          topRight: Radius.circular(20),
        ),
      ),
      child: Column(
        children: [
          // Handle bar
          Container(
            width: 40,
            height: 4,
            margin: const EdgeInsets.symmetric(vertical: 12),
            decoration: BoxDecoration(
              color: Colors.grey[300],
              borderRadius: BorderRadius.circular(2),
            ),
          ),

          // Header
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Set Study Alarm',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: AppColors.primary,
                        ),
                      ),
                      Text(
                        widget.courseName,
                        style: TextStyle(fontSize: 14, color: Colors.grey[600]),
                      ),
                    ],
                  ),
                ),
                IconButton(
                  onPressed: () => Navigator.pop(context),
                  icon: const Icon(Icons.close),
                ),
              ],
            ),
          ),

          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Time Selection
                  _buildSectionTitle('Select Time'),
                  const SizedBox(height: 12),
                  GestureDetector(
                    onTap: _selectTime,
                    child: Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        border: Border.all(color: Colors.grey[300]!),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Row(
                        children: [
                          const Icon(
                            Icons.access_time,
                            color: AppColors.primary,
                          ),
                          const SizedBox(width: 12),
                          Text(
                            formatTime(selectedTime),
                            style: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          const Spacer(),
                          Icon(
                            Icons.keyboard_arrow_down,
                            color: Colors.grey[400],
                          ),
                        ],
                      ),
                    ),
                  ),

                  const SizedBox(height: 15),

                  // Days Selection
                  _buildSectionTitle('Select Days'),
                  const SizedBox(height: 12),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: List.generate(7, (index) {
                      final isSelected = selectedDays.contains(
                        index + 1,
                      );
                      return GestureDetector(
                        onTap: () {
                          setState(() {
                            if (isSelected) {
                              selectedDays.remove(index + 1);
                            } else {
                              selectedDays.add(index + 1);
                            }
                          });
                        },
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 12,
                          ),
                          decoration: BoxDecoration(
                            color:
                                isSelected
                                    ? AppColors.primary
                                    : Colors.grey[100],
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(
                              color:
                                  isSelected
                                      ? AppColors.primary
                                      : Colors.grey[300]!,
                            ),
                          ),
                          child: Text(
                            dayNames[index].substring(0, 3),
                            style: TextStyle(
                              color: isSelected ? Colors.white : Colors.black87,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      );
                    }),
                  ),

                  const SizedBox(height: 24),

                  // Notification Type Selection
                  _buildSectionTitle('Notification Type'),
                  const SizedBox(height: 12),
                  Column(
                    children:
                        notificationTypes.map((type) {
                          return Container(
                            margin: const EdgeInsets.only(bottom: 8),
                            decoration: BoxDecoration(
                              border: Border.all(
                                color:
                                    selectedNotificationType == type.value
                                        ? AppColors.primary
                                        : Colors.grey[300]!,
                              ),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: RadioListTile<String>(
                              title: Row(
                                children: [
                                  _getNotificationIcon(type.value ?? ''),
                                  const SizedBox(width: 12),
                                  Text(_getNotificationTitle(type.value ?? '')),
                                ],
                              ),
                              value: type.value ?? '',
                              groupValue: selectedNotificationType,
                              onChanged: (value) {
                                setState(() {
                                  selectedNotificationType = value!;
                                });
                              },
                              activeColor: AppColors.primary,
                            ),
                          );
                        }).toList(),
                  ),

                  const SizedBox(height: 10),
                ],
              ),
            ),
          ),

          // Submit Button
          Consumer(
            builder: (context, ref, child) {
              return MyButton(
                onTap: () async {
                  // FIXED: Schedule alarm for EACH selected day separately
                  for (int day in selectedDays) {
                    await NativeHelper.setReminder(
                      moduleId: '${widget.courseId}_$day', // Unique ID for each day
                      reminderTime: _getNextAlarmDateTime(day).toIso8601String(), // Proper datetime
                      title: widget.courseName,
                      description: "ക്ലാസ് കേൾക്കാനും ക്ലാസ് ടെസ്റ്റ് പൂർത്തിയാക്കാനും ശ്രദ്ധിക്കുമല്ലോ.",
                      days: [day], // Single day per alarm
                    );
                  }
                  
                  // Save to backend
                  final success = await ref.read(supportRepositoryProvider).createStudyPlanner(
                    courseMasterId: widget.courseId,
                    time: _formatTimeFor24Hour(selectedTime),
                    type: selectedNotificationType!,
                    days: selectedDays.join(',').toString(),
                  );
                  
                  if (success) {
                    ref.invalidate(getStudyPlannersProvider);
                  }
                },
                label: 'Set Study Planner',
              );
            },
          ),
        ],
      ),
    );
  }

  /// FIXED: Calculate next alarm datetime for specific day
  DateTime _getNextAlarmDateTime(int dayOfWeek) {
    final now = DateTime.now();
    int daysToAdd = dayOfWeek - now.weekday;
    
    if (daysToAdd < 0) {
      daysToAdd += 7;
    } else if (daysToAdd == 0) {
      // If it's today, check if the time has passed
      final alarmTime = DateTime(
        now.year,
        now.month,
        now.day,
        selectedTime.hour,
        selectedTime.minute,
      );
      
      if (alarmTime.isBefore(now)) {
        daysToAdd = 7; // Schedule for next week
      }
    }
    
    return DateTime(
      now.year,
      now.month,
      now.day + daysToAdd,
      selectedTime.hour,
      selectedTime.minute,
    );
  }

  /// FIXED: Format time as HH:mm for backend
  String _formatTimeFor24Hour(TimeOfDay time) {
    return '${time.hour.toString().padLeft(2, '0')}:${time.minute.toString().padLeft(2, '0')}';
  }

  Widget _buildSectionTitle(String title) {
    return Text(
      title,
      style: const TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.w600,
        color: Colors.black87,
      ),
    );
  }

  Widget _getNotificationIcon(String type) {
    switch (type) {
      case 'reminder_call':
        return const Icon(Icons.call, color: AppColors.primary);
      case 'alarm':
        return const Icon(Icons.alarm, color: AppColors.primary);
      case 'notification':
        return const Icon(Icons.notifications_active, color: AppColors.primary);
      case 'sms':
        return const Icon(Icons.phone_android, color: AppColors.primary);
      case 'email':
        return const Icon(Icons.email, color: AppColors.primary);
      case 'whatsApp':
        return Image.asset(
          AppAssets.whatsappIconBW,
          height: 24,
          width: 24,
          color: AppColors.primary,
        );
      default:
        return const Icon(Icons.alarm, color: AppColors.primary);
    }
  }

  String _getNotificationTitle(String type) {
    switch (type) {
      case 'reminder_call':
        return 'Reminder Call';
      case 'alarm':
        return 'Alarm';
      case 'notification':
        return 'Notification';
      case 'sms':
        return 'SMS';
      case 'email':
        return 'Email';
      case 'whatsApp':
        return 'WhatsApp';
      default:
        return 'Notification';
    }
  }

  Future<void> _selectTime() async {
    final TimeOfDay? picked = await showTimePicker(
      context: context,
      initialTime: selectedTime,
      builder: (context, child) {
        return Localizations.override(
          context: context,
          locale: const Locale('en', 'US'),
          child: Theme(
            data: Theme.of(context).copyWith(
              colorScheme: const ColorScheme.light(primary: AppColors.primary),
            ),
            child: child!,
          ),
        );
      },
    );
    if (picked != null && picked != selectedTime) {
      setState(() {
        selectedTime = picked;
      });
    }
  }

  String formatTime(TimeOfDay time) {
    int hour = time.hour;
    String minute = time.minute.toString().padLeft(2, '0');
    String period = hour >= 12 ? 'PM' : "AM";
    hour = hour % 12;
    if (hour == 0) hour = 12;
    return "${hour.toString().padLeft(2, '0')}:$minute $period";
  }
}