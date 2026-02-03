import 'package:flutter/material.dart';

class NotificationModel {
  final int? id;
  final int notificationId;
  final int moduleId;
  final String title;
  final String body;
  final TimeOfDay time;
  final bool isActive;
  final List<int> days;

  NotificationModel({
    this.id,
    required this.notificationId,
    required this.moduleId,
    required this.title,
    required this.body,
    required this.time,
    this.isActive = false,
    required this.days,
  });
  factory NotificationModel.fromJson(Map<String, dynamic> json) {
    final timeParts = (json['time'] as String).split(':');
    return NotificationModel(
      id: json['id'],
      notificationId: json['notification_id'],
      moduleId: json['module_id'],
      title: json['title'],
      body: json['body'],
      isActive: json['is_active'] == 1,
      time: TimeOfDay(
        hour: int.parse(timeParts[0]),
        minute: int.parse(timeParts[1]),
      ),
      days:
          (json['days'] as String)
              .split(',')
              .where((e) => e.isNotEmpty)
              .map((e) => int.parse(e))
              .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'notification_id': notificationId,
      'module_id': moduleId,
      'title': title,
      'body': body,
      'is_active': isActive ? 1 : 0,
      'time':
          '${time.hour.toString().padLeft(2, '0')}:${time.minute.toString().padLeft(2, '0')}',
      "days": days.join(','),
    };
  }
}
