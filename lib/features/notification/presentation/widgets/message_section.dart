import 'package:flutter/material.dart';
import 'package:ichargeon/core/constant/app_strings.dart';

class MessageSection extends StatelessWidget {
  final String message;
  final Animation<double> fadeAnimation;

  const MessageSection({
    super.key,
    required this.message,
    required this.fadeAnimation,
  });

  @override
  Widget build(BuildContext context) {
    return FadeTransition(
      opacity: fadeAnimation,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(24, 18, 24, 18),
        child: Text(
          message,
          style: TextStyle(
            fontSize: 15.5,
            fontFamily: AppStringsConstants.fontFamily,
            color: Colors.white.withValues(alpha: 0.95),
            height: 1.5,
            letterSpacing: 0.2,
          ),
          textAlign: TextAlign.center,
        ),
      ),
    );
  }
}
