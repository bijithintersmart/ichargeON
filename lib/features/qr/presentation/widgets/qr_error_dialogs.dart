part of '../pages/qr_view_screen.dart';

void showCameraErrorDialog(BuildContext context, String errorCode) {
  if (!context.mounted) return;

  WidgetsBinding.instance.addPostFrameCallback((_) {
    if (!context.mounted) return;
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => CameraErrorDialog(
        errorCode: errorCode,
        onTryAgain: () => Navigator.pop(context),
        onCancel: () {
          Navigator.of(context).pop();
          context.pop();
        },
        onGrantPermission: () async {
          Navigator.pop(context);
          await openAppSettings();
        },
      ),
    );
  });
}

Future<void> showQRScanErrorDialog(
    BuildContext context, String errorCode) async {
  if (!context.mounted) return;

  WidgetsBinding.instance.addPostFrameCallback((_) {
    if (!context.mounted) return;
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => QRScanErrorDialog(
        errorCode: errorCode,
        onTryAgain: () => Navigator.of(context).pop(),
        onCancel: () => Navigator.of(context).pop(),
      ),
    );
  });
}
