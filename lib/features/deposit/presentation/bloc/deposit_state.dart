part of 'deposit_bloc.dart';

@freezed
class DepositState with _$DepositState {
  const factory DepositState({
    @Default(true) bool isLoading,
    DepositHistory? data,
    String? error,
    String? depositOrderId
  }) = _DepositState;

  factory DepositState.initial() => DepositState(
        isLoading: true,
        data: DepositHistory.empty,
        error: null,
      );
}
