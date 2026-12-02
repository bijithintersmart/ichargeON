import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:ichargeon/core/constant/app_assets.dart';
import 'package:ichargeon/core/constant/app_strings.dart';
import 'package:ichargeon/core/theme/app_colors.dart';
import 'package:ichargeon/core/utils/app_utils/app_loader.dart';
import 'package:ichargeon/core/utils/app_utils/dialogs.dart';
import 'package:ichargeon/core/utils/common_widgets.dart/bg_scaffold.dart';

import 'package:ichargeon/core/utils/common_widgets.dart/normal_text.dart';
import 'package:ichargeon/core/utils/common_widgets.dart/primary_button.dart';
import 'package:ichargeon/features/authentication/presentation/bloc/authentication_bloc.dart';
import 'package:ichargeon/features/authentication/presentation/widgets/otp_alert_dialog.dart';

import '../widgets/widgets.dart';

class VerifyOtpScreen extends StatefulWidget {
  const VerifyOtpScreen({
    super.key,
    required this.phone,
  });

  final String phone;

  @override
  State<VerifyOtpScreen> createState() => _VerifyOtpScreenState();
}

class _VerifyOtpScreenState extends State<VerifyOtpScreen> {
  String otp = '';
  late TextEditingController controller;
  final _formKey = GlobalKey<FormState>();
  final ScrollController _scrollController = ScrollController();
  final GlobalKey _otpFieldKey = GlobalKey();

  @override
  void initState() {
    super.initState();
    controller = TextEditingController();
  }

  @override
  void dispose() {
    // controller?.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  void showOtpExitWarning(BuildContext context) {
    ShowDialogs.alertDialog(
      context,
      alertWidget: OtpAlertDialog(
        onStay: () {
          Navigator.of(context).pop();
        },
        onUpdateNumber: () {
          Navigator.of(context).pop();
        },
      ),
    );
  }

/*
PopScope(
canPop: true,
onPopInvokedWithResult: (value, result) {
  showOtpExitWarning(context);
},
*/

  @override
  Widget build(BuildContext context) {
    return BlocListener<AuthenticationBloc, AuthenticationState>(
      listener: (context, state) {
        // Clear the controller when there's an OTP error
        if (state is AuthError && state.otpError != null) {
          WidgetsBinding.instance.addPostFrameCallback((_) {
            if (mounted) {
              controller.clear();
            }
          });
        }
      },
      child: BlocBuilder<AuthenticationBloc, AuthenticationState>(
        builder: (context, state) {
          return BgScaffold(
            imageBgColor: AppColors.black.withValues(alpha: .65),
            body: SafeArea(
              child: Form(
                key: _formKey,
                autovalidateMode: AutovalidateMode.onUserInteraction,
                child: LayoutBuilder(
                  builder: (context, constraints) {
                    final keyboardHeight =
                        MediaQuery.of(context).viewInsets.bottom;
                    final availableHeight = constraints.maxHeight;

                    final logoTopSpacing = keyboardHeight > 0
                        ? availableHeight * 0.08
                        : availableHeight * 0.13;

                    final formTopSpacing = keyboardHeight > 0
                        ? availableHeight * 0.12
                        : availableHeight * 0.19;
                    WidgetsBinding.instance.addPostFrameCallback((_) {
                      if (MediaQuery.of(context).viewInsets.bottom > 0) {
                        Future.delayed(const Duration(milliseconds: 100), () {
                          if (_scrollController.hasClients) {
                            _scrollController.animateTo(
                              0,
                              duration: const Duration(milliseconds: 200),
                              curve: Curves.easeOut,
                            );
                          }
                        });
                      }
                    });

                    return AnimatedPadding(
                      padding: EdgeInsets.only(bottom: keyboardHeight),
                      duration: const Duration(milliseconds: 200),
                      curve: Curves.easeOut,
                      child: SingleChildScrollView(
                        controller: _scrollController,
                        padding: const EdgeInsets.symmetric(horizontal: 20.0),
                        child: Column(
                          key: _otpFieldKey,
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            SizedBox(height: logoTopSpacing),
                            Center(
                              child: SvgPicture.asset(AppSvgs.logoWithText),
                            ),
                            SizedBox(height: formTopSpacing),
                            VerifyOTPForm(
                              phone: widget.phone,
                              formKey: _formKey,
                              controller: controller,
                              onChanged: (value) {
                                if (mounted) {
                                  setState(() {
                                    otp = value;
                                  });
                                }
                              },
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
            ),
            bottomNavigationBar: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              curve: Curves.easeOut,
              padding: EdgeInsets.only(
                left: 20,
                right: 20,
                bottom: MediaQuery.of(context).viewInsets.bottom > 0 ? 20 : 60,
              ),
              child: PrimaryButton(
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    AppLoader.easyLoader();
                    context.read<AuthenticationBloc>().add(
                          AuthenticationEvent.verifyOTP(
                            phoneNumber: widget.phone,
                            otp: otp,
                            context: context,
                          ),
                        );
                  }
                },
                child: NormalText(
                  text: "Login",
                  style: const TextStyle(
                    color: Colors.black,
                    fontSize: 15,
                    fontFamily: AppStringsConstants.fontFamily,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
