import 'package:flutter/material.dart';
import 'package:peace_radio/common/helper/helper.dart';
import 'package:peace_radio/core/theme/app_colors.dart';
import 'package:peace_radio/feature/schedule/widget/schedule_details_bottom_sheet.dart';

class ScheduleEvent {
  final String id;
  final DateTime dateTime;
  final String title;
  final String subtitle;
  final IconData icon;
  final Color iconColor;

  ScheduleEvent({
    required this.id,
    required this.dateTime,
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.iconColor,
  });
}

class ScheduleHome extends StatefulWidget {
  const ScheduleHome({super.key});

  @override
  State<ScheduleHome> createState() => _ScheduleHomeState();
}

class _ScheduleHomeState extends State<ScheduleHome> {
  final ScrollController _scrollController = ScrollController();
  final GlobalKey _listKey = GlobalKey();
  final List<GlobalKey> _itemKeys = [];
  DateTime _currentDisplayDate = DateTime.now();

  List<ScheduleEvent> events = [];

  @override
  void initState() {
    super.initState();
    _generateSampleEvents();
    _scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    _scrollController.removeListener(_onScroll);
    _scrollController.dispose();
    super.dispose();
  }

  void _generateSampleEvents() {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);

    events = [
      // Today's events
      ScheduleEvent(
        id: '1',
        dateTime: today.add(const Duration(hours: 8)),
        title: 'Morning News',
        subtitle: 'Daily news and weather update',
        icon: Icons.newspaper,
        iconColor: Colors.blue,
      ),
      ScheduleEvent(
        id: '2',
        dateTime: today.add(const Duration(hours: 10)),
        title: 'Jazz Hour',
        subtitle: 'Smooth jazz classics and contemporary favorites',
        icon: Icons.music_note,
        iconColor: Colors.purple,
      ),
      ScheduleEvent(
        id: '3',
        dateTime: today.add(const Duration(hours: 12)),
        title: 'Lunch Talk',
        subtitle: 'Interviews with local personalities',
        icon: Icons.mic,
        iconColor: Colors.orange,
      ),
      ScheduleEvent(
        id: '4',
        dateTime: today.add(const Duration(hours: 15)),
        title: 'Tech Talk',
        subtitle: 'Latest technology trends and gadget reviews',
        icon: Icons.computer,
        iconColor: Colors.green,
      ),
      ScheduleEvent(
        id: '5',
        dateTime: today.add(const Duration(hours: 18)),
        title: 'Evening Classical',
        subtitle: 'Classical music for relaxation',
        icon: Icons.piano,
        iconColor: Colors.indigo,
      ),

      // Tomorrow's events
      ScheduleEvent(
        id: '6',
        dateTime: today.add(const Duration(days: 1, hours: 7)),
        title: 'Wake Up Show',
        subtitle: 'Start your day with energy and motivation',
        icon: Icons.wb_sunny,
        iconColor: Colors.yellow,
      ),
      ScheduleEvent(
        id: '7',
        dateTime: today.add(const Duration(days: 1, hours: 9)),
        title: 'Health & Wellness',
        subtitle: 'Tips for healthy living and fitness',
        icon: Icons.favorite,
        iconColor: Colors.red,
      ),
      ScheduleEvent(
        id: '8',
        dateTime: today.add(const Duration(days: 1, hours: 14)),
        title: 'Sports Update',
        subtitle: 'Latest sports news and match updates',
        icon: Icons.sports_soccer,
        iconColor: Colors.green,
      ),

      // Day after tomorrow
      ScheduleEvent(
        id: '9',
        dateTime: today.add(const Duration(days: 2, hours: 8)),
        title: 'Business Hour',
        subtitle: 'Market updates and financial news',
        icon: Icons.business,
        iconColor: Colors.teal,
      ),
      ScheduleEvent(
        id: '10',
        dateTime: today.add(const Duration(days: 2, hours: 16)),
        title: 'Culture Show',
        subtitle: 'Exploring local arts and culture',
        icon: Icons.theater_comedy,
        iconColor: Colors.pink,
      ),
    ];

    // Create keys for each item
    _itemKeys.clear();
    for (int i = 0; i < events.length; i++) {
      _itemKeys.add(GlobalKey());
    }

    // Set initial date
    if (events.isNotEmpty) {
      _currentDisplayDate = events.first.dateTime;
    }
  }

  void _onScroll() {
    if (!_scrollController.hasClients) return;

    final RenderBox? listRenderBox =
        _listKey.currentContext?.findRenderObject() as RenderBox?;
    if (listRenderBox == null) return;

    final double scrollOffset = _scrollController.offset;
    final double viewportHeight = _scrollController.position.viewportDimension;

    // Find which item is most visible in the viewport center
    DateTime? mostVisibleDate;
    double maxVisibility = 0;

    for (int i = 0; i < _itemKeys.length; i++) {
      final RenderBox? itemRenderBox =
          _itemKeys[i].currentContext?.findRenderObject() as RenderBox?;
      if (itemRenderBox == null) continue;

      final Offset itemPosition = itemRenderBox.localToGlobal(
        Offset.zero,
        ancestor: listRenderBox,
      );

      final double itemTop = itemPosition.dy + scrollOffset;
      final double itemBottom = itemTop + itemRenderBox.size.height;
      final double viewportCenter = scrollOffset + (viewportHeight / 2);

      // Calculate visibility percentage
      double visibility = 0;
      if (itemTop <= viewportCenter && itemBottom >= viewportCenter) {
        visibility = 1.0;
      } else if (itemTop < scrollOffset + viewportHeight &&
          itemBottom > scrollOffset) {
        final double visibleHeight =
            (itemBottom.clamp(scrollOffset, scrollOffset + viewportHeight) -
                    itemTop.clamp(scrollOffset, scrollOffset + viewportHeight))
                .abs();
        visibility = visibleHeight / itemRenderBox.size.height;
      }

      if (visibility > maxVisibility) {
        maxVisibility = visibility;
        mostVisibleDate = events[i].dateTime;
      }
    }

    if (mostVisibleDate != null &&
        !_isSameDay(mostVisibleDate, _currentDisplayDate)) {
      setState(() {
        _currentDisplayDate = mostVisibleDate!;
      });
    }
  }

  bool _isSameDay(DateTime date1, DateTime date2) {
    return date1.year == date2.year &&
        date1.month == date2.month &&
        date1.day == date2.day;
  }

  String _formatFullDate(DateTime date) {
    const months = [
      'January',
      'February',
      'March',
      'April',
      'May',
      'June',
      'July',
      'August',
      'September',
      'October',
      'November',
      'December',
    ];
    return '${months[date.month - 1]} ${date.day}, ${date.year}';
  }

  String _formatTime(DateTime dateTime) {
    final hour = dateTime.hour;
    final minute = dateTime.minute;
    final amPm = hour >= 12 ? 'PM' : 'AM';
    final displayHour = hour == 0 ? 12 : (hour > 12 ? hour - 12 : hour);

    return '${displayHour.toString().padLeft(2, '0')}:${minute.toString().padLeft(2, '0')} $amPm';
  }

  bool _isCurrentEvent(ScheduleEvent event) {
    final now = DateTime.now();
    final eventStart = event.dateTime;
    final eventEnd = eventStart.add(
      const Duration(hours: 2),
    ); // Assuming 2-hour duration

    return now.isAfter(eventStart) && now.isBefore(eventEnd);
  }

  bool _isUpcomingEvent(ScheduleEvent event) {
    final now = DateTime.now();
    final nextHour = now.add(const Duration(hours: 1));

    return event.dateTime.isAfter(now) && event.dateTime.isBefore(nextHour);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          // Fixed header with current date
          Container(
            width: double.infinity,
            alignment: Alignment.centerLeft,
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: AppColors.primary.withValues(alpha: 0.2),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.1),
                  offset: const Offset(0, 2),
                  blurRadius: 8,
                ),
              ],
            ),
            child: AnimatedSwitcher(
              duration: const Duration(milliseconds: 300),
              child: Text(
                key: ValueKey(_currentDisplayDate.day),
                _formatFullDate(_currentDisplayDate),
                style: const TextStyle(fontSize: 14, color: AppColors.accent),
              ),
            ),
          ),

          // Schedule list
          Expanded(
            child: ListView.builder(
              key: _listKey,
              controller: _scrollController,
              padding: const EdgeInsets.symmetric(vertical: 8),
              itemCount: events.length,
              itemBuilder: (context, index) {
                final event = events[index];
                final isCurrentEvent = _isCurrentEvent(event);
                final isUpcoming = _isUpcomingEvent(event);

                return GestureDetector(
                  onTap: () {
                    Helper.bottomSheet(
                      context: context,
                      child: ScheduleDetailsBottomSheet(
                        schedule: event,
                        isLive: isCurrentEvent,
                        isNext: isUpcoming,
                      ),
                    );
                  },
                  child: Container(
                    key: _itemKeys[index],
                    padding: const EdgeInsets.all(16),
                    margin: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                      border: isCurrentEvent
                          ? Border.all(color: Colors.green, width: 2)
                          : isUpcoming
                          ? Border.all(color: Colors.orange, width: 2)
                          : null,
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.08),
                          offset: const Offset(0, 2),
                          blurRadius: 8,
                        ),
                      ],
                    ),
                    child: Row(
                      children: [
                        // Time column
                        Column(
                          children: [
                            // Icon
                            Stack(
                              children: [
                                Align(
                                  alignment: Alignment.center,
                                  child: Container(
                                    padding: const EdgeInsets.all(12),
                                    decoration: BoxDecoration(
                                      color: event.iconColor.withValues(
                                        alpha: 0.1,
                                      ),
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                    child: Icon(
                                      Icons.alarm,
                                      // event.icon,
                                      color: event.iconColor,
                                      size: 24,
                                    ),
                                  ),
                                ),
                                if (isCurrentEvent)
                                  Align(
                                    alignment: Alignment.topCenter,
                                    child: Container(
                                      margin: const EdgeInsets.only(top: 4),
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 6,
                                        vertical: 2,
                                      ),
                                      decoration: BoxDecoration(
                                        color: Colors.green,
                                        borderRadius: BorderRadius.circular(4),
                                      ),
                                      child: const Text(
                                        'LIVE',
                                        style: TextStyle(
                                          color: Colors.white,
                                          fontSize: 10,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                    ),
                                  )
                                else if (isUpcoming)
                                  Align(
                                    alignment: Alignment.topCenter,
                                    child: Container(
                                      margin: const EdgeInsets.only(top: 4),
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 6,
                                        vertical: 2,
                                      ),
                                      decoration: BoxDecoration(
                                        color: Colors.orange,
                                        borderRadius: BorderRadius.circular(4),
                                      ),
                                      child: const Text(
                                        'NEXT',
                                        style: TextStyle(
                                          color: Colors.white,
                                          fontSize: 10,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                    ),
                                  ),
                              ],
                            ),
                            const SizedBox(height: 8),
                            Text(
                              _formatTime(event.dateTime),
                              style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.bold,
                                color: isCurrentEvent
                                    ? Colors.green
                                    : isUpcoming
                                    ? Colors.orange
                                    : Colors.black87,
                              ),
                            ),
                          ],
                        ),

                        const SizedBox(width: 16),

                        // Content
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                event.title,
                                style: const TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.black87,
                                ),
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                              ),
                              const SizedBox(height: 4),
                              Text(
                                event.subtitle,
                                style: TextStyle(
                                  fontSize: 14,
                                  color: Colors.grey[600],
                                  height: 1.3,
                                ),
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ],
                          ),
                        ),

                        // Arrow icon
                        Icon(
                          Icons.arrow_forward_ios,
                          color: Colors.grey[400],
                          size: 16,
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
