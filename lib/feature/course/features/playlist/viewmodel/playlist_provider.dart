import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:peace_radio/feature/course/features/playlist/model/class_playlist_model.dart';
import 'package:peace_radio/feature/course/features/playlist/model/last_played_course.dart';
import 'package:peace_radio/feature/course/features/playlist/model/playlist_course_type.dart';
import 'package:peace_radio/feature/course/features/playlist/model/saved_playlist_model.dart';
import 'package:peace_radio/feature/course/features/playlist/repository/playlist_repository.dart';
import 'package:peace_radio/feature/course/features/playlist/viewmodel/playlist_state.dart';

final playlistProvider = StateNotifierProvider.family<PlaylistNotifier, PlaylistState, String>(
      (ref, type) {
    final repository = ref.watch(playlistRepositoryProvider);
    return PlaylistNotifier(repository, type);
  },
);



class PlaylistNotifier extends StateNotifier<PlaylistState> {
  final PlaylistRepository _repository;
  final String type;

  PlaylistNotifier(this._repository, this.type)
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

    final result = await _repository.fetchPlaylist(type, state.page);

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


final playlistCourseTypeProvider = FutureProvider<List<PlaylistCourseType>>((ref) async {
  final repo = ref.watch(playlistRepositoryProvider);
  final result = await repo.fetchPlaylistCourseType();
  return result.when(success: (data) => data, failure: (error) => throw error,);
});

final classPlaylistProvider = FutureProvider.family<ClassPlaylistModel,int>((ref,moduleId) async {
  final repo = ref.watch(playlistRepositoryProvider);
  final result = await repo.fetchClassPlaylists(moduleId);
  return result.when(success: (data) => data, failure: (error) => throw error);
});

final savedPlaylistViewProvider = FutureProvider.family<SavedPlaylistModel,int>((ref,moduleId) async {
  final repo = ref.watch(playlistRepositoryProvider);
  final result = await repo.fetchSavedPlaylist(moduleId);
  return result.when(success: (data) => data, failure: (error) => throw error);
});

final lastPlayedCourseProvider = FutureProvider<LastPlayedCourseModel>((ref) async {
  final repo = ref.watch(playlistRepositoryProvider);
  final result = await repo.getLastPlayedCourse();
  return result.when(success: (data) => data, failure: (error) => throw error);
});
