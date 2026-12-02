import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:ichargeon/core/constant/app_strings.dart';

class TrialOfferDialog extends StatelessWidget {
  final VoidCallback? onGetStarted;
  final int? hour;
  const TrialOfferDialog({
    super.key,
    this.onGetStarted,
    this.hour,
  });

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(24.0),
      ),
      elevation: 0,
      backgroundColor: Colors.transparent,
      child: _buildDialogContent(context),
    );
  }

  Widget _buildDialogContent(BuildContext context) {
    return Container(
      constraints: const BoxConstraints(maxWidth: 360),
      decoration: BoxDecoration(
        color: const Color(0xFF1A1A1A),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(
          color: const Color(0xFF6ABE55).withValues(alpha: 0.2),
          width: 1,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.3),
            blurRadius: 40,
            spreadRadius: 0,
            offset: const Offset(0, 20),
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Header Section
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 24),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  const Color(0xFF6ABE55).withValues(alpha: 0.15),
                  const Color(0xFF6ABE55).withValues(alpha: 0.05),
                ],
              ),
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(24),
                topRight: Radius.circular(24),
              ),
            ),
            child: Column(
              children: [
                // Icon Badge
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: const Color(0xFF6ABE55).withValues(alpha: 0.15),
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: const Color(0xFF6ABE55).withValues(alpha: 0.3),
                      width: 2,
                    ),
                  ),
                  child: Icon(
                    Icons.celebration_rounded,
                    color: const Color(0xFF6ABE55),
                    size: 26,
                  ),
                ).animate().scale(
                      duration: 400.ms,
                      curve: Curves.easeOutBack,
                    ),
                const SizedBox(height: 14),
                // Title
                const Text(
                  "Start Your First Rental",
                  style: TextStyle(
                    fontSize: 22,
                    fontFamily: AppStringsConstants.fontFamily,
                    fontWeight: FontWeight.w800,
                    color: Colors.white,
                    letterSpacing: -0.5,
                    height: 1.2,
                  ),
                  textAlign: TextAlign.center,
                ).animate().fadeIn(duration: 400.ms, delay: 100.ms),
                const SizedBox(height: 8),
                // Subtitle
                Text(
                  "Payment deducted on next rental",
                  style: TextStyle(
                    fontSize: 13.5,
                    fontFamily: AppStringsConstants.fontFamily,
                    fontWeight: FontWeight.w600,
                    color: const Color(0xFF6ABE55),
                    letterSpacing: 0.3,
                  ),
                  textAlign: TextAlign.center,
                ).animate().fadeIn(duration: 400.ms, delay: 200.ms),
              ],
            ),
          ),
          // Content Section
          Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              children: [
                // Main Offer Card
                Container(
                  padding: const EdgeInsets.all(18),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [
                        const Color(0xFF6ABE55).withValues(alpha: 0.12),
                        const Color(0xFF6ABE55).withValues(alpha: 0.06),
                      ],
                    ),
                    borderRadius: BorderRadius.circular(18),
                    border: Border.all(
                      color: const Color(0xFF6ABE55).withValues(alpha: 0.25),
                      width: 1.5,
                    ),
                  ),
                  child: Column(
                    children: [
                      // Big Number
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Text(
                            "${hour ?? "3"}",
                            style: TextStyle(
                              fontSize: 36,
                              fontFamily: AppStringsConstants.fontFamily,
                              fontWeight: FontWeight.w900,
                              color: Color(0xFF6ABE55),
                              height: 1,
                              letterSpacing: -2,
                            ),
                          ),
                          const SizedBox(width: 6),
                          Padding(
                            padding: const EdgeInsets.only(top: 6),
                            child: const Text(
                              "HOURS",
                              style: TextStyle(
                                fontSize: 18,
                                fontFamily: AppStringsConstants.fontFamily,
                                fontWeight: FontWeight.w700,
                                color: Color(0xFF6ABE55),
                                letterSpacing: 1.5,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 10),
                      // Description
                      const Text(
                        "Free Power Bank Rental",
                        style: TextStyle(
                          fontFamily: AppStringsConstants.fontFamily,
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                          color: Colors.white,
                          height: 1.3,
                        ),
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 4),
                    ],
                  ),
                )
                    .animate()
                    .fadeIn(duration: 400.ms, delay: 300.ms)
                    .slideY(begin: 0.1, end: 0, duration: 400.ms),
                const SizedBox(height: 20),
                // Info Items
                _buildInfoItem(
                  icon: Icons.timer_outlined,
                  text: "Get ${hour ?? "3"} hours completely free",
                  delay: 400,
                ),
                const SizedBox(height: 10),
                _buildInfoItem(
                  icon: Icons.credit_card_rounded,
                  text: "Pay only from your second rental onwards",
                  delay: 500,
                  isSecondary: true,
                ),
                const SizedBox(height: 24),
                // CTA Button
                Animate(
                  onPlay: (controller) => controller.repeat(reverse: true),
                  effects: [
                    ShimmerEffect(
                      delay: 1200.ms,
                      duration: 1800.ms,
                      size: 0.15,
                      colors: [
                        const Color(0xFF6ABE55).withValues(alpha: 0.0),
                        const Color(0xFF6ABE55).withValues(alpha: 0.3),
                        const Color(0xFF6ABE55).withValues(alpha: 0.0),
                      ],
                    ),
                  ],
                  child: SizedBox(
                    width: double.infinity,
                    height: 52,
                    child: ElevatedButton(
                      onPressed: () {
                        Navigator.of(context).pop();
                        onGetStarted?.call();
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF6ABE55),
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                        elevation: 0,
                        shadowColor: Colors.transparent,
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Text(
                            "Claim Free Hours",
                            style: TextStyle(
                              fontFamily: AppStringsConstants.fontFamily,
                              fontSize: 16,
                              fontWeight: FontWeight.w700,
                              letterSpacing: 0.3,
                            ),
                          ),
                          const SizedBox(width: 8),
                          Icon(
                            Icons.arrow_forward_rounded,
                            size: 19,
                          ),
                        ],
                      ),
                    ),
                  ),
                ).animate().fadeIn(duration: 400.ms, delay: 600.ms),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInfoItem({
    required IconData icon,
    required String text,
    required int delay,
    bool isSecondary = false,
  }) {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(5),
          decoration: BoxDecoration(
            color: isSecondary
                ? Colors.white.withValues(alpha: 0.05)
                : const Color(0xFF6ABE55).withValues(alpha: 0.15),
            borderRadius: BorderRadius.circular(7),
          ),
          child: Icon(
            icon,
            color: isSecondary
                ? Colors.white.withValues(alpha: 0.5)
                : const Color(0xFF6ABE55),
            size: 16,
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: Text(
            text,
            style: TextStyle(
              fontFamily: AppStringsConstants.fontFamily,
              fontSize: isSecondary ? 12.5 : 14,
              fontWeight: isSecondary ? FontWeight.w500 : FontWeight.w600,
              color: isSecondary
                  ? Colors.white.withValues(alpha: 0.5)
                  : Colors.white.withValues(alpha: 0.85),
              height: 1.4,
            ),
          ),
        ),
      ],
    ).animate().fadeIn(duration: 400.ms, delay: delay.ms).slideX(
          begin: -0.1,
          end: 0,
          duration: 400.ms,
        );
  }
}
