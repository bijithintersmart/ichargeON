// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ichargeon/core/utils/app_utils/app_loader.dart';
import 'package:ichargeon/features/authentication/presentation/bloc/authentication_bloc.dart';
import 'package:ichargeon/features/authentication/presentation/widgets/resent_button_widget.dart';
import 'package:pin_code_fields/pin_code_fields.dart';

import 'package:ichargeon/core/theme/app_colors.dart';
import 'package:ichargeon/core/utils/common_widgets.dart/normal_text.dart';

import 'verification_text_widget.dart';

class VerifyOTPForm extends StatefulWidget {
  final void Function(String)? onChanged;
  final String phone;
  final GlobalKey<FormState>? formKey;
  final TextEditingController? controller;
  
  const VerifyOTPForm({
    super.key,
    this.onChanged,
    required this.phone,
    this.formKey,
    this.controller,
  });

  @override
  State<VerifyOTPForm> createState() => _VerifyOTPFormState();
}

class _VerifyOTPFormState extends State<VerifyOTPForm> {
  late StreamController<ErrorAnimationType> errorController;
  
  @override
  void initState() {
    super.initState();
    errorController = StreamController<ErrorAnimationType>();
  }

  @override
  void dispose() {
    errorController.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<AuthenticationBloc, AuthenticationState>(
      listener: (context, state) {
        if (state is AuthError && state.otpError != null) {
          // Trigger error animation when there's an OTP error
          WidgetsBinding.instance.addPostFrameCallback((_) {
            // Check if both this widget is still mounted before attempting operations
            if (mounted && errorController.hasListener) {
              errorController.add(ErrorAnimationType.shake);
            }
          });
        }
      },
      child: BlocBuilder<AuthenticationBloc, AuthenticationState>(
        builder: (context, state) {
          // Get the current error from the state
          String? currentOtpError = (state is AuthError) ? state.otpError : null;

          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              NormalText(
                text: "Enter OTP?",
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 25,
                  fontFamily: 'Golos Text',
                  fontWeight: FontWeight.w400,
                ),
              ),
              const SizedBox(height: 10),
              DecoratedText(
                text: "Enter the otp that has send to ",
                highlight: "+91 ${widget.phone}",
              ),
              const SizedBox(height: 15),
              PinCodeTextField(
                  enablePinAutofill: false,
                  autoUnfocus: true,
                  controller: widget.controller,
                  appContext: context,
                  hapticFeedbackTypes: HapticFeedbackTypes.medium,
                  length: 4,
                  separatorBuilder: (_, __) => SizedBox(
                        width: 20,
                      ),
                  obscureText: false,
                  errorAnimationController: errorController,
                  inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                  autoFocus: true,
                  mainAxisAlignment: MainAxisAlignment.start,
                  autovalidateMode: AutovalidateMode.disabled,
                  animationType: AnimationType.fade,
                  validator: (value) {
                    if (value!.isEmpty) {
                      return "Please enter your OTP";
                    }
                    if (value.length < 4) {
                      return "Please enter a valid OTP";
                    }
                    if (currentOtpError != null && currentOtpError.isNotEmpty) {
                      return currentOtpError;
                    } else {
                      return null;
                    }
                  },
                  errorTextSpace: 30,
                  textStyle: const TextStyle(
                    fontSize: 18,
                  ),
                  pinTheme: PinTheme(
                    shape: PinCodeFieldShape.box,
                    borderRadius: BorderRadius.circular(5),
                    fieldHeight: 60,
                    fieldWidth: 50,
                    errorBorderColor: Colors.red,
                    inactiveColor: AppColors.secondary,
                    selectedColor: AppColors.secondary,
                    activeColor: AppColors.secondary,
                    activeFillColor: Colors.white,
                  ),
                  cursorColor: AppColors.secondary,
                  animationDuration: const Duration(milliseconds: 300),
                  enableActiveFill: false,
                  keyboardType: TextInputType.number,
                  onCompleted: (value) {
                    if (widget.formKey?.currentState?.validate() ?? false) {
                      AppLoader.easyLoader();
                      context.read<AuthenticationBloc>().add(
                            AuthenticationEvent.verifyOTP(
                              phoneNumber: widget.phone,
                              otp: value,
                              context: context,
                            ),
                          );
                    }
                  },
                  onChanged: (value) {
                    // Clear the error state in the BLoC when user types (removes error)
                    if (currentOtpError != null) {
                      context.read<AuthenticationBloc>().add(AuthenticationEvent.started());
                    }
                    widget.onChanged!(value);
                  }),
              SizedBox(
                height: 10,
              ),
              ResendButton(
                resendCallback: () {
                  widget.controller?.clear();
                },
                phone: widget.phone,
              )
            ],
          );
        },
      ),
    );
  }
}