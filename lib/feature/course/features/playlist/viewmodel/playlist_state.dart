import 'package:peace_radio/feature/course/features/playlist/model/playlist_model.dart';

class PlaylistState {
  final List<PlaylistModel> playlists;
  final bool isLoading;
  final bool hasError;
  final bool hasMore;
  final int page;

  PlaylistState({
    required this.playlists,
    required this.isLoading,
    required this.hasError,
    required this.hasMore,
    required this.page,
  });

  PlaylistState copyWith({
    List<PlaylistModel>? playlists,
    bool? isLoading,
    bool? hasError,
    bool? hasMore,
    int? page,
  }) {
    return PlaylistState(
      playlists: playlists ?? this.playlists,
      isLoading: isLoading ?? this.isLoading,
      hasError: hasError ?? this.hasError,
      hasMore: hasMore ?? this.hasMore,
      page: page ?? this.page,
    );
  }
}
