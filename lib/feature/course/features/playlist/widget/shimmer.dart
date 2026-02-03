import 'package:flutter/material.dart';
import 'package:peace_radio/feature/course/utils/helper/shimmer.dart';

class PlaylistShimmer extends StatelessWidget {
  const PlaylistShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 5,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('PlayList'),
          bottom: const PreferredSize(
            preferredSize: Size(double.maxFinite, 25),
            child: TabBar(
              isScrollable: true,
              tabAlignment: TabAlignment.start,
              tabs: [
                Tab(child: BoxPlaceHolder(height: 20, width: 100)),
                Tab(child: BoxPlaceHolder(height: 20, width: 100)),
                Tab(child: BoxPlaceHolder(height: 20, width: 100)),
                Tab(child: BoxPlaceHolder(height: 20, width: 100)),
                Tab(child: BoxPlaceHolder(height: 20, width: 100)),
              ],
            ),
          ),
        ),
        body: const TabBarView(
          children: [
            PlaylistTabViewShimmer(),
            PlaylistTabViewShimmer(),
            PlaylistTabViewShimmer(),
            PlaylistTabViewShimmer(),
            PlaylistTabViewShimmer(),
          ],
        ),
      ),
    );
  }
}

class PlaylistTabViewShimmer extends StatelessWidget {
  const PlaylistTabViewShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      shrinkWrap: true,
      padding: const EdgeInsets.all(12),
      separatorBuilder: (context, index) => const SizedBox(height: 10),
      itemBuilder: (context, index) => const BoxPlaceHolder(height: 100, width: double.maxFinite),
      itemCount: 10,
    );
  }
}
