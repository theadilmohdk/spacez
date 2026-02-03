import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:peace_radio/feature/course/core/theme/app_color.dart';
import 'package:peace_radio/feature/course/core/widget/error_widget.dart';
import 'package:peace_radio/feature/course/features/playlist/view/playlist_screen.dart';
import 'package:peace_radio/feature/course/features/playlist/viewmodel/featured_playlist_provider.dart';
import 'package:peace_radio/feature/course/features/playlist/widget/playlist_tab_view_card.dart';
import 'package:peace_radio/feature/course/features/playlist/widget/shimmer.dart';
import 'package:peace_radio/feature/course/utils/constant/app_strings.dart';

class FeaturedPlaylistTabBarViewWidget extends ConsumerStatefulWidget {
  const FeaturedPlaylistTabBarViewWidget({super.key});

  @override
  ConsumerState createState() => _FeaturedPlaylistTabBarViewWidgetState();
}

class _FeaturedPlaylistTabBarViewWidgetState
    extends ConsumerState<FeaturedPlaylistTabBarViewWidget> {
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_scrollListener);
    Future.microtask(
      () => ref.read(featuredPlaylistProvider.notifier).fetchPlaylists(),
    );
  }

  void _scrollListener() {
    if (_scrollController.position.pixels ==
        _scrollController.position.maxScrollExtent) {
      ref.read(featuredPlaylistProvider.notifier).fetchPlaylists();
    }
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(featuredPlaylistProvider);

    if (state.isLoading && state.playlists.isEmpty) {
      return const PlaylistTabViewShimmer();
    }
    if (state.hasError) {
      return ListView(
        physics: const AlwaysScrollableScrollPhysics(),
        children: [
          SizedBox(height: MediaQuery.of(context).size.height * 0.2),
           MyErrorWidget(
            height: 250,
            error: AppStrings.defaultErrorMessage,
            onRetry: (){
              ref.read(featuredPlaylistProvider.notifier).fetchPlaylists();
            },
          ),
        ],
      );
    }
    if (state.playlists.isEmpty) {
      tabIndicator.value = 1;
      return Center(
        child: Container(
          padding: const EdgeInsets.all(32),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: 80,
                height: 80,
                decoration: BoxDecoration(
                  color: AppColors.secondaryGrey.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(40),
                ),
                child: const Icon(
                  Icons.playlist_play,
                  size: 40,
                  color: AppColors.secondaryGrey,
                ),
              ),
              const SizedBox(height: 24),
              const Text(
                'No Playlists Available',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF2D3748),
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'Featured playlists will appear here once they are added.',
                style: TextStyle(fontSize: 14, color: Colors.grey.shade600),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      );
    }
    return ListView.builder(
      padding: const EdgeInsets.all(12),
      shrinkWrap: true,
      controller: _scrollController,
      itemCount: state.playlists.length,
      itemBuilder: (context, index) {
        return PlaylistTabViewCard(playlist: state.playlists[index]);
      },
    );
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }
}
