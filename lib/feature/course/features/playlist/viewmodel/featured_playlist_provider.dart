import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:peace_radio/feature/course/features/playlist/repository/playlist_repository.dart';
import 'package:peace_radio/feature/course/features/playlist/viewmodel/playlist_state.dart';

final featuredPlaylistProvider = StateNotifierProvider<FeaturedPlaylistNotifier, PlaylistState>((ref) {
    final repository = ref.watch(playlistRepositoryProvider);
    return FeaturedPlaylistNotifier(repository);
  },
);



class FeaturedPlaylistNotifier extends StateNotifier<PlaylistState> {
  final PlaylistRepository _repository;

  FeaturedPlaylistNotifier(this._repository)
      : super(
    PlaylistState(
      playlists: [],
      isLoading: false,
      hasError: false,
      hasMore: true,
      page: 1,
    ),
  );

  Future<void> fetchPlaylists({bool isRefresh = false}) async {
    if (state.isLoading || !state.hasMore) return;

    if (isRefresh) {
      state = state.copyWith(
        playlists: [],
        page: 1,
        hasMore: true,
      );
    }

    state = state.copyWith(isLoading: true, hasError: false);

    final result = await _repository.fetchFeaturedPlaylist(state.page);

    result.when(
      success: (playlists) {
        state = state.copyWith(
          playlists: [...state.playlists, ...playlists],
          isLoading: false,
          page: state.page + 1,
          hasMore: playlists.isNotEmpty,
        );
      },
      failure: (error) {
        state = state.copyWith(
          isLoading: false,
          hasError: true,
        );
      },
    );
  }
}