// import 'dart:convert';
// import 'dart:io';

// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:peace_radio/feature/course/features/course/view/course_screen.dart';
// import 'package:peace_radio/feature/course/main.dart';
// import 'package:peace_radio/feature/course/utils/helper/toaster.dart';
// import 'package:timezone/timezone.dart' as tz;
// import 'package:timezone/data/latest.dart' as tz;
// import 'package:flutter_local_notifications/flutter_local_notifications.dart';

// class NotificationService {
//   static final FlutterLocalNotificationsPlugin notificationsPlugin = FlutterLocalNotificationsPlugin();

//   // initialize flutter local notification
//   static Future<void> init() async {
//     tz.initializeTimeZones();
//     tz.setLocalLocation(tz.getLocation('Asia/Kolkata'));

//     AndroidInitializationSettings androidInitializationSettings = const AndroidInitializationSettings('@mipmap/ic_launcher');
//     DarwinInitializationSettings darwinInitializationSettings = const DarwinInitializationSettings(
//       requestAlertPermission: true,
//       requestSoundPermission: true,
//     );

//     InitializationSettings initializationSettings = InitializationSettings(
//       android: androidInitializationSettings,
//       iOS: darwinInitializationSettings,
//     );

//     await notificationsPlugin.initialize(
//       initializationSettings,
//       onDidReceiveBackgroundNotificationResponse: notificationTapBackground,
//       onDidReceiveNotificationResponse: _onNotificationReceived,
//     );
//   }

//   // request notification permission
//   static void requestPermission() {
//     if(Platform.isAndroid){
//       notificationsPlugin.resolvePlatformSpecificImplementation<AndroidFlutterLocalNotificationsPlugin>()?.requestNotificationsPermission();
//     }else if(Platform.isIOS){
//       notificationsPlugin.resolvePlatformSpecificImplementation<IOSFlutterLocalNotificationsPlugin>()?.requestPermissions(
//         alert: true,
//         badge: true,
//         sound: true,
//       );
//     }
//   }

//   // notification details
//   static NotificationDetails _notificationDetails() {
//     AndroidNotificationDetails androidNotificationDetails = const AndroidNotificationDetails(
//       'module_channel',
//       'Module Notifications',
//       channelDescription: 'Channel for module notifications',
//       importance: Importance.high,
//       priority: Priority.high,
//       sound: RawResourceAndroidNotificationSound('alarm'),
//       playSound: true,
//     );

//     DarwinNotificationDetails iosNotificationDetails = const DarwinNotificationDetails(
//       presentAlert: true,
//       presentBadge: true,
//       presentSound: true,
//       sound: 'alarm.caf',
//     );

//     return NotificationDetails(
//       android: androidNotificationDetails,
//       iOS: iosNotificationDetails,
//     );
//   }

//   // schedule notification
//   static Future<void> scheduleNotification({
//     required int id,
//     required int moduleId,
//     required String title,
//     required String body,
//     required TimeOfDay scheduledTime,
//     required List<int> days,
//   }) async {
//     for(int day in days) {
//       final tz.TZDateTime scheduledDate = _getInstanceOfDays(scheduledTime,day);

//       await notificationsPlugin.zonedSchedule(
//         id + day,
//         title,
//         body,
//         scheduledDate,
//         _notificationDetails(),
//         androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
//         payload: '{"module_id": $moduleId }',
//         matchDateTimeComponents: DateTimeComponents.dayOfWeekAndTime,
//       );
//     }
//     Toast.show(message: 'Course Planner set');
//   }

//   // get week instance
//   static tz.TZDateTime _getInstanceOfDays(TimeOfDay time, int weekdays){
//     tz.TZDateTime now = tz.TZDateTime.now(tz.local);
//     tz.TZDateTime scheduledDate = tz.TZDateTime(
//       tz.getLocation('Asia/Kolkata'),
//       now.year,
//       now.month,
//       now.day,
//       time.hour,
//       time.minute,
//     );
//     while (scheduledDate.weekday != weekdays) {
//       scheduledDate = scheduledDate.add(const Duration(days: 1));
//     }
//     if(scheduledDate.isBefore(now)) {
//       scheduledDate = scheduledDate.add(const Duration(days: 7));
//     }
//     return scheduledDate;
//   }

//   // Cancel a specific notification
//   static Future<void> cancelNotification(int id) async {
//     await notificationsPlugin.cancel(id);
//   }

//   // Cancel all notifications
//   static Future<void> cancelAllNotifications() async {
//     await notificationsPlugin.cancelAll();
//   }

//   // can handle payloads
//   static Future<void> _onNotificationReceived(NotificationResponse response) async {
//     debugPrint('Received Notification: ${response.payload}');
//     debugPrint('Action ID: ${response.actionId ?? "NULL"}');
//     final json = jsonDecode(response.payload ?? '');
//     Get.toNamed(CourseScreen.route ,arguments: json['module_id']);
//   }
// }