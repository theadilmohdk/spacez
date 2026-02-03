import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:peace_radio/feature/course/config/api/api_config.dart';
import 'package:peace_radio/feature/course/config/api/error_handling.dart';
import 'package:peace_radio/feature/course/config/dio/dio_client.dart';
import 'package:peace_radio/feature/course/config/dio/dio_errors.dart';
import 'package:peace_radio/feature/course/features/landing/model/on_boaring_model.dart';

final onBoardingRepositoryProvider = Provider((ref) {
  return OnBoardingRepo(ref.watch(dioProvider));
});

class OnBoardingRepo {
  final DioClient _dioClient;

  OnBoardingRepo(this._dioClient);

  Future<Either<List<OnBoardingModel>>> getSplashData() async {
    try {
      final response = await _dioClient.get(path: ApiConfig.landing);
      if (response.statusCode == 200) {
        final data = List<OnBoardingModel>.from(
          response.data['data'].map((e) => OnBoardingModel.fromJson(e)),
        );
        return Either.success(data);
      } else {
        throw Exception('Failed to load data');
      }
    } catch (e) {
      return Either.failure(dioErrorHandler(e));
    }
  }
}
