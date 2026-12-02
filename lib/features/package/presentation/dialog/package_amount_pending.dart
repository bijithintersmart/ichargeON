import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

import 'package:ichargeon/core/constant/app_strings.dart';
import 'package:ichargeon/core/theme/app_colors.dart';

class PowerBankChargeDialog extends StatelessWidget {
  final double currentCharge;
  final double pendingCharge;
  final double totalAmount;
  final VoidCallback? onCancel;
  final VoidCallback? onPayNow;

  const PowerBankChargeDialog({
    super.key,
    required this.currentCharge,
    required this.pendingCharge,
    required this.totalAmount,
    this.onCancel,
    this.onPayNow,
  });

  @override
  Widget build(BuildContext context) {
    final Color primaryColor = AppColors.secondary;

    return AlertDialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16.0),
      ),
      titlePadding: EdgeInsets.all(16.0),
      title: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          CircleAvatar(
            backgroundColor: primaryColor.withValues(alpha: 0.2),
            radius: 32,
            child: Icon(
              Icons.battery_charging_full,
              color: primaryColor,
              size: 40.0,
            ),
          ).animate().fadeIn(duration: 300.ms).scaleXY(
              begin: 0.9, end: 1, duration: 300.ms, curve: Curves.easeOut),
          SizedBox(height: 16.0),
          Text(
            'Make Payment',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 22.0,
            ),
          ).animate().fadeIn(delay: 100.ms, duration: 250.ms),
          SizedBox(height: 8.0),
          Text(
            'Complete payment to continue with rental',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 14.0,
              color: Colors.white70,
              fontWeight: FontWeight.normal,
            ),
          ).animate().fadeIn(delay: 150.ms, duration: 250.ms),
        ],
      ),
      contentPadding: EdgeInsets.symmetric(horizontal: 24.0, vertical: 16.0),
      content: SizedBox(
        width: MediaQuery.of(context).size.width * 0.8,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ChargeInfoItem(
              icon: Icons.power_rounded,
              title: 'Power Bank Rental Price',
              amount: currentCharge,
              color: Colors.white,
              animationDelay: 200.ms,
            ),
            SizedBox(height: 16.0),
            Divider(height: 1, color: Colors.white24)
                .animate()
                .fadeIn(delay: 250.ms, duration: 200.ms)
                .scaleX(
                    begin: 0.5,
                    end: 1,
                    duration: 250.ms,
                    alignment: Alignment.center),
            SizedBox(height: 16.0),
            if (pendingCharge > 0)
              ChargeInfoItem(
                icon: Icons.history,
                title: 'Previous Rental Price',
                amount: pendingCharge,
                color: Colors.amber,
                animationDelay: 300.ms,
              ),
            SizedBox(height: 24.0),
            Container(
              padding: EdgeInsets.all(16.0),
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.05),
                borderRadius: BorderRadius.circular(12.0),
                border:
                    Border.all(
                    color: primaryColor.withValues(alpha: 0.3), width: 1),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Icon(
                        Icons.account_balance_wallet,
                        color: primaryColor,
                        size: 24.0,
                      ),
                      SizedBox(width: 12.0),
                      Text(
                        'Total Amount:',
                        style: TextStyle(
                          fontSize: 16.0,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                  Text(
                    '${AppStringsConstants.rupees}${totalAmount.toStringAsFixed(2)}',
                    style: TextStyle(
                      fontSize: 22.0,
                      fontWeight: FontWeight.bold,
                      color: primaryColor,
                    ),
                  ),
                ],
              ),
            )
                .animate()
                .fadeIn(delay: 350.ms, duration: 300.ms)
                .animate(
                    onPlay: (controller) => controller.repeat(reverse: true))
                .tint(
                    color: primaryColor.withValues(alpha: 0.1),
                    duration: 1200.ms,
                    curve: Curves.easeInOut),
            SizedBox(height: 16.0),
            ListTile(
              leading: Icon(
                Icons.info_outline,
                size: 16.0,
                color: Colors.white70,
              ),
              title: Text(
                'Payment is required before you can continue with your power bank rental',
                textAlign: TextAlign.start,
                style: TextStyle(
                  fontSize: 13.0,
                  color: Colors.white70,
                  fontFamily: AppStringsConstants.fontFamily,
                ),
              ),
            ).animate().fadeIn(delay: 400.ms, duration: 300.ms),
          ],
        ),
      ),
      actionsPadding: EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
      actions: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            Expanded(
              child: TextButton.icon(
                style: TextButton.styleFrom(
                    side: BorderSide(color: primaryColor, width: 1.2),
                    minimumSize: Size(200, 40),
                    padding:
                        EdgeInsets.symmetric(horizontal: 20.0, vertical: 12.0),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(
                      8,
                    ))),
                onPressed: onCancel ??
                    () {
                      Navigator.of(context).pop();
                    },
                icon: Icon(Icons.close, size: 18),
                label: Text(
                  'Cancel',
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: Colors.white70,
                        fontWeight: FontWeight.bold,
                      ),
                ),
              ).animate().fadeIn(delay: 450.ms, duration: 250.ms),
            ),
            SizedBox(
              width: 15,
            ),
            Expanded(
              child: ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: primaryColor,
                  foregroundColor: Colors.white,
                  minimumSize: Size(200, 40),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8.0),
                  ),
                  padding:
                      EdgeInsets.symmetric(horizontal: 20.0, vertical: 12.0),
                ),
                onPressed: onPayNow ??
                    () {
                      Navigator.of(context).pop(true);
                    },
                icon: Icon(Icons.payment, size: 18),
                label: Text(
                  'Pay Now',
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                ),
              )
                  .animate()
                  .fadeIn(delay: 450.ms, duration: 250.ms)
                  .animate(
                      delay: 500.ms,
                      onPlay: (controller) => controller.repeat(reverse: true))
                  .shimmer(
                      duration: 1500.ms,
                      color: Colors.white.withValues(alpha: 0.5)),
            ),
          ],
        ),
      ],
    );
  }
}

class ChargeInfoItem extends StatelessWidget {
  final IconData icon;
  final String title;
  final double amount;
  final Color color;
  final Duration animationDelay;

  const ChargeInfoItem({
    super.key,
    required this.icon,
    required this.title,
    required this.amount,
    required this.color,
    required this.animationDelay,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: color.withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Icon(
            icon,
            color: color,
            size: 20,
          ),
        ),
        SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: TextStyle(
                  fontSize: 15.0,
                  color: Colors.white70,
                ),
              ),
              SizedBox(height: 4),
              Text(
                '${AppStringsConstants.rupees}${amount.toStringAsFixed(2)}',
                style: TextStyle(
                  fontSize: 18.0,
                  fontWeight: FontWeight.bold,
                  color: color,
                ),
              ),
            ],
          ),
        ),
      ],
    ).animate().fadeIn(delay: animationDelay, duration: 250.ms);
  }
}
