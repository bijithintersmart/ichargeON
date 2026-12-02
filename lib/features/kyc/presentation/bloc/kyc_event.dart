part of 'kyc_bloc.dart';

@freezed
class KycEvent with _$KycEvent {
  const factory KycEvent.uploadDocuments(List<String> documentPaths) =
      UploadDocuments;
  const factory KycEvent.captureSelfie(Uint8List? image) = CaptureSelfie;

  const factory KycEvent.getKycDetails() = _GetKycDetails;
  const factory KycEvent.uploadKycDetails() = _UploadKycDetails;
  const factory KycEvent.uploadRejectedKyc({
    required String previousKycId,
  }) = _UploadRejectedKyc;
}
