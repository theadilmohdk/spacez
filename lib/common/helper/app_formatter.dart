import 'package:intl/intl.dart';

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
