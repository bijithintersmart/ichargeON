part of 'kyc_bloc.dart';

@freezed
class KycState with _$KycState {
  const factory KycState.initial() = KycInitial;
  const factory KycState.loading() = Loading;
  const factory KycState.loaded({
    @Default([]) List<String> documentPaths,
    File? selfieImage,
    KycModel? kycData,
  }) = KycLoaded;
}
