import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ichargeon/core/constant/app_strings.dart';
import 'package:ichargeon/core/theme/app_colors.dart';
import 'package:ichargeon/core/utils/app_utils/app_loader.dart';
import 'package:ichargeon/core/utils/app_utils/extension.dart';

import 'package:ichargeon/core/utils/app_utils/functions.dart';
import 'package:ichargeon/core/utils/common_widgets.dart/input_field_widget.dart';
import 'package:ichargeon/core/utils/common_widgets.dart/normal_text.dart';
import 'package:ichargeon/features/authentication/presentation/bloc/authentication_bloc.dart';

class LoginForm extends StatefulWidget {
  const LoginForm({
    super.key,
    required this.phoneController,
    required this.formKey,
    this.phoneFieldKey,
  });
  final GlobalKey<FormState> formKey;
  final TextEditingController phoneController;
  final GlobalKey? phoneFieldKey;

  @override
  State<LoginForm> createState() => _LoginFormState();
}

class _LoginFormState extends State<LoginForm> {
  String? phoneError;
  final FocusNode _phoneFocusNode = FocusNode();

  @override
  void initState() {
    super.initState();

    _phoneFocusNode.addListener(() {
      if (_phoneFocusNode.hasFocus) {}
    });
  }

  @override
  void dispose() {
    _phoneFocusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AuthenticationBloc, AuthenticationState>(
      builder: (context, state) {
        if (state is AuthError && state.phoneError != null) {
          phoneError = state.phoneError;
        } else {
          phoneError = null;
        }

        final keyboardHeight = MediaQuery.of(context).viewInsets.bottom;

        return AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          curve: Curves.easeOut,
          margin: EdgeInsets.only(
            top: keyboardHeight > 0 ? 10 : 0,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              NormalText(
                text: "Login",
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 25,
                  fontFamily: AppStringsConstants.fontFamily,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(
                height: 10,
              ),
              NormalText(
                text: "Enter Mobile Number",
                style: TextStyle(
                  color: AppColors.grey,
                  fontSize: 14,
                  fontWeight: FontWeight.w400,
                  fontFamily: AppStringsConstants.fontFamily,
                ),
              ),
              const SizedBox(
                height: 10,
              ),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    width: 60,
                    height: 60,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10),
                        color: AppColors.black.withValues(alpha: .7),
                        border:
                            Border.all(width: 2, color: AppColors.secondary)),
                    child: const NormalText(text: "+91"),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: InputField(
                        maxLine: 1,
                        maxLength: 10,
                        autovalidateMode: AutovalidateMode.onUserInteraction,
                        controller: widget.phoneController,
                        focusNode: _phoneFocusNode,
                        labelText: "Enter your phone number",
                        hideLabel: true,
                        fillColors: AppColors.black.withValues(alpha: .7),
                        errorMessage: phoneError,
                        readOnly: false,
                        onChanged: (value) {
                          if (value.length == 10) {
                            FocusScope.of(context).unfocus();
                          }
                          phoneError = null;
                          context
                              .read<AuthenticationBloc>()
                              .add(AuthenticationEvent.started());
                          setState(() {});
                        },
                        contentPadding: const EdgeInsets.symmetric(
                            horizontal: 15, vertical: 18),
                        keyboardType: TextInputType.number,
                        inputFormatters: [
                          FilteringTextInputFormatter.digitsOnly,
                        ],
                        textInputAction: TextInputAction.done,
                        onFieldSubmitted: (value) {
                          if (widget.formKey.currentState!.validate()) {
                            AppLoader.easyLoader();
                            context.read<AuthenticationBloc>().add(
                                  AuthenticationEvent.sentOTP(
                                    phoneNumber:
                                        widget.phoneController.text.trim(),
                                    context: context,
                                  ),
                                );
                          }
                        },
                        validator: (String? value) {
                          if (value == null || value.trim().isEmpty) {
                            return "Please enter your mobile number or email";
                          }
                          final bool isNumeric =
                              RegExp(r'^\d+$').hasMatch(value);
                          final bool isValidEmail = RegExp(
                                  r"^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$")
                              .hasMatch(value);
                          if (isNumeric && !value.isValidPhoneNumber) {
                            return "Please enter a valid phone number";
                          }
                          if (!isNumeric && !isValidEmail) {
                            return "Please enter a valid email";
                          }
                          return null;
                        }),
                  ),
                ],
              ),
              const SizedBox(
                height: 10,
              ),
              NormalText(
                text: "We'll send you an OTP via sms to confirm your number.",
                style: TextStyle(
                  color: AppColors.grey,
                  fontSize: 12,
                  fontFamily: AppStringsConstants.fontFamily,
                  fontWeight: FontWeight.w400,
                  height: 1.42,
                ),
              ),
              SizedBox(
                height:
                    getDeviceHeight(context) * (keyboardHeight > 0 ? .01 : .03),
              ),
            ],
          ),
        );
      },
    );
  }
}
