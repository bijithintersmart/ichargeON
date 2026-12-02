// ignore_for_file: use_build_context_synchronously
import 'dart:developer';
import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:go_router/go_router.dart';
import 'package:ichargeon/core/utils/app_utils/app_logger.dart';
import 'package:ichargeon/features/home/presentation/bloc/home_bloc.dart';
import 'package:razorpay_flutter/razorpay_flutter.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:ichargeon/containers.dart';
import 'package:ichargeon/features/home/domain/repositories/home_repository.dart';
import 'package:ichargeon/features/package/domain/entities/overdue.dart';
import 'package:ichargeon/features/package/presentation/pages/overdue_payment_screen.dart';

import 'package:ichargeon/core/constant/app_strings.dart';
import 'package:ichargeon/core/router/go_route.dart';
import 'package:ichargeon/core/utils/app_utils/app_loader.dart';
import 'package:ichargeon/core/utils/app_utils/dialogs.dart';
import 'package:ichargeon/core/utils/app_utils/functions.dart';
import 'package:ichargeon/core/utils/services/payment_services.dart';

import 'package:ichargeon/features/package/data/models/package_model.dart';
import 'package:ichargeon/features/package/domain/entities/enum.dart';
import 'package:ichargeon/features/package/domain/repositories/package_repository.dart';
import 'package:ichargeon/features/package/presentation/dialog/otp_verification_dialog.dart';

part 'package_event.dart';
part 'package_state.dart';
part 'package_bloc.freezed.dart';

class PackageBloc extends Bloc<PackageEvent, PackageState> {
  final PackageRepository packageRepository;

  PackageBloc({required this.packageRepository}) : super(const PackageState()) {
    on<PackageEvent>((event, emit) async {
      await event.when(
        // ------------------------------------------------------------------
        // GET PACKAGE LIST
        // ------------------------------------------------------------------
        getPackageList: () async {
          if (emit.isDone) return;
          emit(state.copyWith(isLoading: true, error: null));

          try {
            final result = await packageRepository.fetchPackageList();
            if (emit.isDone) return;

            result.fold(
              (err) => emit(state.copyWith(error: err, isLoading: false)),
              (list) =>
                  emit(state.copyWith(packageList: list, isLoading: false)),
            );
          } catch (e) {
            if (!emit.isDone) {
              emit(state.copyWith(error: e.toString(), isLoading: false));
            }
          }
        },

        // ------------------------------------------------------------------
        // CLEAR DATA
        // ------------------------------------------------------------------
        clearData: (
          isLoading,
          error,
          otpError,
          packageList,
          rentalId,
          otpVerified,
          otpSent,
          packageReturnedStatus,
          selectedPackageId,
          selectedPackageAmount,
          selectedDeviceId,
          selectedDeviceType,
          isPackageisFree,
          returnError,
          isReturn,
          pendingAmount,
          isProcessingPayment,
          orderId,
          shouldPreventBackNavigation,
        ) {
          emit(state.copyWith(
            isLoading: isLoading ?? state.isLoading,
            error: error ?? state.error,
            otpError: otpError,
            packageList: packageList ?? state.packageList,
            rentalId: rentalId ?? state.rentalId,
            otpVerified: otpVerified,
            otpSent: otpSent,
            isSelectedPackageFree:
                isPackageisFree ?? state.isSelectedPackageFree,
            returnError: returnError,
            isReturn: isReturn ?? state.isReturn,
            packageReturnedStatus:
                packageReturnedStatus ?? state.packageReturnedStatus,
            selectedPackageId: selectedPackageId ?? state.selectedPackageId,
            selectedPackageAmount:
                selectedPackageAmount ?? state.selectedPackageAmount,
            selectedDeviceId: selectedDeviceId ?? state.selectedDeviceId,
            selectedDeviceType: selectedDeviceType ?? state.selectedDeviceType,
            pendingAmount: pendingAmount ?? state.pendingAmount,
            isProcessingPayment:
                isProcessingPayment ?? state.isProcessingPayment,
            orderId: orderId ?? state.orderId,
            shouldPreventBackNavigation: shouldPreventBackNavigation ??
                state.shouldPreventBackNavigation,
          ));
        },

        // ------------------------------------------------------------------
        // RENT FREE PACKAGE
        // ------------------------------------------------------------------
        rentFreePackage: (
          deviceId,
          packageId,
          duration,
          context,
        ) async {
          _lockBackNavigation(emit);
          AppLoader.easyLoader();

          final type = state.selectedDeviceType?.toLowerCase() ?? "";

          if (type == "corporate") {
            AppLoader.dismiss();
            add(PackageEvent.startFreePackage(
                deviceId: deviceId,
                packageId: packageId,
                type: type,
                userHour: duration));
            return;
          }

          final result = await packageRepository.sendPackageOtp(
            deviceId: deviceId,
            orderType: OrderType.rentalOrder,
          );

          AppLoader.dismiss();
          if (emit.isDone) return;

          result.fold(
            (err) {
              emit(state.copyWith(otpError: err));
              _unlockBackNavigation(emit);
            },
            (ok) {
              if (ok == true && context.mounted) {
                showDialog<String>(
                  context: context,
                  barrierDismissible: false,
                  barrierColor: Colors.black.withValues(alpha: .7),
                  builder: (BuildContext context) {
                    return OtpVerificationDialog(
                      onOtpVerified: (otp) {
                        add(PackageEvent.verifyPackageOtp(
                          otp: otp,
                          isPackageReturn: false,
                          isPackageFree: true,
                          deviceId: deviceId,
                          packageId: packageId,
                          context: context,
                        ));
                      },
                      onSendOtp: () => add(PackageEvent.sendPackageOtp(
                        deviceId: deviceId,
                        packageId: packageId,
                        orderType: OrderType.rentalOrder,
                      )),
                    );
                  },
                ).then((_) {
                  AppLogger.logDebug("OTP dialog closed, resetting OTP state");
                  add(
                    PackageEvent.clearData(
                      otpError: null,
                      otpSent: null,
                      otpVerified: null,
                    ),
                  );
                  return null;
                });
              } else {
                if (context.mounted) {
                  showToast("Failed to send OTP");
                }
                _unlockBackNavigation(emit);
              }
            },
          );
        },

        // ------------------------------------------------------------------
        // START FREE PACKAGE
        // ------------------------------------------------------------------
        startFreePackage: (deviceId, packageId, type, userHour) async {
          _lockBackNavigation(emit);
          AppLoader.easyLoader();

          final result = await packageRepository.rentPackage(
              boxId: deviceId,
              packageId: packageId,
              battery: "90",
              type: type,
              userHour: userHour);

          EasyLoading.dismiss();

          final ctx = navigatorKey.currentContext;
          if (ctx != null) {
            result.fold(
              (err) {
                if (_routeToOverdueIfBlocked(err)) return;
                ShowDialogs.showPaymentFailedDialog(ctx);
              },
              (batteryId) {
                log(batteryId ?? "null");
                if (batteryId != null) {
                  ShowDialogs.showPaymentSuccessDialog(ctx);
                } else {
                  ShowDialogs.showPaymentFailedDialog(ctx);
                }
              },
            );
          }

          _resetAll(emit);
        },

        // ------------------------------------------------------------------
        // RENT PACKAGE
        // ------------------------------------------------------------------
        rentPackage: (context) async {
          if (emit.isDone) return;
          _lockBackNavigation(emit);
          AppLoader.easyLoader();

          final type = state.selectedDeviceType?.toLowerCase() ?? "";
          final deviceId = state.selectedDeviceId ?? "";
          final packageId = state.selectedPackageId ?? "";
          final amount =
              double.tryParse(state.selectedPackageAmount ?? "0") ?? 0;

          if (!emit.isDone) {
            emit(state.copyWith(
              selectedDeviceId: deviceId,
              selectedPackageId: packageId,
              selectedPackageAmount: "$amount",
            ));
          }
          if (type == "corporate") {
            AppLoader.dismiss();
            if (!emit.isDone) {
              add(PackageEvent.createPackageOrder(context: context));
            }
            return;
          }

          try {
            final otp = await packageRepository.sendPackageOtp(
              deviceId: deviceId,
              orderType: OrderType.rentalOrder,
            );
            AppLoader.dismiss();

            if (emit.isDone) return;

            otp.fold(
              (err) {
                if (!emit.isDone) {
                  emit(state.copyWith(otpError: err));
                }
                if (context.mounted) showToast(err);
                if (!emit.isDone) {
                  _unlockBackNavigation(emit);
                }
              },
              (ok) {
                if (!emit.isDone && ok == true && context.mounted) {
                  emit(state.copyWith(otpSent: true, otpError: null));
                  showDialog<String>(
                    context: context,
                    barrierDismissible: false,
                    barrierColor: Colors.black.withValues(alpha: .7),
                    builder: (BuildContext context) {
                      return OtpVerificationDialog(
                        onOtpVerified: (otp) {
                          add(PackageEvent.verifyPackageOtp(
                            otp: otp,
                            isPackageReturn: false,
                            isPackageFree: false,
                            deviceId: deviceId,
                            packageId: packageId,
                            context: context,
                          ));
                        },
                        onSendOtp: () => add(PackageEvent.sendPackageOtp(
                          deviceId: deviceId,
                          packageId: packageId,
                          orderType: OrderType.rentalOrder,
                        )),
                      );
                    },
                  ).then((_) {
                    AppLogger.logCritical("Erro");
                    add(
                      PackageEvent.clearData(
                        otpError: null,
                        otpSent: null,
                        otpVerified: null,
                      ),
                    );
                    return null;
                  });
                } else {
                  if (context.mounted) {
                    showToast("Failed to send OTP");
                  }
                  if (!emit.isDone) {
                    _unlockBackNavigation(emit);
                  }
                }
              },
            );
          } catch (e) {
            AppLoader.dismiss();
            if (!emit.isDone) {
              emit(state.copyWith(otpError: e.toString()));
              if (context.mounted) showToast(e.toString());
              _unlockBackNavigation(emit);
            }
          }
        },

        // ------------------------------------------------------------------
        // SEND OTP
        // ------------------------------------------------------------------
        sendPackageOtp: (
          deviceId,
          packageID,
          showError,
          orderType,
        ) async {
          _lockBackNavigation(emit);
          emit(state.copyWith(
            returnError: null,
            otpError: null,
            isReturn: false,
            otpVerified: false,
            otpSent: false,
          ));
          AppLoader.easyLoader();

          final result = await packageRepository.sendPackageOtp(
            deviceId: deviceId,
            orderType: orderType,
          );

          AppLoader.dismiss();

          result.fold(
            (err) {
              emit(state.copyWith(
                otpError: err,
                returnError: null,
                otpSent: false,
                isReturn: false,
                otpVerified: false,
              ));
              if (showError) {
                scaffoldToast(err);
              }
              _unlockBackNavigation(emit);
            },
            (ok) => emit(state.copyWith(
              otpSent: ok,
              otpError: null,
              returnError: null,
              otpVerified: false,
            )),
          );
        },

        // ------------------------------------------------------------------
        // VERIFY OTP
        // ------------------------------------------------------------------
        verifyPackageOtp: (
          isPackageReturn,
          isPackageFree,
          otp,
          deviceID,
          packageID,
          rentalID,
          context,
          usedHour,
          totalCharge,
          orderType,
        ) async {
          _lockBackNavigation(emit);
          AppLoader.easyLoader();

          final deviceId = deviceID ?? state.selectedDeviceId;
          final packageId = packageID ?? state.selectedPackageId;
          final rentalId = rentalID ?? state.rentalId;
          final isFree = isPackageFree || state.isSelectedPackageFree;

          // RETURN: server decides whether an overdue payment is needed.
          if (isPackageReturn == true) {
            final res = await packageRepository.verifyReturnOtp(
              deviceId: deviceId ?? "",
              otp: otp,
              rentalId: rentalId ?? "",
            );
            AppLoader.dismiss();
            if (emit.isDone) return;

            final r = res.fold<ReturnVerifyResult?>((err) {
              emit(state.copyWith(otpError: err));
              _unlockBackNavigation(emit);
              return null;
            }, (r) => r);
            if (r == null) return;

            _resetAll(emit);
            final navCtx = navigatorKey.currentContext;
            var charge = r.extraCharge;
            var hours = r.extraHours;
            var needsPayment = r.requiresPayment || charge > 0;
            if (!needsPayment && navCtx != null) {
              final latLng =
                  navCtx.read<HomeBloc>().userLatLong ?? const LatLng(0, 0);
              final home = await locator<HomeRepository>()
                  .fetchHomeData(latLng, forceRefresh: true);
              final ongoing = home.fold((_) => null, (h) => h.onGoingRental);
              if (ongoing != null && ongoing.status == 'payment_pending') {
                needsPayment = true;
                charge = ongoing.extraCharge;
                hours = ongoing.extraHours;
              }
            }
            if (emit.isDone) return;

            if (needsPayment && navCtx != null) {
              OverduePaymentScreen.show(
                navCtx,
                rentalId: r.rentalId,
                extraCharge: charge,
                extraHours: hours,
              );
              return;
            }

            emit(state.copyWith(otpVerified: true));
            showToast("Power bank returned successfully");
            resetNavigationToHome();
            (context ?? navCtx)
                ?.read<HomeBloc>()
                .add(HomeEvent.initialize(preserveData: true));
            navCtx?.go(Routes.HOME);
            return;
          }

          final result = await packageRepository.verifyPackageOtp(
            deviceId: deviceId,
            otp: otp,
            rentalId: rentalId,
            orderType: orderType,
          );

          AppLoader.dismiss();

          result.fold(
            (err) {
              emit(state.copyWith(otpError: err));
              _unlockBackNavigation(emit);
            },
            (ok) {
              if (!ok) {
                emit(state.copyWith(otpError: "Invalid OTP"));
                _unlockBackNavigation(emit);
                return;
              }

              emit(state.copyWith(
                otpVerified: true,
                rentalId: rentalId,
                selectedDeviceId: deviceId,
                selectedPackageId: packageId,
              ));

              _unlockBackNavigation(emit);

              if (isFree == true) {
                add(PackageEvent.startFreePackage(
                    deviceId: deviceId!,
                    packageId: packageId!,
                    type: state.selectedDeviceType ?? "location",
                    //update this to pacakge duration currntly it passed as null
                    userHour:
                        "${state.selectedBatteryHour ?? usedHour ?? "3"}"));
                return;
              }

              // RETURN PACKAGE
              if (isPackageReturn == true) {
                _resetAll(emit);

                final navCtx = navigatorKey.currentContext;
                resetNavigationToHome();
                (context ?? navCtx)
                    ?.read<HomeBloc>()
                    .add(HomeEvent.initialize(preserveData: true));
                navCtx?.go(Routes.HOME);

                return;
              }

              add(PackageEvent.createPackageOrder(
                  context: context ?? navigatorKey.currentContext));
            },
          );
        },

        // ------------------------------------------------------------------
        // CREATE ORDER
        // ------------------------------------------------------------------
        createPackageOrder: (context) async {
          if (emit.isDone) return;
          final baseCtx = navigatorKey.currentContext;
          _baselineRentalOrderId =
              baseCtx?.read<HomeBloc>().state.homeData?.onGoingRental?.orderId;
          _lockBackNavigation(emit);
          AppLoader.easyLoader();
          final amount =
              double.tryParse(state.selectedPackageAmount ?? "0") ?? 0.0;

          final result = await packageRepository.createOrder(
            amount: "$amount",
            deviceId: state.selectedDeviceId ?? "",
            packageId: state.selectedPackageId ?? "",
            deviceType: state.selectedDeviceType ?? "",
            userHours: state.selectedBatteryHour,
            code: state.code,
          );
          AppLoader.dismiss();

          if (emit.isDone) return;

          result.fold(
            (err) {
              if (!emit.isDone) {
                emit(state.copyWith(error: err));
              }
              if (!_routeToOverdueIfBlocked(err) && context != null) {
                ShowDialogs.showPaymentFailedDialog(context);
              }
              if (!emit.isDone) {
                _unlockBackNavigation(emit);
              }
            },
            (orderId) async {
              if (!emit.isDone) {
                emit(state.copyWith(orderId: orderId));
              }

              final completer = Completer<void>();

              AppPaymentServices().paymentProvider(
                amount: amount,
                orderId: orderId,
                currency: AppStringsConstants.currency,
                paymentSuccessResponse: (res) {
                  if (context != null) {
                    add(PackageEvent.handlePaymentSuccess(
                        res: res, context: context));
                  }
                  completer.complete();
                },
                paymentErrorResponse: (error) {
                  if (context != null) {
                    add(PackageEvent.handlePaymentFailure(context: context));
                  }
                  completer.complete();
                },
                externalWalletSelected: (wallet) {
                  completer.complete();
                },
              );

              await completer.future;
            },
          );
        },

        // ------------------------------------------------------------------
        // HANDLE PAYMENT SUCCESS
        // ------------------------------------------------------------------
        handlePaymentSuccess: (res, context) async {
          if (emit.isDone) return;

          _lockBackNavigation(emit);
          AppLoader.easyLoader();

          final result = await packageRepository.verifyOrder(
            razorPayOrderId: res.orderId ?? "",
            razorPaymentId: res.paymentId ?? "",
            razorPaySignature: res.signature ?? "",
          );
          AppLoader.dismiss();

          if (emit.isDone) return;

          final ctx = navigatorKey.currentContext;

          result.fold(
            (err) {
              if (ctx != null) ShowDialogs.showPaymentFailedDialog(ctx);
            },
            (ok) {
              if (ctx != null) {
                ok
                    ? ShowDialogs.showPaymentSuccessDialog(ctx)
                    : ShowDialogs.showPaymentFailedDialog(ctx);
              }
            },
          );

          _resetAll(emit);
        },

        // ------------------------------------------------------------------
        // HANDLE PAYMENT FAILURE
        // ------------------------------------------------------------------
        handlePaymentFailure: (context) async {
          if (emit.isDone) return;
          // Razorpay reports "failed/cancelled" when the user backs out while
          // a UPI payment is still processing, but the webhook may still
          // create the order. Check the backend before showing "failed".
          AppLoader.easyLoader();
          final created = await _rentalCreatedByWebhook();
          AppLoader.dismiss();
          if (emit.isDone) return;
          final ctx = navigatorKey.currentContext ?? context;
          if (created) {
            AppLogger.logInfo(
                "Payment reported failed but order exists - treating as success");
            ShowDialogs.showPaymentSuccessDialog(ctx);
            _resetAll(emit);
          } else {
            ShowDialogs.showPaymentFailedDialog(ctx);
            _unlockBackNavigation(emit);
          }
        },

        // ------------------------------------------------------------------
        // VERIFY ORDER (PAYMENT)
        // ------------------------------------------------------------------
        verifyOrder: (res) async {
          if (emit.isDone) return;
          _lockBackNavigation(emit);
          AppLoader.easyLoader();

          final result = await packageRepository.verifyOrder(
            razorPayOrderId: res.orderId ?? "",
            razorPaymentId: res.paymentId ?? "",
            razorPaySignature: res.signature ?? "",
          );
          AppLoader.dismiss();

          if (emit.isDone) return;

          final ctx = navigatorKey.currentContext;

          result.fold(
            (err) {
              if (ctx != null) ShowDialogs.showPaymentFailedDialog(ctx);
            },
            (ok) {
              if (ctx != null) {
                ok
                    ? ShowDialogs.showPaymentSuccessDialog(ctx)
                    : ShowDialogs.showPaymentFailedDialog(ctx);
              }
            },
          );

          _resetAll(emit);
        },

        // ------------------------------------------------------------------
        // RETURN PACKAGE
        // ------------------------------------------------------------------
        returnPackage: (context, rentalId, deviceId) async {
          if (emit.isDone) return;
          _lockBackNavigation(emit);
          if (!emit.isDone) {
            emit(state.copyWith(isReturn: false, returnError: null));
          }
          AppLoader.easyLoader();

          try {
            final result = await packageRepository.returnPackage(
                rentalId: rentalId, deviceId: deviceId);
            AppLoader.dismiss();

            if (emit.isDone) return;

            result.fold(
              (err) {
                if (!emit.isDone) {
                  emit(state.copyWith(returnError: err, isReturn: false));
                }
              },
              (ok) {
                if (!emit.isDone) {
                  emit(state.copyWith(isReturn: ok ?? false));
                  _resetAll(emit);
                }
              },
            );
          } catch (e) {
            AppLoader.dismiss();
            if (!emit.isDone) {
              emit(state.copyWith(returnError: e.toString(), isReturn: false));
              _resetAll(emit);
            }
          }
        },
        // ------------------------------------------------------------------
        // UPDATE SELECTED PACKAGE
        // ------------------------------------------------------------------
        updateSelectedPackage: (
          packageId,
          amount,
          deviceId,
          deviceType,
          pendingAmount,
          isPackageisFree,
          rentalId,
          code,
          selectedHour,
        ) {
          emit(state.copyWith(
            selectedPackageId: packageId,
            selectedPackageAmount: amount,
            selectedDeviceId: deviceId,
            selectedDeviceType: deviceType,
            isSelectedPackageFree: isPackageisFree ?? false,
            code: code,
            pendingAmount: pendingAmount,
            rentalId: rentalId,
            selectedBatteryHour: selectedHour,
          ));
        },
      );
    });
  }

  // ============================================================
  // BACK NAVIGATION CONTROL
  // ============================================================

  /// create-order / start-rent are rejected while an overdue payment is
  /// pending. Show the message and refresh home, which redirects to the Pay
  /// screen when it sees `payment_pending`.
  bool _routeToOverdueIfBlocked(String err) {
    if (!err.toLowerCase().contains('overdue charge')) return false;
    scaffoldToast(err);
    final ctx = navigatorKey.currentContext;
    if (ctx != null) {
      ctx.go(Routes.HOME);
      ctx.read<HomeBloc>().add(
          const HomeEvent.getCurrentLocation(forceUpdate: true));
    }
    return true;
  }

  int? _baselineRentalOrderId;

  /// Polls home data briefly (webhook latency) for a rental that did not
  /// exist before this payment started.
  Future<bool> _rentalCreatedByWebhook() async {
    final navCtx = navigatorKey.currentContext;
    final latLng = navCtx?.read<HomeBloc>().userLatLong ?? const LatLng(0, 0);
    for (final delay in const [1, 2, 3]) {
      await Future.delayed(Duration(seconds: delay));
      try {
        final home = await locator<HomeRepository>()
            .fetchHomeData(latLng, forceRefresh: true);
        final ongoing = home.fold((_) => null, (h) => h.onGoingRental);
        if (ongoing != null && ongoing.orderId != _baselineRentalOrderId) {
          return true;
        }
      } catch (e) {
        AppLogger.logWarning("Payment reconcile check failed: $e");
      }
    }
    return false;
  }

  void _lockBackNavigation(Emitter<PackageState> emit) {
    if (emit.isDone) return;
    emit(state.copyWith(shouldPreventBackNavigation: true));
  }

  void _unlockBackNavigation(Emitter<PackageState> emit) {
    if (emit.isDone) return;
    emit(state.copyWith(shouldPreventBackNavigation: false));
  }

  void _resetAll(Emitter<PackageState> emit) {
    emit(state.copyWith(
      error: null,
      otpError: null,
      otpSent: null,
      otpVerified: null,
      isLoading: false,
      rentalId: null,
      orderId: null,
      packageReturnedStatus: null,
      selectedPackageAmount: null,
      selectedPackageId: null,
      selectedDeviceId: null,
      pendingAmount: null,
      shouldPreventBackNavigation: false,
    ));
  }
}
