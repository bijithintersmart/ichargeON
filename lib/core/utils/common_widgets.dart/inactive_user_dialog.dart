import 'package:flutter/material.dart';
import 'package:ichargeon/core/constant/app_strings.dart';
import 'package:ichargeon/core/theme/app_colors.dart';

class InactiveUserDialog extends StatelessWidget {
  final VoidCallback onOk;
  final bool isBlocked;
  final String? title;
  final String? message;
  final IconData icon;
  final bool dismissible;
  const InactiveUserDialog({
    super.key,
    required this.onOk,
    this.isBlocked = false,
    this.title,
    this.message,
    this.icon = Icons.block_rounded,
    this.dismissible = false,
  });

  static const Color _darkBackground = Color(0xFF212121);
  Color get _primaryColor => AppColors.secondary;

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: dismissible,
      child: Dialog(
        backgroundColor: Colors.transparent,
        elevation: 0,
        child: Container(
          decoration: BoxDecoration(
            color: _darkBackground,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(
                color: _primaryColor.withValues(alpha: 0.4), width: 1),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 28),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, size: 44, color: _primaryColor),
              const SizedBox(height: 20),
              Text(
                title ?? (isBlocked ? "Account Blocked" : "Account Inactive"),
                style: TextStyle(
                  fontFamily: AppStringsConstants.fontFamily,
                  color: Colors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 12),
              Text(
                message ??
                    (isBlocked
                        ? "Your account has been blocked by the admin. Please contact support for assistance."
                        : "Your account has been deactivated by the admin. Please contact support for assistance."),
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontFamily: AppStringsConstants.fontFamily,
                  color: Colors.white70,
                  fontSize: 14,
                  height: 1.3,
                ),
              ),
              const SizedBox(height: 28),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: onOk,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: _primaryColor,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  child: const Text(
                    "OK",
                    style: TextStyle(
                      fontFamily: AppStringsConstants.fontFamily,
                      color: Colors.white,
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
