import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:ichargeon/core/constant/app_assets.dart';
import 'package:ichargeon/core/constant/app_strings.dart';
import 'package:ichargeon/core/theme/app_colors.dart';
import 'package:ichargeon/core/utils/common_widgets.dart/normal_text.dart';

class CameraErrorDialog extends StatelessWidget {
  final String errorCode;
  final VoidCallback onTryAgain;
  final VoidCallback onCancel;
  final VoidCallback? onGrantPermission;

  const CameraErrorDialog({
    super.key,
    required this.errorCode,
    required this.onTryAgain,
    required this.onCancel,
    this.onGrantPermission,
  });

  static const Color primaryColor = Color(0xFF6ABE55);
  static const Color lightColor = Color(0xFFE8F5E4);
  static const Color darkBackground = Color(0xFF121212);
  static const Color darkSurfaceColor = Color(0xFF1E1E1E);

  bool get isPermissionError => errorCode.toLowerCase().contains("permission");

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: darkBackground,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(
          color: primaryColor.withValues(alpha: 0.3),
          width: 1,
        ),
      ),
      elevation: 8,
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 80,
              height: 80,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: RadialGradient(
                  colors: [
                    Colors.red.withValues(alpha: 0.3),
                    darkBackground.withValues(alpha: 0.1),
                  ],
                  stops: const [0.1, 1.0],
                ),
              ),
              child: SvgPicture.asset(
                AppSvgs.cameraError,
                width: 40,
                colorFilter: ColorFilter.mode(
                  Colors.red,
                  BlendMode.srcIn,
                ),
              ),
            ),
            const SizedBox(height: 24),
            NormalText(
              text: isPermissionError
                  ? "Camera permission denied"
                  : 'Camera Error',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                fontFamily: AppStringsConstants.fontFamily,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 16),
            NormalText(
              text: isPermissionError
                  ? "Please enable camera permission in your settings to scan QR codes and rent a power bank."
                  : "Can't access camera. Check for permissions. If this issue persists, please contact support.",
              maxLine: 10,
              align: TextAlign.center,
              style: const TextStyle(
                fontSize: 14,
                fontFamily: AppStringsConstants.fontFamily,
                color: Colors.white70,
                height: 1.5,
              ),
            ),
            const SizedBox(height: 16),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 16),
              decoration: BoxDecoration(
                color: darkSurfaceColor,
                borderRadius: BorderRadius.circular(8),
                border: Border.all(
                  color: primaryColor.withValues(alpha: 0.2),
                ),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.error_outline,
                      size: 16, color: primaryColor.withValues(alpha: .7)),
                  const SizedBox(width: 8),
                  Expanded(
                    child: NormalText(
                      maxLine: 5,
                      text: 'Error Code: $errorCode',
                      style: TextStyle(
                          fontSize: 14,
                          fontFamily: AppStringsConstants.fontFamily,
                          fontWeight: FontWeight.w500,
                          color: primaryColor.withValues(alpha: .7)),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: isPermissionError
                  ? [
                      Expanded(
                        child: TextButton(
                          onPressed: onCancel,
                          style: TextButton.styleFrom(
                            side: BorderSide(
                              color: AppColors.secondary,
                              width: 1,
                            ),
                            padding: const EdgeInsets.symmetric(vertical: 12),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                          ),
                          child: const NormalText(
                            text: 'Cancel',
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w500,
                              fontFamily: AppStringsConstants.fontFamily,
                              color: Colors.white70,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: ElevatedButton(
                          onPressed: onGrantPermission,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: primaryColor,
                            foregroundColor: Colors.white,
                            padding: const EdgeInsets.symmetric(vertical: 12),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                            elevation: 0,
                          ),
                          child: const NormalText(
                            text: 'Open Settings',
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.bold,
                              fontFamily: AppStringsConstants.fontFamily,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ),
                    ]
                  : [
                      Expanded(
                        child: TextButton(
                          onPressed: onCancel,
                          style: TextButton.styleFrom(
                            side: BorderSide(
                              color: AppColors.secondary,
                              width: 1,
                            ),
                            padding: const EdgeInsets.symmetric(vertical: 12),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                          ),
                          child: const NormalText(
                            text: 'Cancel',
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w500,
                              fontFamily: AppStringsConstants.fontFamily,
                              color: Colors.white70,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: ElevatedButton(
                          onPressed: onTryAgain,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: primaryColor,
                            foregroundColor: Colors.white,
                            padding: const EdgeInsets.symmetric(vertical: 12),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                            elevation: 0,
                          ),
                          child: const NormalText(
                            text: 'Try Again',
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.bold,
                              fontFamily: AppStringsConstants.fontFamily,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ),
                    ],
            ),
          ],
        ),
      ),
    );
  }
}
