part of 'complaint_bloc.dart';

@freezed
class ComplaintState with _$ComplaintState {
  const factory ComplaintState({
    @Default(true)bool isLoading,
    ComplaintModel? complaint,
    String? error,
  }) = _ComplaintState;
}
