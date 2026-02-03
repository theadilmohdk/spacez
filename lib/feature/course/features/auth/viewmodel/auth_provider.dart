import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:peace_radio/feature/course/core/service/native_helper.dart';
import 'package:peace_radio/feature/course/features/auth/model/user_register_model.dart';
import 'package:peace_radio/feature/course/features/auth/repository/auth_repo.dart';
import 'package:peace_radio/feature/course/features/auth/viewmodel/auth_state.dart';

final authNotifierProvider = StateNotifierProvider.autoDispose<AuthNotifier, AuthState>((ref) {
      return AuthNotifier(ref.watch(authRepositoryProvider));
});

class AuthNotifier extends StateNotifier<AuthState> {
  final AuthRepository _authRepo;


  AuthNotifier(this._authRepo) : super(AuthInitial());

  Future<void> verifyNumber(String number, String countryCode) async {
    state = AuthLoading();
    final result = await _authRepo.submitNumber(number, countryCode);
    result.when(
      success: (data) {
        state = data==true? Authenticated():AuthFirstTime();
      },
      failure: (error) => state = AuthError(error),
    );
  }

  Future<void> verifyOtp({required String number, required String countryCode, required String otp,}) async {
    state = AuthLoading();
    final data = await Future.wait([
      NativeHelper.getUuid(),
      NativeHelper.getFcmToken(),
      NativeHelper.getPrmsId(),
    ]);
    final result = await _authRepo.verifyOtp(
      number: number,
      countryCode: countryCode,
      otp: otp,
      uuid: data[0],
      fcmToken: data[1],
      prmsId: data[2],
    );
    result.when(
      success: (data) {
        state = Authenticated();
      },
      failure: (error) {
        state = AuthError(error);
      },
    );
  }

  Future<void> resendOtp(String number, String countryCode) async {
    state = AuthLoading();
    final result = await _authRepo.resendOtp(number, countryCode);
    result.when(
      success: (data) => state =  AuthRefresh(),
      failure: (error) => state = AuthError(error),
    );
  }

  Future<void> registerUser(UserRegisterModel user) async {
    state = AuthLoading();
    final result = await _authRepo.registerUser(user);
    result.when(
      success: (data) => state =  Authenticated(),
      failure: (error) => state = AuthError(error),
    );
  }

  Future<void> logoutUser() async {
    state = AuthLoading();
    final result = await _authRepo.logoutUser();
    result.when(
      success: (data) {
        state = UnAuthenticated();
      },
      failure: (error) => state = AuthError(error),
    );
  }
}


final loginSliderProvider = FutureProvider.autoDispose<List<String>>((ref) async {
  final repo = ref.watch(authRepositoryProvider);
  final result = await repo.getLoginSliders();
  return result.when(success: (data) => data, failure: (error) => throw error);
},);