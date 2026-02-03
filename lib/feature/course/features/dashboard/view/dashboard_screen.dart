import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:peace_radio/feature/course/core/theme/app_color.dart';
import 'package:peace_radio/feature/course/features/home/view/home_screen.dart';
import 'package:peace_radio/feature/course/features/playlist/view/playlist_screen.dart';
import 'package:peace_radio/feature/course/features/profile/view/profile_screen.dart';
import 'package:peace_radio/feature/course/features/support/view/support_screen.dart';



class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  // static DateTime? lastPressed;

  @override
  Widget build(BuildContext context) {

    ValueNotifier<int> indexNotifier = ValueNotifier<int>(0);

    return ValueListenableBuilder(
      valueListenable: indexNotifier,
      builder: (_, index, __) {
        return Scaffold(
          body: pages[index],
          bottomNavigationBar: BottomAppBar(
            color: Colors.white,
            height: 100,
            child: BottomNavigationBar(
              currentIndex: index,
              onTap: (value) {
                indexNotifier.value = value;
              },
              type: BottomNavigationBarType.fixed,
              backgroundColor: Colors.white,
              selectedItemColor: AppColors.primary,
              showSelectedLabels: false,
              elevation: 0,
              unselectedItemColor: AppColors.accentGrey,
              iconSize: 30,
              unselectedFontSize: 14,
              items: [
                _buildNavItem(Icons.home_outlined, 'Home', 0, index),
                _buildNavItem(Icons.menu_book, 'Playlist', 1, index),
                _buildNavItem(Icons.support_agent, 'Support', 2, index),
                _buildNavItem(CupertinoIcons.person, 'Profile', 3, index),
              ],
            ),
          ),
        );
      },
    );
  }

  static final List<Widget> pages = const [
    HomeScreen(),
    PlaylistScreen(),
    SupportScreen(),
    ProfileScreen(),
  ];

  BottomNavigationBarItem _buildNavItem(
    IconData icon,
    String label,
    int itemIndex,
    int currentIndex,
  ) {
    bool isSelected = itemIndex == currentIndex;

    return BottomNavigationBarItem(
      icon: Stack(
        clipBehavior: Clip.none,
        alignment: Alignment.center,
        children: [
          Icon(icon),
          if (isSelected)
            Positioned(
              bottom: -8,
              child: Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: AppColors.primary,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),
        ],
      ),
      label: label,
    );
  }
}
