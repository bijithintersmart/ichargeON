import 'package:flutter/material.dart';
import 'package:ichargeon/core/constant/app_strings.dart';
import 'package:ichargeon/core/utils/app_utils/functions.dart';
import 'package:ichargeon/core/utils/common_widgets.dart/normal_text.dart';

class UpdateAvailableDialog extends StatelessWidget {
  final String currentVersion;
  final String newVersion;
  final List<String> newFeatures;
  final VoidCallback onSkip;

  const UpdateAvailableDialog({
    super.key,
    required this.currentVersion,
    required this.newVersion,
    required this.newFeatures,
    required this.onSkip,
  });

  static const Color primaryColor = Color(0xFF6ABE55);
  static const Color background = Color(0xFF1A1A1A);
  static const Color surface = Color(0xFF242424);
  static const String _font = AppStringsConstants.fontFamily;

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: background,
      elevation: 0,
      insetPadding: const EdgeInsets.symmetric(horizontal: 28, vertical: 24),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(24),
        side: const BorderSide(color: Colors.white10),
      ),
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Center(
              child: Container(
                width: 56,
                height: 56,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: primaryColor.withValues(alpha: 0.14),
                ),
                child: const Icon(Icons.system_update_rounded,
                    size: 28, color: primaryColor),
              ),
            ),
            const SizedBox(height: 20),
            const NormalText(
              text: 'Update available',
              align: TextAlign.center,
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w700,
                fontFamily: _font,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 12),
            Center(child: _versionChip()),
            const SizedBox(height: 16),
            const NormalText(
              text: 'Get the latest improvements for a smoother experience.',
              align: TextAlign.center,
              style: TextStyle(
                fontSize: 14,
                height: 1.5,
                fontFamily: _font,
                color: Colors.white60,
              ),
            ),
            if (newFeatures.isNotEmpty) ...[
              const SizedBox(height: 20),
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: surface,
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Column(
                  children: [
                    for (int i = 0; i < newFeatures.length; i++) ...[
                      if (i > 0) const SizedBox(height: 12),
                      _featureItem(newFeatures[i]),
                    ],
                  ],
                ),
              ),
            ],
            const SizedBox(height: 24),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: onSkip,
                    style: OutlinedButton.styleFrom(
                      minimumSize: const Size.fromHeight(50),
                      side: const BorderSide(color: Colors.white24),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),
                    child: const NormalText(
                      text: 'Later',
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                        fontFamily: _font,
                        color: Colors.white70,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: ElevatedButton(
                    onPressed: launchStoreUrl,
                    style: ElevatedButton.styleFrom(
                      minimumSize: const Size.fromHeight(50),
                      backgroundColor: primaryColor,
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),
                    child: const NormalText(
                      text: 'Update now',
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                        fontFamily: _font,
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

  Widget _versionChip() {
    const base = TextStyle(fontSize: 13, fontFamily: _font);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
      decoration: BoxDecoration(
        color: surface,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text('v$currentVersion', style: base.copyWith(color: Colors.white54)),
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 8),
            child: Icon(Icons.arrow_forward_rounded,
                size: 14, color: Colors.white38),
          ),
          Text('v$newVersion',
              style: base.copyWith(
                  color: primaryColor, fontWeight: FontWeight.w700)),
        ],
      ),
    );
  }

  Widget _featureItem(String feature) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Padding(
          padding: EdgeInsets.only(top: 1),
          child:
              Icon(Icons.check_circle_rounded, size: 18, color: primaryColor),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: NormalText(
            text: feature,
            style: const TextStyle(
              fontSize: 14,
              height: 1.4,
              fontFamily: _font,
              color: Colors.white70,
            ),
          ),
        ),
      ],
    );
  }
}
