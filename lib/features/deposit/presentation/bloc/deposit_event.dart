part of 'deposit_bloc.dart';

@freezed
class DepositEvent with _$DepositEvent {
  const factory DepositEvent.started() = _Started;
  const factory DepositEvent.fetchDepositHistory() = _FetchDepositHistory;
  const factory DepositEvent.withdrawDeposit({required double withdrawAmount}) =
      _WithdrawDeposit;
  const factory DepositEvent.addDeposit({required double amount}) = _AddDeposit;
  const factory DepositEvent.createDepositOrder({required double amount,
      VoidCallback? onSuccessCallback,
  }) =
      _CreateDepositOrder;
  const factory DepositEvent.verifyDepositOrder(
      {required PaymentSuccessResponse data,
      VoidCallback? onSuccessCallback,
      required double amount}) = _VerifyDeposirOrder;
}
