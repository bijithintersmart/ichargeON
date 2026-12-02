part of 'qr_bloc.dart';

@freezed
class QrEvent with _$QrEvent {
  const factory QrEvent.validateQRCode({
    required String data,
    @Default(false) bool isReturn,
  }) = _ValidateQRCode;

  const factory QrEvent.reset() = _Reset;
  const factory QrEvent.clearReferralError() = _ClearReferralError;
  const factory QrEvent.applyRefferal({required QrValidateResponse data}) =
      _ApplyRefferal;
}
