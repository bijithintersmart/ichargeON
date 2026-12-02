import 'dart:ui';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:razorpay_flutter/razorpay_flutter.dart';

import 'package:ichargeon/core/constant/app_strings.dart';
import 'package:ichargeon/core/utils/app_utils/app_loader.dart';
import 'package:ichargeon/core/utils/app_utils/app_logger.dart';
import 'package:ichargeon/core/utils/app_utils/functions.dart';
import 'package:ichargeon/core/utils/local_storage/global_local_storage.dart';
import 'package:ichargeon/core/utils/local_storage/keys.dart';
import 'package:ichargeon/core/utils/services/payment_services.dart';
import 'package:ichargeon/features/deposit/data/models/deposit_model.dart';
import 'package:ichargeon/features/deposit/domain/repositories/repository.dart';

part 'deposit_bloc.freezed.dart';
part 'deposit_event.dart';
part 'deposit_state.dart';

class DepositBloc extends Bloc<DepositEvent, DepositState> {
  final DepositRepository depositRepository;
  DepositBloc({required this.depositRepository})
      : super(DepositState.initial()) {
    on<DepositEvent>(
      (event, emit) async {
        await event.when(
          started: () {},
          fetchDepositHistory: () async {
            emit(state.copyWith(isLoading: false));
            var result = await depositRepository.fetchDepositHistory();
            result.fold((error) {
              emit(state.copyWith(error: error, isLoading: false));
            }, (data) {
              emit(state.copyWith(data: data, isLoading: false));
            });
          },
          withdrawDeposit: (amount) async {
            try {
              if (amount > 0) {
                AppLogger.logInfo("amount :$amount inside");
                var result = await depositRepository.withdrawDeposit(amount);
                EasyLoading.dismiss();
                result.fold((e) {
                  showToast(e);
                }, (status) {
                  if (status) {
                    showToast(
                        "Withdraw request of ${AppStringsConstants.rupees}$amount sent successfully!");
                  }
                });
              } else {
                AppLogger.logInfo("amount :$amount outside");
              }
            } catch (e, s) {
              AppLogger.logError(e.toString());
              AppLogger.logError(s.toString());
            }
          },
          addDeposit: (amount) async {
            try {
              if (amount > 0) {
                var result = await depositRepository.addDeposit(amount);
                EasyLoading.dismiss();
                result.fold((e) {
                  showToast(e);
                }, (status) {
                  if (status) {
                    GlobalLocalStorage()
                        .removeKey(GlobalLocalStorageKeys.VERIFICATION_CHOICE);
                    showToast(
                        "money has be deposited to your account successfully!");
                  }
                });
              } else {
                AppLogger.logInfo("amount :$amount outside");
              }
            } catch (e, s) {
              AppLogger.logError(e.toString());
              AppLogger.logError(s.toString());
            }
          },
          createDepositOrder: (amount, successCallback) async {
            AppLoader.easyLoader();
            final result =
                await depositRepository.createDepositOrder(amount: "$amount");
            AppLoader.dismiss();
            result.fold(
              (error) {
                scaffoldToast(error);
              },
              (orderId) {
                AppPaymentServices().paymentProvider(
                  orderId: orderId,
                  amount: amount,
                  paymentSuccessResponse: (res) {
                    add(DepositEvent.verifyDepositOrder(
                        data: res,
                        amount: amount,
                        onSuccessCallback: successCallback));
                  },
                );
              },
            );
          },
          verifyDepositOrder: (data, successCallback, amount) async {
            AppLoader.easyLoader();
            final result = await depositRepository.verifyOrder(
                razorPayOrderId: data.orderId!,
                razorPaySignature: data.signature!,
                razorPaymentId: data.paymentId!,
                amount: amount);
            AppLoader.dismiss();
            result.fold(
              (error) {
                scaffoldToast(error);
              },
              (data) {
                if (data) {
                  successCallback?.call();
                }
              },
            );
          },
        );
      },
    );
  }
}
