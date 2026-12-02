import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:ichargeon/core/constant/app_assets.dart';
import 'package:ichargeon/core/constant/app_strings.dart';
import 'package:ichargeon/core/theme/app_colors.dart';
import 'package:ichargeon/core/utils/app_utils/app_loader.dart';
import 'package:flutter/material.dart';

import 'package:ichargeon/core/utils/common_widgets.dart/bg_scaffold.dart';
import 'package:ichargeon/core/utils/common_widgets.dart/normal_text.dart';
import 'package:ichargeon/core/utils/common_widgets.dart/primary_button.dart';
import 'package:ichargeon/features/authentication/presentation/bloc/authentication_bloc.dart';

import '../widgets/widgets.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final phoneController = TextEditingController();
  final ScrollController _scrollController = ScrollController();
  final GlobalKey _phoneFieldKey = GlobalKey();

  @override
  void dispose() {
    phoneController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BgScaffold(
      imageBgColor: AppColors.black.withValues(alpha: .65),
      body: SafeArea(
        child: BlocBuilder<AuthenticationBloc, AuthenticationState>(
          builder: (context, state) {
            return Form(
              key: _formKey,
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

                  // Auto-scroll when keyboard appears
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
                    padding: EdgeInsets.only(bottom: keyboardHeight < 0 ? 0 : keyboardHeight),
                    duration: const Duration(milliseconds: 200),
                    curve: Curves.easeOut,
                    child: SingleChildScrollView(
                      controller: _scrollController,
                      padding: const EdgeInsets.symmetric(horizontal: 20.0),
                      child: Column(
                        key: _phoneFieldKey,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SizedBox(height: logoTopSpacing),
                          Center(
                            child: SvgPicture.asset(AppSvgs.logoWithText),
                          ),
                          SizedBox(height: formTopSpacing),
                          LoginForm(
                            formKey: _formKey,
                            phoneController: phoneController,
                            phoneFieldKey: _phoneFieldKey,
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            );
          },
        ),
      ),

      // *** FIXED KEYBOARD SAFE BUTTON ***
      bottomNavigationBar: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        curve: Curves.easeOut,

        // Keyboard-aware padding
        padding: EdgeInsets.only(
          left: 20,
          right: 20,
          bottom: MediaQuery.of(context).viewInsets.bottom > 0 ? 20 : 60,
        ),

        child: LoginButton(
          formKey: _formKey,
          phoneController: phoneController,
        ),
      ),
    );
  }
}

class LoginButton extends StatefulWidget {
  const LoginButton({
    super.key,
    required GlobalKey<FormState> formKey,
    required this.phoneController,
  }) : _formKey = formKey;

  final GlobalKey<FormState> _formKey;
  final TextEditingController phoneController;

  @override
  State<LoginButton> createState() => _LoginButtonState();
}

class _LoginButtonState extends State<LoginButton> {
  @override
  Widget build(BuildContext context) {
    return PrimaryButton(
      onPressed: () {
        if (widget._formKey.currentState!.validate()) {
          AppLoader.easyLoader();
          context.read<AuthenticationBloc>().add(
                AuthenticationEvent.sentOTP(
                  phoneNumber: widget.phoneController.text.trim(),
                  context: context,
                ),
              );
        }
      },
      child: NormalText(
        text: "Continue",
        style: const TextStyle(
          color: Colors.black,
          fontSize: 13,
          letterSpacing: .8,
          fontFamily: AppStringsConstants.fontFamily,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}
