import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ichargeon/core/constant/app_strings.dart';
import 'package:ichargeon/core/theme/app_colors.dart';
import 'package:ichargeon/core/utils/app_utils/app_logger.dart';
import 'package:ichargeon/core/utils/common_widgets.dart/normal_text.dart';
import 'package:ichargeon/features/package/presentation/bloc/package_bloc.dart';
import 'package:pin_code_fields/pin_code_fields.dart';

class OtpVerificationDialog extends StatefulWidget {
  final Function(String) onOtpVerified;
  final Function()? onSendOtp;
  final bool showResendButton;

  const OtpVerificationDialog({
    super.key,
    required this.onOtpVerified,
    this.onSendOtp,
    this.showResendButton = true,
  });

  @override
  State<OtpVerificationDialog> createState() => _OtpVerificationDialogState();
}

class _OtpVerificationDialogState extends State<OtpVerificationDialog> {
  late final PackageBloc _packageBloc;

  String otp = '';
  String? errorMessage;
  bool hasError = false;
  Timer? _resendTimer;
  int _resendTime = 180;
  bool _canResend = false;

  final _formKey = GlobalKey<FormState>();
  final StreamController<ErrorAnimationType> _errorController =
      StreamController<ErrorAnimationType>();
  final TextEditingController _textController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _packageBloc = context.read<PackageBloc>();
    _startResendTimer();
  }

  @override
  void dispose() {
    _resendTimer?.cancel();

    if (!_errorController.isClosed) {
      _errorController.close();
    }

    if (mounted) {
      try {
        _textController.removeListener(() {});
        _textController.dispose();
      } catch (_) {}
      _packageBloc.add(
        PackageEvent.clearData(
          otpError: null,
          otpSent: null,
          otpVerified: null,
        ),
      );
    }
    super.dispose();
  }

  void _startResendTimer() {
    _resendTime = 180;
    _canResend = false;
    _resendTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (mounted) {
        setState(() {
          if (_resendTime > 0) {
            _resendTime--;
          } else {
            _canResend = true;
            _resendTimer?.cancel();
          }
        });
      } else {
        timer.cancel();
      }
    });
  }

  void _handleResendOtp() {
    if (_canResend && mounted) {
      widget.onSendOtp?.call();
      _textController.clear();
      setState(() {
        otp = '';
        hasError = false;
        errorMessage = null;
      });
      _startResendTimer();
    }
  }

  String get _formattedResendTimer {
    if (_resendTime >= 60) {
      int m = _resendTime ~/ 60;
      int s = _resendTime % 60;
      return '${m.toString().padLeft(2, '0')}:${s.toString().padLeft(2, '0')}';
    }
    return '${_resendTime}s';
  }

  void _validateAndSubmit() {
    if (otp.length == 4) {
      if (mounted) {
        setState(() {
          hasError = false;
          errorMessage = null;
        });
        widget.onOtpVerified(otp);
      }
    } else {
      if (mounted) {
        setState(() {
          hasError = true;
          errorMessage = 'Please enter a valid 4-digit OTP';
        });
        _errorController.add(ErrorAnimationType.shake);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<PackageBloc, PackageState>(
      builder: (context, state) {
        final displayError = state.otpError ?? errorMessage;
        final showError = displayError != null;

        return Dialog(
          backgroundColor: Colors.transparent,
          elevation: 0,
          insetPadding: const EdgeInsets.symmetric(horizontal: 24),
          child: Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: AppColors.darkShade,
              borderRadius: BorderRadius.circular(24),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.3),
                  blurRadius: 15,
                  spreadRadius: 2,
                  offset: const Offset(0, 6),
                ),
              ],
              border: Border.all(
                color: AppColors.secondary.withValues(alpha: 0.3),
                width: 1.5,
              ),
            ),
            width: 320,
            child: Form(
              key: _formKey,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: AppColors.secondary.withValues(alpha: 0.1),
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      Icons.lock_outline,
                      color: AppColors.secondary,
                      size: 30,
                    ),
                  ),
                  const SizedBox(height: 16),
                  NormalText(
                    text: "Verify OTP",
                    style: TextStyle(
                      fontFamily: AppStringsConstants.fontFamily,
                      fontSize: 22,
                      fontWeight: FontWeight.w800,
                      color: AppColors.secondary,
                      letterSpacing: 0.5,
                      height: 1.2,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Container(
                    padding: const EdgeInsets.symmetric(
                        vertical: 12, horizontal: 12),
                    decoration: BoxDecoration(
                      color: AppColors.secondary.withValues(alpha: 0.05),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: NormalText(
                      text: "Enter the OTP sent to your mobile",
                      align: TextAlign.center,
                      style: TextStyle(
                        fontFamily: AppStringsConstants.fontFamily,
                        fontSize: 16,
                        color: AppColors.white.withValues(alpha: 0.9),
                        height: 1.5,
                        letterSpacing: 0.2,
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),
                  PinCodeTextField(
                    appContext: context,
                    hapticFeedbackTypes: HapticFeedbackTypes.medium,
                    length: 4,
                    obscureText: false,
                    controller: _textController,
                    errorAnimationController: _errorController,
                    inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                    autoFocus: true,
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    autovalidateMode: AutovalidateMode.disabled,
                    animationType: AnimationType.fade,
                    validator: (value) {
                      if (value!.isEmpty) {
                        return "Please enter your OTP";
                      }
                      if (value.length < 4) {
                        return "Please enter a valid OTP";
                      }
                      return null;
                    },
                    textStyle: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                    pinTheme: PinTheme(
                      shape: PinCodeFieldShape.box,
                      borderRadius: BorderRadius.circular(12),
                      fieldHeight: 60,
                      fieldWidth: 50,
                      errorBorderColor: Colors.red,
                      inactiveColor: AppColors.grey,
                      selectedColor: AppColors.secondary,
                      activeColor: AppColors.secondary,
                      activeFillColor: AppColors.black,
                      inactiveFillColor: AppColors.black,
                    ),
                    cursorColor: AppColors.secondary,
                    animationDuration: const Duration(milliseconds: 300),
                    enableActiveFill: false,
                    keyboardType: TextInputType.number,
                    onCompleted: (value) {
                      if (mounted) {
                        setState(() {
                          otp = value;
                        });
                      }
                    },
                    onChanged: (value) {
                      if (mounted) {
                        try {
                          context
                              .read<PackageBloc>()
                              .add(PackageEvent.clearData(otpError: null));
                        } catch (e, s) {
                          AppLogger.logError(e);
                          AppLogger.logError(s);
                        }
                        if (mounted) {
                          setState(() {
                            otp = value;
                            if (hasError) {
                              hasError = false;
                              errorMessage = null;
                            }
                          });
                        }
                      }
                    },
                  ),
                  if (showError)
                    Padding(
                      padding: const EdgeInsets.only(top: 8.0),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          const SizedBox(width: 10),
                          Icon(
                            Icons.error_outline,
                            color: Colors.red,
                            size: 20,
                          ),
                          const SizedBox(width: 4),
                          Text(
                            displayError,
                            style: Theme.of(context)
                                .textTheme
                                .bodyLarge
                                ?.copyWith(
                                  color: Colors.red,
                                  fontFamily: AppStringsConstants.fontFamily,
                                ),
                          ),
                        ],
                      ),
                    ),
                  const SizedBox(height: 20),
                  if (widget.showResendButton)
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        if (_canResend)
                          InkWell(
                            onTap: _handleResendOtp,
                            child: NormalText(
                              text: "Resend",
                              style: TextStyle(
                                fontFamily: AppStringsConstants.fontFamily,
                                fontSize: 14,
                                color: AppColors.secondary,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          )
                        else
                          NormalText(
                            text: "Resend OTP in $_formattedResendTimer",
                            style: TextStyle(
                              fontFamily: AppStringsConstants.fontFamily,
                              fontSize: 14,
                              color: AppColors.grey,
                            ),
                          ),
                      ],
                    ),
                  const SizedBox(height: 28),
                  Row(
                    children: [
                      Expanded(
                        child: TextButton(
                          onPressed: () => Navigator.of(context).pop(),
                          style: TextButton.styleFrom(
                            backgroundColor: AppColors.greyShade,
                            foregroundColor: Colors.white,
                            elevation: 3,
                            maximumSize: const Size(100, 50),
                            minimumSize: const Size(100, 50),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(16),
                              side: BorderSide(
                                color: AppColors.secondary,
                                width: 1.0,
                              ),
                            ),
                          ),
                          child: Text(
                            "CANCEL",
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: AppColors.secondary,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: ElevatedButton(
                          onPressed: _validateAndSubmit,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.secondary,
                            foregroundColor: Colors.black,
                            padding: const EdgeInsets.symmetric(vertical: 14),
                            elevation: 6,
                            shadowColor: Colors.black87,
                            maximumSize: const Size(100, 50),
                            minimumSize: const Size(100, 50),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(16),
                            ),
                          ),
                          child: const Text(
                            "VERIFY",
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

class OtpVerificationDialogHelper {
  static Future<String?> show(
    BuildContext context, {
    required Function(String) onOtpVerified,
    Function()? onSendOtp,
    bool showResendButton = true,
  }) async {
    return showDialog<String>(
      context: context,
      barrierDismissible: false,
      barrierColor: Colors.black.withValues(alpha: .7),
      builder: (BuildContext context) {
        return OtpVerificationDialog(
          onOtpVerified: (otp) {
            onOtpVerified(otp);
          },
          onSendOtp: onSendOtp,
          showResendButton: showResendButton,
        );
      },
    );
  }
}
