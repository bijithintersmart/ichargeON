part of 'qr_bloc.dart';
@freezed
class QrState with _$QrState {
  const factory QrState.validateStatus({
    bool? isValid,
    QrValidateResponse? qrValidateResponse,
    @Default(false) bool refferalAppliedSuccess,
    @Default(false) bool refferalAlreadyApplied,
String? refferalErrorCode,
    @Default(false) bool isLoading,
    @Default(false) bool isRefferalChecking,
    int? timestamp,
    String? errorCode,
  }) = _ValidateStatus;
}
