part of '../pages/qr_view_screen.dart';

Future<bool> requestCameraPermission(BuildContext context) async {
  final status = await Permission.camera.status;

  if (status.isGranted) return true;

  if (status.isPermanentlyDenied && context.mounted) {
    await ShowDialogs.alertDialog(
      context,
      title: const Text("Camera Permission Required"),
      content: const Text(
        "Please enable camera permission in your phone settings to scan QR codes.",
      ),
      actions: [
        ElevatedButton(
          onPressed: () async => await openAppSettings(),
          child: const Text("Open Settings"),
        ),
      ],
    );
    return false;
  }

  final result = await Permission.camera.request();

  if (result.isGranted) return true;

  if (result.isDenied && context.mounted) {
    await ShowDialogs.alertDialog(
      context,
      title: const Text("Camera Access Needed"),
      content: const Text("We need camera access to scan QR codes."),
      actions: [
        ElevatedButton(
          onPressed: () => Navigator.pop(context),
          child: const Text("Retry"),
        ),
      ],
    );
  }

  return false;
}
