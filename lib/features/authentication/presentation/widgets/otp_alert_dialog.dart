import 'package:flutter/material.dart';
import 'package:ichargeon/core/constant/app_strings.dart';
import 'package:ichargeon/core/theme/app_colors.dart';
import 'package:ichargeon/core/utils/app_utils/dialogs.dart';

class OtpAlertDialog extends StatelessWidget {
  final VoidCallback onStay;
  final VoidCallback onUpdateNumber;

  const OtpAlertDialog({
    super.key,
    required this.onStay,
    required this.onUpdateNumber,
  });

  Widget otpDialog(BuildContext context) {
    return AlertDialog(
      backgroundColor: Colors.black,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
        side: BorderSide(color: AppColors.secondary, width: 2),
      ),
      elevation: 8,
      title: Text(
        'Warning',
        style: TextStyle(
          fontFamily: AppStringsConstants.fontFamily,
          color: AppColors.secondary,
          fontWeight: FontWeight.bold,
          fontSize: 22,
          letterSpacing: 0.5,
        ),
        textAlign: TextAlign.center,
      ),
      content: Container(
        constraints: BoxConstraints(maxWidth: 320),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'You are about to leave the verification page',
              style: TextStyle(
                color: Colors.white,
                fontFamily: AppStringsConstants.fontFamily,
                fontWeight: FontWeight.bold,
                fontSize: 16,
                height: 1.3,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 20),
            Material(
              elevation: 3,
              color: Colors.black38,
              borderRadius: BorderRadius.circular(12),
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Text(
                  'If you go back, your current OTP code will be invalidated and you will need to request a new verification code.',
                  style: TextStyle(
                    fontFamily: AppStringsConstants.fontFamily,
                    color: Colors.white70,
                    fontSize: 14,
                    height: 1.5,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
            ),
            const SizedBox(height: 20),
            Text(
              'What would you like to do?',
              style: TextStyle(
                fontFamily: AppStringsConstants.fontFamily,
                color: Colors.white,
                fontSize: 15,
                fontWeight: FontWeight.w500,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () {
            Navigator.of(context).pop();
            onUpdateNumber();
          },
          style: TextButton.styleFrom(
            foregroundColor: Colors.white,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
              side: BorderSide(color: Colors.white30, width: 1),
            ),
          ),
          child: const Text(
            'UPDATE NUMBER',
            style: TextStyle(
              fontFamily: AppStringsConstants.fontFamily,
              fontWeight: FontWeight.w500,
              letterSpacing: 0.5,
            ),
          ),
        ),
        const SizedBox(width: 12),
        ElevatedButton(
          onPressed: () {
            Navigator.of(context).pop();
            onStay();
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.secondary,
            foregroundColor: Colors.black,
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
            elevation: 3,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
            ),
          ),
          child: const Text(
            'CONTINUE',
            style: TextStyle(
              fontFamily: AppStringsConstants.fontFamily,
              fontWeight: FontWeight.bold,
              letterSpacing: 0.5,
            ),
          ),
        ),
      ],
      actionsPadding: const EdgeInsets.all(20),
      actionsAlignment: MainAxisAlignment.center,
      buttonPadding: const EdgeInsets.symmetric(horizontal: 8),
    );
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (_, __) async {
        _showExitConfirmationDialog(context, AppColors.secondary);
      },
      child: otpDialog(context),
    );
  }

  void _showExitConfirmationDialog(BuildContext context, Color primaryColor) {
    ShowDialogs.alertDialog(
      context,
      alertWidget: otpDialog(context),
    );
  }
}
