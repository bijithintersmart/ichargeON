import 'package:flutter/material.dart';
import 'package:ichargeon/core/constant/app_assets.dart';
import 'package:ichargeon/core/constant/app_strings.dart';
import 'package:ichargeon/core/theme/app_colors.dart';
import 'package:ichargeon/core/utils/common_widgets.dart/normal_text.dart';
import 'package:ichargeon/features/deposit/data/models/deposit_model.dart';
import 'package:intl/intl.dart';

class DepositTile extends StatelessWidget {
  final Transaction transaction;
  final int i;
  const DepositTile({super.key, required this.transaction, required this.i});

  Color _getStatusColor(String status) {
    switch (status.toLowerCase()) {
      case 'success':
        return Colors.green;
      case 'pending':
        return Colors.orange;
      case 'failed':
        return Colors.red;
      default:
        return Colors.grey;
    }
  }

  @override
  Widget build(BuildContext context) {
    final bool isDeposit = transaction.type == DepositType.deposit;
    final String status = transaction.transferStatus?.toJson() ?? "pending";
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0.0, end: 1.0),
      duration: Duration(milliseconds: 400 + (i * 100)),
      curve: Curves.easeOut,
      builder: (context, value, child) {
        return Transform.translate(
          offset: Offset(0, 20 * (1 - value)),
          child: Opacity(
            opacity: value,
            child: child,
          ),
        );
      },
      child: ListTile(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
        ),
        tileColor: AppColors.darkShade.withValues(alpha: .3),
        leading: Container(
            padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            shape: BoxShape.circle,
              color: (isDeposit ? AppColors.secondaryDark : Colors.redAccent)
                  .withValues(alpha: 0.1),
              boxShadow: [
                BoxShadow(
                  color:
                      (isDeposit ? AppColors.secondaryDark : Colors.redAccent)
                          .withValues(alpha: 0.2),
                  blurRadius: 8,
                  spreadRadius: 1,
                ),
              ],
          ),
            child: Image.asset(
              isDeposit ? AppImages.depositHistory : AppImages.withdrawHistory,
              width: 35,
              height: 35,
              color: (isDeposit ? AppColors.secondaryDark : Colors.redAccent),
            )
        ),
        title: NormalText(
          text: isDeposit ? "Joining Fee Paid" : "Refund Processed",
          style: const TextStyle(
            fontFamily: AppStringsConstants.fontFamily,
            letterSpacing: .9,
            fontSize: 16,
            fontWeight: FontWeight.w500,
          ),
        ),
        subtitle: Padding(
          padding: const EdgeInsets.only(top: 5),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: _getStatusColor(status).withValues(alpha: 0.2),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: NormalText(
                  text: status.toUpperCase(),
                  style: TextStyle(
                    color: _getStatusColor(status),
                    fontSize: 10,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              const SizedBox(width: 5),
              NormalText(
                text:
                    DateFormat('dd/MM/yy')
                    .format(DateTime.parse(transaction.createdAt)),
                style: TextStyle(
                  color: AppColors.grey.withValues(alpha: 0.9),
                  fontSize: 12,
                ),
              ),
            ],
          ),
        ),
        trailing: NormalText(
          text:
              "${AppStringsConstants.rupees}${transaction.amount}",
          style: TextStyle(
            fontFamily: AppStringsConstants.fontFamily,
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: isDeposit ? AppColors.secondary : Colors.redAccent,
          ),
        ),
      ),
    );
  }
}
