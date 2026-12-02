import 'package:flutter/material.dart';
import 'package:ichargeon/core/constant/app_strings.dart';
import 'package:ichargeon/core/theme/app_colors.dart';

class NotificationHeader extends StatelessWidget {
final String title;
  final Animation<double> fadeAnimation;

  const NotificationHeader({
    super.key,
    required this.title,
    required this.fadeAnimation,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 28, left: 24, right: 24),
      child: Column(
        children: [
          // Icon
          FadeTransition(
            opacity: fadeAnimation,
            child: Container(
              width: 64,
              height: 64,
              decoration: BoxDecoration(
                gradient: RadialGradient(
                  colors: [
                    AppColors.secondary.withValues(alpha: 0.15),
                    const Color(0xFF222222),
                  ],
                  stops: const [0.6, 1.0],
                  radius: 0.8,
                ),
                borderRadius: BorderRadius.circular(18),
                boxShadow: [
                  BoxShadow(
                    color: AppColors.secondary.withValues(alpha: 0.15),
                    blurRadius: 10,
                    spreadRadius: 1,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: Icon(
                Icons.assignment_turned_in_rounded,
                color: AppColors.secondary,
                size: 36,
              ),
            ),
          ),
          const SizedBox(height: 18),
          // Title
          FadeTransition(
            opacity: fadeAnimation,
            child: Text(
              title,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                fontFamily: AppStringsConstants.fontFamily,
                color: Colors.white,
                shadows: [
                  Shadow(
                    blurRadius: 3.0,
                    color: Color(0x66000000),
                    offset: Offset(0, 1),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
