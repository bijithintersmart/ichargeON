import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:ichargeon/core/constant/app_assets.dart';
import 'package:ichargeon/core/constant/app_strings.dart';
import 'package:ichargeon/core/utils/app_utils/app_life_cylcle_util.dart';
import 'package:ichargeon/core/utils/common_widgets.dart/normal_text.dart';
import 'package:permission_handler/permission_handler.dart';

class CameraPermissionErrorScreen extends StatelessWidget {
  const CameraPermissionErrorScreen({super.key});

  static const Color primaryColor = Color(0xFF6ABE55);
  static const Color darkBackgroundColor = Color(0xFF121212);
  static const Color surfaceColor = Color(0xFF1E1E1E);

  Future<void> _requestCameraPermission(BuildContext context) async {
    final status = await Permission.camera.request();

    if (status.isGranted && context.mounted) {
      if (GoRouter.of(context).canPop()) {
        GoRouter.of(context).pop(true);
      }
    } else {
      if (context.mounted) {
        if (status.isPermanentlyDenied) {
          showDialog(
            context: context,
            builder: (context) => AlertDialog(
              backgroundColor: surfaceColor,
              title: const NormalText(
                text: 'Permission Required',
                style: TextStyle(color: Colors.white),
              ),
              content: const NormalText(
                text:
                    'Camera permission has been denied. Please enable it in app settings to use QR scanning.',
                style: TextStyle(color: Colors.white70),
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.of(context).pop(),
                  child: const NormalText(
                    text: 'OK',
                    style: TextStyle(color: primaryColor),
                  ),
                ),
              ],
            ),
          );
        }
      }
    }
  }

  Future<void> _openAppSettingsAndNavigate(BuildContext context) async {
    final opened = await openAppSettings();
    if (opened && context.mounted) {
      AppLifecycleUtil.instance.resetOnResume();
      AppLifecycleUtil.instance.listen(
        onResume: () {
          if (context.mounted && GoRouter.of(context).canPop()) {
            GoRouter.of(context).pop();
          }
        },
      );

      if (GoRouter.of(context).canPop()) {
        GoRouter.of(context).pop();
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (_, __) {},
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
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 24.0),
              child: Column(
                children: [
                  SizedBox(
                    height: kToolbarHeight,
                  ),
                  Container(
                    width: 120,
                    height: 120,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: surfaceColor,
                      border: Border.all(
                        color: Colors.red.withValues(alpha: 0.3),
                        width: 2,
                      ),
                    ),
                    child: Center(
                      child: SvgPicture.asset(
                        AppSvgs.cameraError,
                        width: 60,
                        height: 60,
                        colorFilter: ColorFilter.mode(
                          Colors.red,
                          BlendMode.srcIn,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 32),
                  const NormalText(
                    text: 'Camera Permission Required',
                    align: TextAlign.center,
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 16),
                  const NormalText(
                    text:
                        'Access to your camera is needed to scan QR codes for power bank rentals. Without camera access, you won\'t be able to rent or return power banks.',
                    align: TextAlign.center,
                    maxLine: 10,
                    style: TextStyle(
                      fontSize: 16,
                      fontFamily: AppStringsConstants.fontFamily,
                      color: Colors.grey,
                    ),
                  ),
                  const SizedBox(height: 32),
                  Container(
                    width: double.infinity,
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
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Icon(
                              Icons.info_outline,
                              color: Colors.orange,
                              size: 24,
                            ),
                            const SizedBox(width: 12),
                            const Expanded(
                              child: NormalText(
                                text: 'How to enable camera access:',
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
                        const SizedBox(height: 12),
                        _buildStep(1, "Choose one of the buttons below"),
                        const SizedBox(height: 8),
                        _buildStep(2,
                            "If 'Try Again' doesn't work, tap 'Open Settings'"),
                        const SizedBox(height: 8),
                        _buildStep(3, "Enable 'Camera' permission in settings"),
                        const SizedBox(height: 8),
                        _buildStep(4, "Return to the app to continue"),
                      ],
                    ),
                  ),
                  const SizedBox(height: 36),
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
                      text: 'Try Again',
                      style: TextStyle(
                        fontFamily: AppStringsConstants.fontFamily,
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  OutlinedButton(
                    onPressed: () => _openAppSettingsAndNavigate(context),
                    style: OutlinedButton.styleFrom(
                      side: BorderSide(
                        color: primaryColor,
                        width: 1,
                      ),
                      foregroundColor: primaryColor,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      minimumSize: const Size(double.infinity, 56),
                    ),
                    child: const NormalText(
                      text: 'Open Settings',
                      style: TextStyle(
                        fontFamily: AppStringsConstants.fontFamily,
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  TextButton(
                    onPressed: () {
                      if (GoRouter.of(context).canPop()) {
                        GoRouter.of(context).pop(false);
                      }
                    },
                    child: const NormalText(
                      text: 'Go Back',
                      style: TextStyle(
                        fontFamily: AppStringsConstants.fontFamily,
                        fontSize: 14,
                        color: Colors.grey,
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

  Widget _buildStep(int number, String description) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 24,
          height: 24,
          decoration: BoxDecoration(
            color: primaryColor.withValues(alpha: 0.2),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: primaryColor, width: 1),
          ),
          child: Center(
            child: NormalText(
              text: '$number',
              style: const TextStyle(
                fontSize: 12,
                fontFamily: AppStringsConstants.fontFamily,
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: NormalText(
            text: description,
            style: const TextStyle(
              fontSize: 14,
              fontFamily: AppStringsConstants.fontFamily,
              color: Colors.white70,
            ),
          ),
        ),
      ],
    );
  }
}
