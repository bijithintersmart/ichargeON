import 'package:flutter/material.dart';
import 'package:ichargeon/core/utils/common_widgets.dart/app_message_dialog.dart';

class QRScanErrorDialog extends StatelessWidget {
  final String? errorCode;
  final VoidCallback onTryAgain;
  final VoidCallback onCancel;

  const QRScanErrorDialog({
    super.key,
    this.errorCode,
    required this.onTryAgain,
    required this.onCancel,
  });

  @override
  Widget build(BuildContext context) {
    return AppMessageDialog(
      icon: Icons.qr_code_scanner_rounded,
      title: "Couldn't read that QR",
      message: errorCode ??
          'Hold your phone steady and keep the whole code inside the frame.',
      primaryLabel: 'Scan Again',
      onPrimary: onTryAgain,
    );
  }
}
