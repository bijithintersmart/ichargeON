import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ichargeon/core/theme/app_colors.dart';
import 'package:ichargeon/core/utils/app_utils/app_loader.dart';
import 'package:ichargeon/features/authentication/presentation/bloc/authentication_bloc.dart';
import 'package:ichargeon/features/authentication/presentation/widgets/widgets.dart';

class ResendButton extends StatefulWidget {
  final String phone;
  final Duration duration;
  final Function()? resendCallback;
  final Function(int)? onSecUpdate;
  const ResendButton({
    super.key,
    required this.phone,
    this.onSecUpdate,
    this.duration = const Duration(seconds: 180),
    this.resendCallback,
  });
  @override
  State<ResendButton> createState() => ResendButtonState();
}

class ResendButtonState extends State<ResendButton> {
  late Timer _timer;
  bool isTimerComplete = false;
  int seconds = 0;
  @override
  void initState() {
    super.initState();
    startTimer();
  }

  void startTimer() {
    setState(() {
      isTimerComplete = false;
      seconds = widget.duration.inSeconds;
    });

    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      setState(() {
        if (seconds > 0) {
          seconds--;
          widget.onSecUpdate?.call(seconds);
        } else {
          isTimerComplete = true;
          widget.onSecUpdate?.call(0);
          timer.cancel();
        }
      });
    });
  }

  void restartTimer() {
    startTimer();
    if (widget.resendCallback != null) {
      widget.resendCallback!();
    }
  }

  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (isTimerComplete) {
      return DecoratedText(
        text: "",
        highlight: "Resend",
        onTap: () {
          AppLoader.easyLoader();
          context.read<AuthenticationBloc>().add(AuthenticationEvent.sentOTP(
                phoneNumber: widget.phone,
                context: context,
                enableNavigation: false,
              ));
          restartTimer();
        },
      );
    }
    String formattedTime;
    if (seconds >= 60) {
      int m = seconds ~/ 60;
      int s = seconds % 60;
      formattedTime = '${m.toString().padLeft(2, '0')}:${s.toString().padLeft(2, '0')}';
    } else {
      formattedTime = '${seconds}s';
    }

    return DecoratedText(
      text: "Resend OTP in ",
      highlight: formattedTime,
      hightlighColor: AppColors.white,
    );
  }
}
