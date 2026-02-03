import 'package:flutter/material.dart';
import 'package:peace_radio/common/helper/app_formatter.dart';
import 'package:peace_radio/common/helper/helper.dart';
import 'package:peace_radio/core/theme/app_colors.dart';
import 'package:peace_radio/feature/notification/widget/notification_card.dart';

class NotificationScreen extends StatelessWidget {
  const NotificationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Notifications')),
      body: SafeArea(
        top: false,
        child: ListView.builder(
          padding: const EdgeInsets.symmetric(vertical: 8),
          itemCount: _notifications.length,
          itemBuilder: (context, index) {
            return NotificationCard(
              notification: _notifications[index],
              onTap: () {
                _showNotificationDetails(
                  notification: _notifications[index],
                  context: context,
                );
              },
              onMediaAction: (notification) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text('Media action for: ${notification.title}'),
                  ),
                );
              },
            );
          },
        ),
      ),
    );
  }

  void _showNotificationDetails({
    required NotificationModel notification,
    required BuildContext context,
  }) {
    Helper.bottomSheet(
      context: context,
      child: Column(
        spacing: 10,
        children: [
          const Icon(
            Icons.notifications_active_outlined,
            color: AppColors.primary,
            size: 35,
          ),
          const SizedBox(height: 5),
          Text(
            notification.title,
            style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
            decoration: BoxDecoration(
              color: Colors.grey.shade100,
              borderRadius: BorderRadius.circular(5),
            ),
            child: Text(
              notification.body,
              style: const TextStyle(fontSize: 16),
            ),
          ),

          if (notification.type == NotificationType.youtube)
            ListTile(
              leading: const Icon(Icons.play_arrow),
              title: Text(notification.mediaUrl ?? ''),
              trailing: TextButton(onPressed: () {}, child: const Text('Play')),
            ),
          if (notification.type == NotificationType.audio)
            ListTile(
              leading: const Icon(Icons.play_arrow),
              title: Text(notification.mediaUrl ?? ''),
              trailing: TextButton(onPressed: () {}, child: const Text('Play')),
            ),
          if (notification.type == NotificationType.image) ...[
            Image.network(notification.mediaUrl ?? ''),
            Align(
              alignment: Alignment.centerRight,
              child: TextButton(
                onPressed: () {},
                child: const Text('Download'),
              ),
            ),
          ],

          Align(
            alignment: Alignment.centerRight,
            child: Text(
              AppFormatter.formatTimeLine(notification.sentTime),
              style: const TextStyle(fontStyle: FontStyle.italic),
            ),
          ),
        ],
      ),
    );
  }
}

final _notifications = [
  NotificationModel(
    id: '1',
    title: 'New Episode Available',
    body:
        'Check out our latest podcast episode about technology trends in 2025.',
    sentTime: DateTime.now().subtract(const Duration(minutes: 30)),
    type: NotificationType.text,
  ),
  NotificationModel(
    id: '2',
    title: 'Live Stream Starting',
    body: 'Join us for a live discussion about climate change solutions.',
    sentTime: DateTime.now().subtract(const Duration(hours: 2)),
    type: NotificationType.youtube,
    mediaUrl: 'https://youtube.com/watch?v=example',
  ),
  NotificationModel(
    id: '3',
    title: 'Morning Meditation',
    body: 'Start your day with this calming 10-minute guided meditation.',
    sentTime: DateTime.now().subtract(const Duration(hours: 5)),
    type: NotificationType.audio,
    mediaUrl: 'https://example.com/audio.mp3',
  ),
  NotificationModel(
    id: '4',
    title: 'Today\'s Schedule',
    body:
        'Here\'s your programming schedule for today. Save it for quick reference!',
    sentTime: DateTime.now().subtract(const Duration(days: 1)),
    type: NotificationType.image,
    mediaUrl: 'https://picsum.photos/400/300',
    thumbnailUrl: 'https://picsum.photos/400/300',
  ),
];
