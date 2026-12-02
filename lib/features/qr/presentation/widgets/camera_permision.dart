import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:ichargeon/core/constant/app_strings.dart';
import 'package:ichargeon/core/router/go_route.dart';
import 'package:ichargeon/core/utils/app_utils/app_life_cylcle_util.dart';
import 'package:ichargeon/core/utils/app_utils/functions.dart';
import 'package:ichargeon/core/utils/common_widgets.dart/normal_text.dart';
import 'package:permission_handler/permission_handler.dart';

class CameraPermissionScreen extends StatelessWidget {
  const CameraPermissionScreen({super.key});

  static const Color primaryColor = Color(0xFF6ABE55);
  static const Color darkBackgroundColor = Color(0xFF121212);
  static const Color surfaceColor = Color(0xFF1E1E1E);

  Future<void> _requestCameraPermission(BuildContext context) async {
    final status = await Permission.camera.status;

    if (status.isGranted && context.mounted) {
      if (GoRouter.of(context).canPop()) {
        GoRouter.of(context).pop();
      }
      return;
    }

    if (status.isPermanentlyDenied && context.mounted) {
      showDialog(
        context: context,
        builder: (context) => AlertDialog(
          title: const Text('Permission Required'),
          content: const Text(
            'Camera permission is permanently denied. Please enable it from app settings.',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Cancel'),
            ),
            TextButton(
              onPressed: () async {
                final opened = await openAppSettings();
                if (opened && context.mounted) {
                  Navigator.of(context).pop();
                  AppLifecycleUtil.instance.resetOnResume();
                  AppLifecycleUtil.instance.listen(
                    onResume: () async {
                      final newStatus = await Permission.camera.status;
                      if (newStatus.isGranted && context.mounted) {
                        if (GoRouter.of(context).canPop()) {
                          GoRouter.of(context).pop();
                        }
                      }
                    },
                  );
                }
              },
              child: const Text('Open Settings'),
            ),
          ],
        ),
      );
      return;
    }

    if (status.isDenied) {
      scaffoldToast(
        "Camera permission is required to scan QR codes.",
        action: SnackBarAction(
          label: "Retry",
          onPressed: () => _requestCameraPermission(context),
        ),
      );
      return;
    }
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (bool didPop, dynamic result) {
        if (didPop) return;
        GoRouter.of(context).go(Routes.HOME);
      },
      child: Scaffold(
        body: Container(
          width: double.infinity,
          height: double.infinity,
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [darkBackgroundColor, Color(0xFF1A1A1A)],
            ),
          ),
          child: SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24.0),
              child: Column(
                children: [
                  const Spacer(flex: 2),
                  Stack(
                    alignment: Alignment.center,
                    children: [
                      Container(
                        width: 200,
                        height: 200,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          boxShadow: [
                            BoxShadow(
                              color: primaryColor.withValues(alpha: 0.2),
                              blurRadius: 80,
                              spreadRadius: 10,
                            ),
                          ],
                        ),
                      ),
                      Positioned(
                        right: 35,
                        child: Container(
                          width: 60,
                          height: 120,
                          decoration: BoxDecoration(
                            color: Colors.grey[800],
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(
                              color: Colors.grey[600]!,
                              width: 2,
                            ),
                          ),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              const SizedBox(height: 10),
                              for (int i = 0; i < 4; i++)
                                Padding(
                                  padding:
                                      const EdgeInsets.symmetric(vertical: 4.0),
                                  child: Container(
                                    width: 30,
                                    height: 8,
                                    decoration: BoxDecoration(
                                      color: i < 3
                                          ? primaryColor
                                          : Colors.grey[600],
                                      borderRadius: BorderRadius.circular(4),
                                    ),
                                  ),
                                ),
                              const Spacer(),
                              Container(
                                width: 20,
                                height: 8,
                                color: Colors.grey[600],
                                margin: const EdgeInsets.only(bottom: 10),
                              ),
                            ],
                          ),
                        ),
                      ),
                      Positioned(
                        left: 35,
                        child: Container(
                          width: 100,
                          height: 100,
                          decoration: BoxDecoration(
                            color: surfaceColor.withValues(alpha: 0.7),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: CustomPaint(
                            painter: QRCodePainter(),
                          ),
                        ),
                      ),
                      Positioned(
                        left: 35,
                        child: Container(
                          width: 100,
                          height: 2,
                          color: primaryColor,
                        ),
                      ),
                      // Connection arrow
                      // Positioned(
                      //   child: CustomPaint(
                      //     painter: ArrowPainter(primaryColor),
                      //     size: const Size(40, 20),
                      //   ),
                      // ),
                    ],
                  ),
                  const SizedBox(height: 50),
                  const NormalText(
                    text: 'Scan to Rent Power Banks',
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 16),
                  const NormalText(
                    text:
                        'We need camera access to scan QR codes on our power bank machines. This allows you to quickly rent and pay for a power bank when you need it.',
                    align: TextAlign.center,
                    style: TextStyle(
                      fontSize: 16,
                      fontFamily: AppStringsConstants.fontFamily,
                      color: Colors.grey,
                    ),
                  ),
                  const SizedBox(height: 24),
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: surfaceColor,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: primaryColor.withValues(alpha: 0.3),
                        width: 1,
                      ),
                    ),
                    child: Column(
                      children: [
                        const Row(
                          children: [
                            Icon(
                              Icons.battery_charging_full,
                              color: primaryColor,
                              size: 24,
                            ),
                            SizedBox(width: 12),
                            Expanded(
                              child: NormalText(
                                text: 'How it works:',
                                style: TextStyle(
                                  fontFamily: AppStringsConstants.fontFamily,
                                  color: Colors.white,
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        const Row(
                          children: [
                            SizedBox(width: 36),
                            Expanded(
                              child: NormalText(
                                text:
                                    '1. Scan the QR code on the machine\n2. App validates the machine location\n3. Pay securely through the app\n4. Power bank unlocks for you to use',
                                style: TextStyle(
                                  fontFamily: AppStringsConstants.fontFamily,
                                  color: Colors.white70,
                                  fontSize: 14,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const Spacer(flex: 3),
                  ElevatedButton(
                    onPressed: () => _requestCameraPermission(context),
                    style: ElevatedButton.styleFrom(
                      foregroundColor: Colors.white,
                      backgroundColor: primaryColor,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      minimumSize: const Size(double.infinity, 56),
                      elevation: 3,
                    ),
                    child: const NormalText(
                      text: 'Enable Camera for Rental',
                      style: TextStyle(
                        fontFamily: AppStringsConstants.fontFamily,
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class QRCodePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final Paint paint = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.fill;

    final double cellSize = size.width / 10;

    for (int i = 0; i < 10; i++) {
      for (int j = 0; j < 10; j++) {
        if ((i == 0 || i == 9 || j == 0 || j == 9) ||
            (i > 1 && i < 8 && j > 1 && j < 8 && (i + j) % 3 == 0)) {
          canvas.drawRect(
            Rect.fromLTWH(i * cellSize, j * cellSize, cellSize, cellSize),
            paint,
          );
        }
      }
    }

    // Add position markers (the three large squares in QR codes)
    // Top-left
    _drawPositionMarker(canvas, 0, 0, cellSize * 3, paint);
    // Top-right
    _drawPositionMarker(
        canvas, size.width - cellSize * 3, 0, cellSize * 3, paint);
    // Bottom-left
    _drawPositionMarker(
        canvas, 0, size.height - cellSize * 3, cellSize * 3, paint);
  }

  void _drawPositionMarker(
      Canvas canvas, double x, double y, double size, Paint paint) {
    // Outer square
    canvas.drawRect(Rect.fromLTWH(x, y, size, size), paint);

    // Inner square (white)
    final Paint whitePaint = Paint()..color = Colors.black;
    canvas.drawRect(
        Rect.fromLTWH(x + size / 6, y + size / 6, size * 2 / 3, size * 2 / 3),
        whitePaint);

    // Center square
    canvas.drawRect(
        Rect.fromLTWH(x + size / 3, y + size / 3, size / 3, size / 3), paint);
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => false;
}

class ArrowPainter extends CustomPainter {
  final Color color;

  ArrowPainter(this.color);

  @override
  void paint(Canvas canvas, Size size) {
    final Paint paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2;

    final Path path = Path()
      ..moveTo(0, size.height / 2)
      ..lineTo(size.width - 10, size.height / 2);

    // Arrow head
    path.moveTo(size.width - 10, size.height / 2 - 8);
    path.lineTo(size.width, size.height / 2);
    path.lineTo(size.width - 10, size.height / 2 + 8);

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => false;
}
