import 'dart:io';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

String defaultFullDateFormat(DateTime? date) {
  if (date == null) return '';
  String data = defaultDateFormat(date);
  String time = defaultTimeFormat(date);
  return "$data $time";
}

String defaultDateFormat(DateTime? date) {
  if (date == null) return '';
  List<String> monthNames = [
    'Jan',
    'Feb',
    'Mar',
    'Apr',
    'May',
    'Jun',
    'Jul',
    'Aug',
    'Sep',
    'Oct',
    'Nov',
    'Dec',
  ];

  String day = date.day.toString().padLeft(2, '0');
  String month = monthNames[date.month - 1];
  return "$day-$month-${date.year}";
}

String defaultTimeFormat(DateTime date) {
  int hour = date.hour % 12 == 0 ? 12 : date.hour % 12;
  String hh = hour.toString().padLeft(2, '0');
  String mm = date.minute.toString().padLeft(2, '0');
  String period = date.hour >= 12 ? "PM" : "AM";
  return "$hh:$mm $period";
}

Future<String?> myDatePicker(context) async {
  if (Platform.isAndroid) {
    var date = await showDatePicker(
      context: context,
      firstDate: DateTime(1950),
      initialDate: DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 365)),
    );

    if (date != null) return defaultDateFormat(date);
    return null;
  } else {
    DateTime selectedDate = DateTime.now();

    return await showModalBottomSheet<String>(
      context: context,
      builder: (BuildContext builder) {
        return SafeArea(
          child: SizedBox(
            height: 250,
            child: Column(
              children: [
                SizedBox(
                  height: 200,
                  child: CupertinoDatePicker(
                    mode: CupertinoDatePickerMode.date,
                    initialDateTime: DateTime.now(),
                    minimumDate: DateTime(1950),
                    maximumDate: DateTime.now().add(const Duration(days: 365)),
                    onDateTimeChanged: (DateTime dateTime) {
                      selectedDate = dateTime;
                    },
                  ),
                ),
                CupertinoButton(
                  child: const Text('Done'),
                  onPressed: () {
                    Navigator.pop(context, defaultDateFormat(selectedDate));
                  },
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

Future<Map<String, String>?> myRangeDatePicker(context) async {
  var dates = await showDateRangePicker(
    context: context,
    firstDate: DateTime(2025),
    lastDate: DateTime.now().add(const Duration(days: 365)),
  );
  if (dates != null) {
    return {
      "start": defaultDateFormat(dates.start),
      "end": defaultDateFormat(dates.end),
    };
  }
  return null;
}

class AppFormatter {
  static String date(DateTime? date) {
    return date == null ? '' : DateFormat('dd MMM yyyy').format(date);
  }

  static String time(DateTime? date) {
    return date == null ? '' : DateFormat('hh:mm a').format(date);
  }

  static String formatTimeLine(DateTime? time) {
    if (time == null) return '';
    final now = DateTime.now();
    final difference = now.difference(time);

    if (difference.inMinutes < 1) {
      return 'Just now';
    } else if (difference.inHours < 1) {
      return '${difference.inMinutes}m ago';
    } else if (difference.inDays < 1) {
      return '${difference.inHours}h ago';
    } else if (difference.inDays < 7) {
      return '${difference.inDays}d ago';
    } else {
      return '${time.day}/${time.month}/${time.year}';
    }
  }
}
