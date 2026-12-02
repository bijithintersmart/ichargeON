import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:ichargeon/core/constant/app_strings.dart';
import 'package:ichargeon/core/router/go_route.dart';
import 'package:ichargeon/core/theme/app_colors.dart';
import 'package:ichargeon/core/utils/common_widgets.dart/normal_text.dart';
import 'package:lottie/lottie.dart';

class PaymentFailedDialog extends StatefulWidget {
  const PaymentFailedDialog({super.key});

  @override
  State<PaymentFailedDialog> createState() => _PaymentFailedDialogState();
}

class _PaymentFailedDialogState extends State<PaymentFailedDialog>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    );
    _scaleAnimation = CurvedAnimation(
      parent: _animationController,
      curve: Curves.elasticOut,
    );
    Future.delayed(const Duration(milliseconds: 300), () {
      _animationController.forward();
    });
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  void onButtonPress() {
    if (!mounted) return;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      resetNavigationToHome();
      GoRouter.of(context).go(Routes.HOME);
    });
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (_, __) {
        onButtonPress();
      },
      child: Dialog(
        backgroundColor: Colors.transparent,
        elevation: 0,
        insetPadding: const EdgeInsets.symmetric(horizontal: 24),
        child: ScaleTransition(
          scale: _scaleAnimation,
          child: Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: AppColors.darkShade,
              borderRadius: BorderRadius.circular(24),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.3),
                  blurRadius: 15,
                  spreadRadius: 2,
                  offset: const Offset(0, 6),
                ),
              ],
              border: Border.all(
                color: Colors.red.withValues(alpha: 0.3),
                width: 1.5,
              ),
            ),
            width: 320,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  height: 130,
                  width: 130,
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: Colors.red.withValues(alpha: 0.1),
                    shape: BoxShape.circle,
                  ),
                  child: Lottie.asset(
                    'assets/lotties/empty.json',
                    repeat: false,
                    animate: true,
                  ),
                ),
                const SizedBox(height: 16),
                NormalText(
                  text: "Payment Failed",
                  style: TextStyle(
                    fontFamily: AppStringsConstants.fontFamily,
                    fontSize: 24,
                    fontWeight: FontWeight.w800,
                    color: Colors.red,
                    letterSpacing: 0.5,
                    height: 1.2,
                  ),
                ),
                const SizedBox(height: 16),
                Container(
                  padding:
                      const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
                  decoration: BoxDecoration(
                    color: Colors.red.withValues(alpha: 0.05),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: NormalText(
                    text:
                        "Sorry, the power bank is not available. If a payment was processed, the refund will be issued within 3-4 business days.",
                    maxLine: 10,
                    align: TextAlign.center,
                    style: TextStyle(
                      fontSize: 16,
                      fontFamily: AppStringsConstants.fontFamily,
                      color: AppColors.white.withValues(alpha: 0.9),
                      height: 1.5,
                      letterSpacing: 0.2,
                    ),
                  ),
                ),
                const SizedBox(height: 28),
                ElevatedButton(
                  onPressed: () => onButtonPress(),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.red,
                    foregroundColor: AppColors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                    padding: const EdgeInsets.symmetric(
                        horizontal: 40, vertical: 14),
                    elevation: 4,
                    shadowColor: Colors.red.withValues(alpha: 0.5),
                    minimumSize: const Size(200, 48),
                  ),
                  child: const NormalText(
                    text: "Try Again",
                    style: TextStyle(
                      fontSize: 16,
                      fontFamily: AppStringsConstants.fontFamily,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 0.5,
                    ),
                  ),
                ),
                const SizedBox(height: 8),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
