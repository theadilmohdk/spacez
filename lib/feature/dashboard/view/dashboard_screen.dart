import 'package:flutter/material.dart';
import 'package:peace_radio/common/const/app_assets.dart';
import 'package:peace_radio/core/extension/context.dart';
import 'package:peace_radio/core/theme/app_colors.dart';
import 'package:peace_radio/feature/dashboard/widget/drawer.dart';
import 'package:peace_radio/feature/live/view/live_home.dart';
import 'package:peace_radio/feature/rewind/view/rewind_home.dart';
import 'package:peace_radio/feature/schedule/view/schedule_home.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      initialIndex: 1,
      length: 3,
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          backgroundColor: Colors.white,
          foregroundColor: Colors.black,
          centerTitle: true,
          title: Image.asset(AppAssets.logo, height: context.height * 0.1),
          bottom: PreferredSize(
            preferredSize: const Size.fromHeight(65),
            child: Container(
              color: AppColors.primary,
              child: const TabBar(
                indicatorColor: AppColors.accent,
                dividerHeight: 0,
                indicatorWeight: 4,
                indicatorSize: TabBarIndicatorSize.tab,
                labelStyle: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w500,
                  fontSize: 16,
                ),
                unselectedLabelStyle: TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                ),
                tabs: [
                  Tab(text: 'SCHEDULE'),
                  Tab(text: 'LIVE'),
                  Tab(text: 'REWIND'),
                ],
              ),
            ),
          ),
        ),
        drawer: const HomeDrawer(),
        body: const TabBarView(
          children: [ScheduleHome(), LiveHome(), RewindHome()],
        ),
      ),
    );
  }
}
