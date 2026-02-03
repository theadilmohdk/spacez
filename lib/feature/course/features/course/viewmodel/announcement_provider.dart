import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AnnouncementBadgeNotifier extends StateNotifier<bool> {
  AnnouncementBadgeNotifier() : super(false);

  // static const String _badgeKey = 'announcement_badge_visible';

  // Initialize badge state based on announcements and last seen time
  Future<void> initializeBadgeState(List<Map<String, dynamic>> announcements) async {
    if (announcements.isEmpty) {
      state = false;
      return;
    }

    final prefs = await SharedPreferences.getInstance();
    final lastSeenTimestamp = prefs.getInt('last_seen_announcement_time') ?? 0;
    final lastSeenTime = DateTime.fromMillisecondsSinceEpoch(lastSeenTimestamp);

    // Check if there are any announcements newer than last seen time
    bool hasNewAnnouncements = announcements.any((announcement) {
      final createdAt = DateTime.tryParse(announcement['created_at'] ?? '') ?? DateTime.now();
      return createdAt.isAfter(lastSeenTime);
    });

    state = hasNewAnnouncements;
  }

  // Mark announcements as seen
  Future<void> markAnnouncementsSeen() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt('last_seen_announcement_time', DateTime.now().millisecondsSinceEpoch);
    state = false;
  }

  // Force show badge (useful for testing or manual triggers)
  void showBadge() {
    state = true;
  }

  // Force hide badge
  void hideBadge() {
    state = false;
  }
}

// Provider instance
final announcementBadgeProvider = StateNotifierProvider<AnnouncementBadgeNotifier, bool>((ref) {
  return AnnouncementBadgeNotifier();
});