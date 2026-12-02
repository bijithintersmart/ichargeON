import 'package:flutter/material.dart';
import 'package:ichargeon/core/constant/app_strings.dart';

class OrderIdCard extends StatelessWidget {
  final String? orderId;
  final Animation<double> fadeAnimation;

  const OrderIdCard({
    super.key,
    required this.orderId,
    required this.fadeAnimation,
  });

  @override
  Widget build(BuildContext context) {
    return FadeTransition(
      opacity: fadeAnimation,
      child: Container(
        width: double.infinity,
        margin: const EdgeInsets.symmetric(horizontal: 24),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        decoration: BoxDecoration(
          color: const Color(0xFF222222),
          borderRadius: BorderRadius.circular(12),
          boxShadow: const [
            BoxShadow(
              color: Color(0x40000000),
              blurRadius: 4,
              offset: Offset(0, 2),
            ),
          ],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.receipt_long_rounded,
              size: 20,
              color: Colors.white.withValues(alpha: 0.7),
            ),
            const SizedBox(width: 8),
            Text(
              "Order ID: ",
              style: TextStyle(
                color: Colors.white.withValues(alpha: 0.7),
                fontFamily: AppStringsConstants.fontFamily,
                fontSize: 14,
              ),
            ),
            Text(
              "$orderId",
              style: const TextStyle(
                color: Colors.white,
                fontFamily: AppStringsConstants.fontFamily,
                fontWeight: FontWeight.w600,
                fontSize: 14,
                letterSpacing: 0.5,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
