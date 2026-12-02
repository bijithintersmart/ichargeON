import 'package:flutter/material.dart';
import 'package:ichargeon/core/constant/app_strings.dart';

class AmountInfoCard extends StatelessWidget {
  final String? type;
  final double? amount;
  final Animation<double> fadeAnimation;

  const AmountInfoCard({
    super.key,
    required this.type,
    required this.amount,
    required this.fadeAnimation,
  });

  @override
  Widget build(BuildContext context) {
    const primaryColor = Color(0xFF6ABE55);

    return FadeTransition(
      opacity: fadeAnimation,
      child: Container(
        width: double.infinity,
        margin: const EdgeInsets.fromLTRB(24, 0, 24, 18),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: const Color(0xFF222222),
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: type == 'order_cancel'
                ? primaryColor.withValues(alpha: 0.3)
                : Colors.orange.withValues(alpha: 0.3),
            width: 1,
          ),
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: type == 'order_cancel'
                    ? primaryColor.withValues(alpha: 0.1)
                    : Colors.orange.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(
                type == 'order_cancel'
                    ? Icons.account_balance_wallet_rounded
                    : Icons.warning_rounded,
                color: type == 'order_cancel' ? primaryColor : Colors.orange,
                size: 24,
              ),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    type == 'order_cancel' ? "Refund Amount" : "Additional Fee",
                    style: TextStyle(
                      fontFamily: AppStringsConstants.fontFamily,
                      fontSize: 14,
                      color: Colors.white.withValues(alpha: 0.7),
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    "${AppStringsConstants.rupees}${amount?.toStringAsFixed(2)}",
                    style: TextStyle(
                      fontFamily: AppStringsConstants.fontFamily,
                      fontWeight: FontWeight.bold,
                      fontSize: 18,
                      color:
                          type == 'order_cancel' ? primaryColor : Colors.orange,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
} // action_buttons.dart
