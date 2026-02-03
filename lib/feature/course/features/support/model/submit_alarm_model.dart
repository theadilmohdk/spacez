import 'package:flutter/material.dart';

enum NotificationType { whatsApp, sms, email, notification, alarm }

class SubmitAlarmModel {
  final int candidateId;
  final int courseId;
  final TimeOfDay time;
  final List<int> days;
  final String notificationType;
  final bool isActive;

  SubmitAlarmModel({
    required this.candidateId,
    required this.courseId,
    required this.time,
    required this.days,
    required this.notificationType,
    required this.isActive,
  });

  Map<String, dynamic> toJson() {
    return {
      "course_candidate_id": candidateId,
      "time": '${time.hour}:${time.minute}',
      "course_master_id": courseId,
      "type": notificationType,
      "days": days.join(','),
    };
  }

  SubmitAlarmModel copyWith({
    int? candidateId,
    int? courseId,
    TimeOfDay? time,
    List<int>? days,
    String? notificationType,
    bool? isActive,
  }) {
    return SubmitAlarmModel(
      candidateId: candidateId ?? this.candidateId,
      courseId: courseId ?? this.courseId,
      time: time ?? this.time,
      days: days ?? this.days,
      notificationType: notificationType ?? this.notificationType,
      isActive: isActive ?? this.isActive,
    );
  }
}
