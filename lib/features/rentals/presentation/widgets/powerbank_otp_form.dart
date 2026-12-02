import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ichargeon/core/theme/app_colors.dart';
import 'package:ichargeon/core/utils/app_utils/app_logger.dart';
import 'package:ichargeon/core/utils/common_widgets.dart/app_message_dialog.dart';
import 'package:ichargeon/core/utils/common_widgets.dart/normal_text.dart';
import 'package:ichargeon/features/package/domain/entities/enum.dart';
import 'package:ichargeon/features/package/presentation/bloc/package_bloc.dart';
import 'package:pin_code_fields/pin_code_fields.dart';
import 'package:sizer/sizer.dart';

class PowerbankOtpForm extends StatefulWidget {
  const PowerbankOtpForm({
    super.key,
    this.onChanged,
    this.onCompleted,
    this.formKey,
    required this.deviceId,
    required this.packageId,
    required this.otpController,
  });

  final void Function(String)? onChanged;
  final void Function(String)? onCompleted;
  final TextEditingController otpController;
  final String deviceId;
  final GlobalKey<FormState>? formKey;
  final String packageId;

  @override
  State<PowerbankOtpForm> createState() => _PowerbankOtpFormState();
}

class _PowerbankOtpFormState extends State<PowerbankOtpForm> {
  StreamController<ErrorAnimationType>? errorController;

  bool _canResend = false;
  bool _dialogShowing = false;
  int _resendTimer = 300;
  Timer? _timer;

  @override
  void dispose() {
    _timer?.cancel();
    _timer = null;

    errorController?.close();
    errorController = null;

    super.dispose();
  }

  @override
  void initState() {
    super.initState();
    errorController = StreamController<ErrorAnimationType>();
    _startResendTimer();
  }

  void _startResendTimer() {
    _timer?.cancel();

    _canResend = false;
    _resendTimer = 300;

    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (!mounted) {
        timer.cancel();
        return;
      }

      if (_resendTimer > 0) {
        if (mounted) {
          setState(() => _resendTimer--);
        }
      } else {
        if (mounted) {
          setState(() => _canResend = true);
        }
        timer.cancel();
      }
    });
  }

  void _resendOtp() {
    if (!_canResend || !mounted) return;

    widget.otpController.clear();

    try {
      context.read<PackageBloc>().add(
            PackageEvent.sendPackageOtp(
              deviceId: widget.deviceId,
              packageId: widget.packageId,
              showError: false,
              orderType: OrderType.returnOrder,
            ),
          );
    } catch (e, s) {
      AppLogger.logError(e);
      AppLogger.logError(s);
    }

    _startResendTimer();
  }

  String get _formattedResendTimer {
    if (_resendTimer >= 60) {
      int m = _resendTimer ~/ 60;
      int s = _resendTimer % 60;
      return '${m.toString().padLeft(2, '0')}:${s.toString().padLeft(2, '0')}';
    }
    return '${_resendTimer}s';
  }

  Future<void> _showOtpErrorDialog(String msg) async {
    if (!mounted || _dialogShowing) return;

    _dialogShowing = true;

    if (!mounted) {
      _dialogShowing = false;
      return;
    }

    final lower = msg.toLowerCase();
    final isWrongOtp = lower.contains('otp') &&
        (lower.contains('invalid') ||
            lower.contains('incorrect') ||
            lower.contains('wrong') ||
            lower.contains('expired'));

    await showDialog(
      context: context,
      barrierDismissible: true,
      builder: (ctx) => AppMessageDialog(
        icon: isWrongOtp
            ? Icons.lock_outline_rounded
            : Icons.error_outline_rounded,
        title: isWrongOtp ? "Incorrect OTP" : "Something went wrong",
        message: msg,
        primaryLabel: "Try Again",
        onPrimary: () => Navigator.of(ctx).pop(),
      ),
    );

    _dialogShowing = false;

    if (mounted) {
      widget.otpController.clear();
      try {
        context.read<PackageBloc>().add(
              PackageEvent.clearData(otpError: null),
            );
      } catch (e, s) {
        AppLogger.logError(e);
        AppLogger.logError(s);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    if (errorController == null) {
      return const SizedBox.shrink();
    }

    return BlocConsumer<PackageBloc, PackageState>(
      listenWhen: (prev, curr) => prev.otpError != curr.otpError,
      listener: (context, state) {
        if (mounted && state.otpError != null && state.otpError!.isNotEmpty) {
          _showOtpErrorDialog(state.otpError!);
        }
      },
      builder: (context, state) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            NormalText(
              text: "Enter 4-Digit OTP",
              style: TextStyle(
                color: Colors.white,
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
            ),
            SizedBox(height: 3.h),
            PinCodeTextField(
              controller: widget.otpController,
              appContext: context,
              length: 4,
              autoFocus: true,
              enablePinAutofill: false,
              hapticFeedbackTypes: HapticFeedbackTypes.medium,
              autoUnfocus: true,
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return "Please enter OTP";
                }
                if (value.length < 4) {
                  return "Please enter complete OTP";
                }
                return null;
              },
              animationType: AnimationType.scale,
              errorAnimationController: errorController!,
              inputFormatters: [
                FilteringTextInputFormatter.digitsOnly,
              ],
              textStyle: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
              pinTheme: PinTheme(
                shape: PinCodeFieldShape.box,
                borderRadius: BorderRadius.circular(12),
                fieldWidth: 55,
                fieldHeight: 60,
                borderWidth: 2,
                fieldOuterPadding: const EdgeInsets.symmetric(horizontal: 10),
                inactiveColor: AppColors.cardBorder,
                activeColor: AppColors.secondary,
                selectedColor: AppColors.secondary,
                inactiveFillColor: AppColors.cardShade,
                activeFillColor: AppColors.cardShade,
                selectedFillColor: AppColors.cardShade,
              ),
              keyboardType: TextInputType.number,
              onChanged: (value) {
                if (mounted) {
                  widget.onChanged?.call(value);
                }
              },
              onCompleted: (value) {
                if (mounted) {
                  widget.onCompleted?.call(value);
                }
              },
            ),
            SizedBox(height: 2.h),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                GestureDetector(
                  onTap: _canResend ? _resendOtp : null,
                  child: NormalText(
                    text: _canResend
                        ? "Resend"
                        : "Resend OTP in $_formattedResendTimer",
                    style: TextStyle(
                      color: _canResend ? AppColors.secondary : AppColors.grey,
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
          ],
        );
      },
    );
  }
}
