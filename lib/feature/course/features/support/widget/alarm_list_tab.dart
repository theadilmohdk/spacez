// import 'package:flutter/material.dart';
// import 'package:peace_radio/feature/course/features/support/model/study_planner_model.dart';
// import 'package:peace_radio/feature/course/features/support/model/study_planner_type_model.dart';
// import 'alarm_card.dart';
//
// class AlarmListTabWidget extends StatelessWidget {
//   final List<StudyPlannerModel> planners;
//   final String type;
//   final List<StudyPlannerTypeModel> types;
//
//   const AlarmListTabWidget({
//     super.key,
//     required this.planners,
//     required this.type,
//     required this.types,
//   });
//
//   @override
//   Widget build(BuildContext context) {
//
//   }
//
//   IconData _getTabIcon(String type) {
//     switch (type) {
//       case 'reminder_call':
//         return Icons.call;
//       case 'alarm':
//         return Icons.alarm;
//       case 'notification':
//         return Icons.notifications_active;
//       case 'sms':
//         return Icons.phone_android;
//       case 'email':
//         return Icons.email;
//       case 'whatsApp':
//         return Icons.chat;
//       default:
//         return Icons.alarm;
//     }
//   }
//
//   String _getTabTitle(String type) {
//     switch (type) {
//       case 'reminder_call':
//         return 'Reminder Call';
//       case 'alarm':
//         return 'Alarm';
//       case 'notification':
//         return 'Notifications';
//       case 'sms':
//         return 'SMS Alerts';
//       case 'email':
//         return 'Email Alerts';
//       case 'whatsApp':
//         return 'WhatsApp Alerts';
//       default:
//         return 'Notifications';
//     }
//   }
// }
