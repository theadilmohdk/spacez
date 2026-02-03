import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:peace_radio/feature/course/config/api/api_config.dart';
import 'package:peace_radio/feature/course/config/api/error_handling.dart';
import 'package:peace_radio/feature/course/config/dio/dio_client.dart';
import 'package:peace_radio/feature/course/config/dio/dio_errors.dart';
import 'package:peace_radio/feature/course/config/local_database/local_pref.dart';
import 'package:peace_radio/feature/course/features/playlist/model/class_playlist_model.dart';
import 'package:peace_radio/feature/course/features/playlist/model/last_played_course.dart';
import 'package:peace_radio/feature/course/features/playlist/model/playlist_course_type.dart';
import 'package:peace_radio/feature/course/features/playlist/model/playlist_model.dart';
import 'package:peace_radio/feature/course/features/playlist/model/saved_playlist_model.dart';

final playlistRepositoryProvider = Provider<PlaylistRepository>((ref) {
  return PlaylistRepository(ref.watch(dioProvider));
});

class PlaylistRepository {
  final DioClient _dioClient;

  PlaylistRepository(this._dioClient);

  Future<Either<List<PlaylistModel>>> fetchPlaylist(
    String type,
    int page,
  ) async {
    try {
      final res = await _dioClient.get(path: ApiConfig.getPlaylist(type, page));
      if (res.statusCode == 200) {
        List courses = res.data['data']['courses'];
        final playlist = List<PlaylistModel>.from(
          courses.map((e) => PlaylistModel.fromJson(e)),
        );
        return Either.success(playlist);
      } else {
        throw res;
      }
    } catch (e) {
      return Either.failure(dioErrorHandler(e));
    }
  }

  Future<Either<List<PlaylistModel>>> fetchFeaturedPlaylist(int page) async {
    try {
      final res = await _dioClient.get(
        path: '${ApiConfig.featuredPlaylist}/0',
        queryParameters: {"page": page},
      );
      if (res.statusCode == 200) {
        List courses = res.data['data']['courses'];
        final playlist = List<PlaylistModel>.from(
          courses.map((e) => PlaylistModel.fromJson(e)),
        );
        return Either.success(playlist);
      } else {
        throw res;
      }
    } catch (e) {
      return Either.failure(dioErrorHandler(e));
    }
  }

  Future<Either<List<PlaylistCourseType>>> fetchPlaylistCourseType() async {
    try {
      final res = await _dioClient.get(path: ApiConfig.courseType);
      if (res.statusCode == 200) {
        var list = res.data['data'];

        final courses = List<PlaylistCourseType>.from(
          list.map((e) => PlaylistCourseType.fromJson(e)),
        );

        return Either.success(courses);
      } else {
        throw res;
      }
    } catch (e) {
      return Either.failure(dioErrorHandler(e));
    }
  }

  Future<Either<ClassPlaylistModel>> fetchClassPlaylists(int moduleId) async {
    try {
      final candidateId = await LocalPref.getCandidateId();
      final response = await _dioClient.get(
        path: ApiConfig.getClassPlaylists(candidateId!, moduleId),
      );
      if (response.statusCode == 200) {
        return Either.success(
          ClassPlaylistModel.fromJson(
            response.data['data'] as Map<String, dynamic>,
          ),
        );
      } else {
        throw response;
      }
    } catch (e) {
      return Either.failure(dioErrorHandler(e));
    }
  }

  Future<void> saveMemberPlaylist({
    required int referenceId,
    required int duration,
    required int startAt,
    required int endAt,
    required double speed,
  }) async {
    try {
      final candidateId = await LocalPref.getCandidateId();
      final body = {
        'course_candidate_id': candidateId,
        'courses_reference_id': referenceId,
        'time': "$duration",
        'start_at': startAt,
        'end_at': endAt,
        'speed': speed,
      };
      await _dioClient.post(path: ApiConfig.savePlaylist, data: body);
    } catch (e) {
      // Toast.show(message: dioErrorHandler(e));
      return;
    }
  }

  Future<Either<SavedPlaylistModel>> fetchSavedPlaylist(int moduleId) async {
    try {
      final candidateId = await LocalPref.getCandidateId() ?? '';
      final response = await _dioClient.get(
        path: ApiConfig.getSavedPlaylist(moduleId, candidateId),
      );
      if (response.statusCode == 200) {
        return Either.success(
          SavedPlaylistModel.fromJson(
            response.data['data'] as Map<String, dynamic>,
          ),
        );
      } else {
        throw response;
      }
    } catch (e) {
      return Either.failure(dioErrorHandler(e));
    }
  }

  Future<Either<LastPlayedCourseModel>> getLastPlayedCourse() async {
    try {
      final candidateId = await LocalPref.getCandidateId() ?? '';
      final response = await _dioClient.get(
        path: ApiConfig.lastPlayedCourse(candidateId),
      );
      if (response.statusCode == 200) {
        return Either.success(
          LastPlayedCourseModel.fromJson(
            response.data['data'] as Map<String, dynamic>,
          ),
        );
      } else {
        throw response;
      }
    } catch (e) {
      return Either.failure(dioErrorHandler(e));
    }
  }
}
