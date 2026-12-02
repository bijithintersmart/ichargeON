import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:ichargeon/containers.dart';
import 'package:ichargeon/core/router/go_route.dart';
import 'package:ichargeon/core/theme/app_colors.dart';
import 'package:ichargeon/core/utils/app_utils/app_logger.dart';
import 'package:ichargeon/core/utils/app_utils/functions.dart';
import 'package:ichargeon/core/utils/common_widgets.dart/normal_text.dart';
import 'package:ichargeon/core/utils/common_widgets.dart/primary_button.dart';
import 'package:ichargeon/core/utils/services/payment_services.dart';
import 'package:ichargeon/features/home/domain/repositories/home_repository.dart';
import 'package:ichargeon/features/home/presentation/bloc/home_bloc.dart';
import 'package:ichargeon/features/package/domain/repositories/package_repository.dart';

enum _PayStep { idle, creatingOrder, paying, completing, delayed }

/// Shown after a late return OTP is verified (or when home reports a rental in
/// `payment_pending`). The server owns the amount; the rental is finished only
/// when home no longer reports an ongoing rental (Razorpay webhook).
class OverduePaymentScreen extends StatefulWidget {
  const OverduePaymentScreen({
    super.key,
    required this.rentalId,
    required this.extraCharge,
    required this.extraHours,
  });

  final String rentalId;
  final double extraCharge;
  final int extraHours;
  static bool isShowing = false;

  static void show(
    BuildContext context, {
    required String rentalId,
    required double extraCharge,
    required int extraHours,
  }) {
    showDialog(
      context: context,
      barrierDismissible: false,
      useRootNavigator: true,
      builder: (_) => OverduePaymentScreen(
        rentalId: rentalId,
        extraCharge: extraCharge,
        extraHours: extraHours,
      ),
    );
  }

  @override
  State<OverduePaymentScreen> createState() => _OverduePaymentScreenState();
}

class _OverduePaymentScreenState extends State<OverduePaymentScreen> {
  static const _pollEvery = Duration(seconds: 3);
  static const _pollFor = Duration(seconds: 30);

  final _packageRepo = locator<PackageRepository>();
  final _homeRepo = locator<HomeRepository>();

  _PayStep _step = _PayStep.idle;
  bool _disposed = false;

  // `paying` is not busy: the Razorpay sheet is modal, and this keeps the
  // button usable if the sheet never opened (e.g. no network).
  bool get _busy =>
      _step == _PayStep.creatingOrder || _step == _PayStep.completing;

  @override
  void initState() {
    super.initState();
    OverduePaymentScreen.isShowing = true;
  }

  @override
  void dispose() {
    OverduePaymentScreen.isShowing = false;
    _disposed = true;
    AppPaymentServices().clearPayment();
    super.dispose();
  }

  void _set(_PayStep s) {
    if (!_disposed && mounted) setState(() => _step = s);
  }

  Future<void> _pay() async {
    if (_busy) return;
    _set(_PayStep.creatingOrder);

    final res = await _packageRepo.createOverdueOrder(rentalId: widget.rentalId);
    if (_disposed) return;

    res.fold((err) {
      scaffoldToast(err);
      _set(_PayStep.idle);
    }, (order) {
      _set(_PayStep.paying);
      AppPaymentServices().paymentProvider(
        orderId: order.orderId,
        amount: order.amount.toDouble(), // paise, used as is
        currency: order.currency,
        description: "Overdue charge",
        paymentSuccessResponse: (r) => _onPaid(
          orderId: r.orderId ?? order.orderId,
          paymentId: r.paymentId ?? "",
          signature: r.signature ?? "",
        ),
        paymentErrorResponse: (_) {
          scaffoldToast("Payment was not completed. Please try again.");
          _set(_PayStep.idle);
        },
        externalWalletSelected: (_) {},
      );
    });
  }

  Future<void> _onPaid({
    required String orderId,
    required String paymentId,
    required String signature,
  }) async {
    _set(_PayStep.completing);

    final verified = await _packageRepo.verifyOrder(
      razorPayOrderId: orderId,
      razorPaymentId: paymentId,
      razorPaySignature: signature,
    );
    if (_disposed) return;

    final ok = verified.fold((err) {
      // Payment already went through; still wait for the webhook.
      AppLogger.logError("verify-order failed: $err");
      return false;
    }, (v) => v);
    if (!ok) AppLogger.logInfo("Continuing to poll despite verify failure");

    // verify-order only checks the signature; the return is done when home
    // reports no ongoing rental.
    final deadline = DateTime.now().add(_pollFor);
    while (!_disposed && DateTime.now().isBefore(deadline)) {
      await Future.delayed(_pollEvery);
      if (_disposed) return;
      if (await _rentalFinished()) {
        _goHome();
        return;
      }
    }
    _set(_PayStep.delayed);
  }

  Future<bool> _rentalFinished() async {
    final latLng = context.read<HomeBloc>().userLatLong ?? const LatLng(0, 0);
    final res = await _homeRepo.fetchHomeData(latLng, forceRefresh: true);
    return res.fold((_) => false, (home) => home.onGoingRental == null);
  }

  Future<void> _goHome() async {
    if (_disposed || !mounted) return;
    final navCtx = navigatorKey.currentContext ?? context;
    Navigator.of(context, rootNavigator: true).pop();
    // Let the dialog route finish leaving before swapping the page stack;
    // doing both in one frame reparents the shell's Scaffold GlobalKey.
    await Future.delayed(const Duration(milliseconds: 400));
    final ctx = navigatorKey.currentContext ?? navCtx;
    if (!ctx.mounted) return;
    resetNavigationToHome();
    ctx.read<HomeBloc>().add(HomeEvent.initialize(preserveData: true));
    ctx.go(Routes.HOME);
  }

  String get _message {
    switch (_step) {
      case _PayStep.completing:
        return "Payment received, completing return…";
      case _PayStep.delayed:
        return "Payment received, your return will update shortly.";
      default:
        return "Your rental exceeded the allowed time. Pay the overdue "
            "charge to complete your return.";
    }
  }

  @override
  Widget build(BuildContext context) {
    final awaiting = _step == _PayStep.completing;

    return PopScope(
      canPop: false,
      child: Dialog(
        backgroundColor: const Color(0xFF1A1A1A),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: BorderSide(color: AppColors.secondary.withValues(alpha: 0.2)),
        ),
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Icon(Icons.timer_off_outlined,
                  color: AppColors.secondary, size: 40),
              const SizedBox(height: 12),
              const NormalText(
                text: "Overdue Payment",
                align: TextAlign.center,
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 12),
              NormalText(
                text: "₹${widget.extraCharge.toStringAsFixed(2)}",
                align: TextAlign.center,
                style: TextStyle(
                  color: AppColors.secondary,
                  fontSize: 32,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 4),
              NormalText(
                text: "${widget.extraHours} overdue hour(s)",
                align: TextAlign.center,
                style: TextStyle(color: AppColors.grey, fontSize: 13),
              ),
              const SizedBox(height: 16),
              NormalText(
                text: _message,
                align: TextAlign.center,
                style: const TextStyle(
                    color: Colors.white, fontSize: 13, height: 1.4),
              ),
              const SizedBox(height: 20),
              if (awaiting)
                const Center(child: CircularProgressIndicator())
              else if (_step == _PayStep.delayed)
                PrimaryButton(
                  onPressed: _goHome,
                  child: const NormalText(
                    text: "Go to Home",
                    style: TextStyle(
                        color: Colors.black,
                        fontSize: 15,
                        fontWeight: FontWeight.w600),
                  ),
                )
              else
                PrimaryButton(
                  onPressed: _busy ? null : _pay,
                  child: NormalText(
                    text: _busy ? "Please wait…" : "Pay now",
                    style: const TextStyle(
                        color: Colors.black,
                        fontSize: 15,
                        fontWeight: FontWeight.w600),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
