import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:peace_radio/feature/course/features/profile/model/certificate_model.dart';
import 'package:peace_radio/feature/course/features/profile/repository/profile_repository.dart';



class CertificateNotifier extends StateNotifier<CertificateState>{
  final ProfileRepository _repository;
  final String type;

  CertificateNotifier(this._repository, this.type):super(CertificateState(certificate: [], page: 1, isLoading: false, isError: false, isMore: true));

  Future<void> fetchCertificates() async {
    if (state.isLoading || !state.isMore) return;
    state = state.copyWith(isLoading: true, isError: false);

    final result = await _repository.getCertificate(type,state.page);
    result.when(
      success: (data) {
        state = state.copyWith(
          certificate: [...state.certificate, ...data],
          isLoading: false,
          page: state.page + 1,
          isMore: data.isNotEmpty,
        );
      },
      failure: (error) {
        state = state.copyWith(
          isLoading: false,
          isError: true,
        );
      },
    );
  }
}

final certificateNotifierProvider = StateNotifierProvider.autoDispose.family<CertificateNotifier, CertificateState,String>((ref,type) {
  final repository = ref.watch(profileRepositoryProvider);
  return CertificateNotifier(repository,type);
});

class CertificateState {
  final List<CertificateModel> certificate;
  final int page;
  final bool isLoading;
  final bool isError;
  final bool isMore;

  CertificateState({
    required this.certificate,
    required this.page,
    required this.isLoading,
    required this.isError,
    required this.isMore,
  });

  CertificateState copyWith({
    List<CertificateModel>? certificate,
    int? page,
    bool? isLoading,
    bool? isError,
    bool? isMore,
  }) {
    return CertificateState(
      certificate: certificate ?? this.certificate,
      page: page ?? this.page,
      isLoading: isLoading ?? this.isLoading,
      isError: isError ?? this.isError,
      isMore: isMore ?? this.isMore,
    );
  }
}
