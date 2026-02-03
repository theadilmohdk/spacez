// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:peace_radio/feature/course/config/local_database/notification_db.dart';
// import 'package:peace_radio/feature/course/core/model/notification_model.dart';
// import 'package:peace_radio/feature/course/core/service/notification_service.dart';



// // Provider to get all notifications
// final allNotificationsProvider = FutureProvider.autoDispose<List<NotificationModel>>((ref) async {
//   final db = ref.watch(notificationDbProvider);
//   return await db.getAllNotifications();
// });

// // Provider for notification state
// class NotificationStateNotifier extends StateNotifier<AsyncValue<List<NotificationModel>>> {
//   final NotificationDb _db;

//   NotificationStateNotifier(this._db) : super(const AsyncValue.loading()) {
//     _loadAllNotifications();
//   }

//   Future<void> _loadAllNotifications() async {
//     try {
//       state = const AsyncValue.loading();
//       final notifications = await _db.getAllNotifications();
//       state = AsyncValue.data(notifications);
//     } catch (e, st) {
//       state = AsyncValue.error(e, st);
//     }
//   }

//   // Schedule a new notification
//   Future<void> scheduleNotification({
//     required int moduleId,
//     required String title,
//     required String body,
//     required TimeOfDay time,
//     required List<int> days,
//   }) async {
//     try {

//       // Create notification model
//       final notification = NotificationModel(
//         notificationId: moduleId,
//         moduleId: moduleId,
//         title: title,
//         body: body,
//         time: time,
//         days: days,
//         isActive: true
//       );

//       // Schedule notification using NotificationService
//       await NotificationService.scheduleNotification(
//         id: moduleId,
//         moduleId: moduleId,
//         title: title,
//         body: body,
//         scheduledTime: time,
//         days: days,
//       );

//       // Save to database
//       await _db.saveNotificationIfNotExists(notification);

//       // Reload notifications
//       await _loadAllNotifications();
//     } catch (e) {
//       state = AsyncValue.error(e, StackTrace.current);
//     }
//   }

//   // Update an existing notification
//   Future<void> updateNotification({
//     required NotificationModel oldNotification,
//     required String title,
//     required String body,
//     required TimeOfDay time,
//     required List<int> days,
//   }) async {
//     try {
//       // Cancel existing notifications
//       for (int day in days) {
//         await NotificationService.cancelNotification(oldNotification.notificationId + day);
//       }

//       // Create updated notification model
//       final updatedNotification = NotificationModel(
//         notificationId: oldNotification.notificationId,
//         moduleId: oldNotification.moduleId,
//         title: title,
//         body: body,
//         time: time,
//         days: days,
//         isActive: oldNotification.isActive
//       );

//       // Schedule new notifications
//       await NotificationService.scheduleNotification(
//         id: oldNotification.notificationId,
//         moduleId: oldNotification.moduleId,
//         title: title,
//         body: body,
//         scheduledTime: time,
//         days: days,
//       );

//       // Update in database
//       await _db.updateNotificationByModuleId(oldNotification.moduleId, updatedNotification);

//       // Reload notifications
//       await _loadAllNotifications();
//     } catch (e) {
//       state = AsyncValue.error(e, StackTrace.current);
//     }
//   }

//   // Delete a notification
//   Future<void> deleteNotification(NotificationModel notification, List<int> days) async {
//     try {
//       // Cancel all scheduled notifications
//       for (int day in days) {
//         await NotificationService.cancelNotification(notification.notificationId + day);
//       }

//       // Delete from database
//       await _db.deleteNotificationById(notification.id!);

//       // Reload notifications
//       await _loadAllNotifications();
//     } catch (e) {
//       state = AsyncValue.error(e, StackTrace.current);
//     }
//   }

//   // Toggle notification status
//   Future<void> toggleNotification({
//     required NotificationModel notification,
//     required bool isActive,
//     required List<int> days,
//   }) async {
//     try {
//       if (isActive) {
//         // Re-schedule the notification
//         await NotificationService.scheduleNotification(
//           id: notification.notificationId,
//           moduleId: notification.moduleId,
//           title: notification.title,
//           body: notification.body,
//           scheduledTime: notification.time,
//           days: days,
//         );
//         await
//         _db.updateNotificationByModuleId(
//             notification.moduleId,
//             NotificationModel(
//               notificationId: notification.notificationId,
//               moduleId: notification.moduleId,
//               title: notification.title,
//               body: notification.body,
//               time: notification.time,
//               days: days,
//               isActive: true,
//             )
//         );
//       } else {
//         // Cancel the notification
//         for (int day in days) {
//           await NotificationService.cancelNotification(notification.notificationId + day);
//         }
//         await _db.updateNotificationByModuleId(
//           notification.moduleId,
//           NotificationModel(
//             notificationId: notification.notificationId,
//             moduleId: notification.moduleId,
//             title: notification.title,
//             body: notification.body,
//             time: notification.time,
//             days: days,
//             isActive: false,
//           )
//         );
//       }

//       // No need to update the database as the notification still exists
//       // Just in a different state (active/inactive)

//       // Reload notifications
//       await _loadAllNotifications();
//     } catch (e) {
//       state = AsyncValue.error(e, StackTrace.current);
//     }
//   }

//   Future<void> cancelAllNotifications()async{
//     await _db.deleteDatabase();
//     await NotificationService.cancelAllNotifications();
//     _loadAllNotifications();
//   }
// }

// // Provider for notification state notifier
// final notificationStateProvider = StateNotifierProvider.autoDispose<NotificationStateNotifier, AsyncValue<List<NotificationModel>>>(
//       (ref) => NotificationStateNotifier(ref.watch(notificationDbProvider)),
// );

// final selectedDaysProvider = StateProvider<List<int>>((ref) => []);