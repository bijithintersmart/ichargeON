import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ichargeon/core/constant/app_strings.dart';
import 'package:ichargeon/core/theme/app_colors.dart';
import 'package:ichargeon/core/utils/app_utils/app_loader.dart';
import 'package:ichargeon/core/utils/app_utils/app_logger.dart';
import 'package:ichargeon/features/deposit/presentation/bloc/deposit_bloc.dart';

enum RefundType { instant, regular }

class DepositWithdrawalDialog extends StatefulWidget {
  final double depositAmount;
  final double outstandingAmount;

  const DepositWithdrawalDialog({
    super.key,
    required this.depositAmount,
    required this.outstandingAmount,
  });

  @override
  State<DepositWithdrawalDialog> createState() =>
      _DepositWithdrawalDialogState();
}

class _DepositWithdrawalDialogState extends State<DepositWithdrawalDialog> {
  RefundType _selectedRefundType = RefundType.regular;

  final double initialFeeRate = 0.02;
  final double gstRate = 0.18;
  final double instantFeeFlat = 5.0;

  double get initialTransactionFee => widget.depositAmount * initialFeeRate;
  double get initialGst => initialTransactionFee * gstRate;
  double get totalInitialDeductions => initialTransactionFee + initialGst;

  double get availableAfterInitialFees =>
      widget.depositAmount - totalInitialDeductions;
  double get netAvailable =>
      availableAfterInitialFees - widget.outstandingAmount;

  double get instantProcessingFee =>
      _selectedRefundType == RefundType.instant ? instantFeeFlat : 0;

  double get finalCreditAmount => netAvailable - instantProcessingFee;

  @override
  Widget build(BuildContext context) {
    final canWithdraw = netAvailable > 0;

    return Dialog(
      backgroundColor: Colors.transparent,
      elevation: 0,
      insetPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
      child: Container(
        constraints: const BoxConstraints(maxWidth: 400),
        decoration: BoxDecoration(
          color: AppColors.cardShade,
          borderRadius: BorderRadius.circular(30),
          border: Border.all(
            color: AppColors.cardBorder,
            width: 1.5,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.4),
              blurRadius: 20,
              offset: const Offset(0, 10),
            ),
          ],
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 24, 16, 0),
              child: Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: AppColors.secondary.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Icon(
                      Icons.account_balance_wallet_rounded,
                      color: AppColors.secondary,
                      size: 22,
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Refund Deposit',
                          style: TextStyle(
                            color: AppColors.white,
                            fontWeight: FontWeight.w800,
                            fontSize: 18,
                            letterSpacing: -0.5,
                          ),
                        ),
                        Text(
                          'Powered by Razorpay',
                          style: TextStyle(
                            color: AppColors.white.withValues(alpha: 0.4),
                            fontSize: 10,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ),
                  IconButton(
                    onPressed: () => Navigator.of(context).pop(),
                    icon: Icon(
                      Icons.close_rounded,
                      color: AppColors.white.withValues(alpha: 0.3),
                      size: 20,
                    ),
                    style: IconButton.styleFrom(
                      backgroundColor: AppColors.white.withValues(alpha: 0.05),
                      padding: const EdgeInsets.all(8),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            Flexible(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Container(
                      padding: const EdgeInsets.all(24),
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                          colors: [
                            AppColors.secondary.withValues(alpha: 0.15),
                            AppColors.secondary.withValues(alpha: 0.05),
                          ],
                        ),
                        borderRadius: BorderRadius.circular(24),
                        border: Border.all(
                          color: AppColors.secondary.withValues(alpha: 0.2),
                          width: 1,
                        ),
                      ),
                      child: Column(
                        children: [
                          Text(
                            'Estimated Credit Amount',
                            style: TextStyle(
                              color: AppColors.white.withValues(alpha: 0.5),
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                              letterSpacing: 0.5,
                            ),
                          ),
                          const SizedBox(height: 10),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Text(
                                AppStringsConstants.rupees,
                                style: TextStyle(
                                  color: AppColors.secondary,
                                  fontSize: 24,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                              const SizedBox(width: 4),
                              Text(
                                finalCreditAmount < 0
                                    ? "0.00"
                                    : finalCreditAmount.toStringAsFixed(2),
                                style: TextStyle(
                                  color: AppColors.white,
                                  fontSize: 38,
                                  fontWeight: FontWeight.w900,
                                  letterSpacing: -1,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 4),
                          Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 8, vertical: 4),
                            decoration: BoxDecoration(
                              color: AppColors.white.withValues(alpha: 0.05),
                              borderRadius: BorderRadius.circular(6),
                            ),
                            child: Text(
                              'After Razorpay Fee Deductions',
                              style: TextStyle(
                                color: AppColors.white.withValues(alpha: 0.3),
                                fontSize: 9,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 24),
                    Text(
                      'Select Refund Method',
                      style: TextStyle(
                        color: AppColors.white.withValues(alpha: 0.8),
                        fontSize: 13,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Column(
                      children: [
                        _buildRefundOption(
                          type: RefundType.regular,
                          title: 'Normal Refund',
                          subtitle: 'Credit within 5-7 working days',
                          icon: Icons.access_time_filled_rounded,
                          isSelected: _selectedRefundType == RefundType.regular,
                        ),
                        const SizedBox(height: 12),
                        _buildRefundOption(
                          type: RefundType.instant,
                          title: 'Instant Refund',
                          subtitle: 'Credit within 24 hours',
                          icon: Icons.bolt_rounded,
                          isSelected: _selectedRefundType == RefundType.instant,
                        ),
                      ],
                    ),
                    const SizedBox(height: 24),
                    Container(
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        color: AppColors.white.withValues(alpha: 0.02),
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(
                          color: AppColors.cardBorder,
                        ),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          _buildDetailRow('Total Deposit', widget.depositAmount,
                              color: AppColors.white.withValues(alpha: 0.6)),
                          const SizedBox(height: 12),
                          _buildDetailRow(
                              'Initial Payment Fee (2%)', initialTransactionFee,
                              isDeduction: true),
                          const SizedBox(height: 8),
                          _buildDetailRow('Initial GST (18%)', initialGst,
                              isDeduction: true),
                          if (widget.outstandingAmount > 0) ...[
                            const SizedBox(height: 8),
                            _buildDetailRow(
                                'Outstanding Balance', widget.outstandingAmount,
                                isDeduction: true),
                          ],
                          if (_selectedRefundType == RefundType.instant) ...[
                            const SizedBox(height: 8),
                            _buildDetailRow(
                                'Instant Processing Fee', instantProcessingFee,
                                isDeduction: true),
                          ],
                          const Padding(
                            padding: EdgeInsets.symmetric(vertical: 12),
                            child: Divider(color: Colors.white10, height: 1),
                          ),
                          _buildDetailRow('Final Credit',
                              finalCreditAmount < 0 ? 0 : finalCreditAmount,
                              color: AppColors.secondary, isBold: true
                          ),
                        ],
                      ),
                    ),
                    if (!canWithdraw || finalCreditAmount <= 0) ...[
                      const SizedBox(height: 16),
                      Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: Colors.red.withValues(alpha: 0.1),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Row(
                          children: [
                            Icon(Icons.warning_amber_rounded,
                                color: Colors.red.shade400, size: 16),
                            const SizedBox(width: 10),
                            Expanded(
                              child: Text(
                                'Insufficient balance for refund after fee deductions.',
                                style: TextStyle(
                                    color: Colors.red.shade300, 
                                    fontSize: 11,
                                    fontWeight: FontWeight.w500
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                    const SizedBox(height: 20),
                  ],
                ),
              ),
            ),
            Container(
              padding: const EdgeInsets.fromLTRB(24, 0, 24, 24),
              child: Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () => Navigator.of(context).pop(),
                      style: OutlinedButton.styleFrom(
                        foregroundColor: AppColors.white.withValues(alpha: 0.5),
                        side: BorderSide(color: AppColors.cardBorder),
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                      ),
                      child: const Text(
                        'Cancel',
                        style: TextStyle(
                            fontWeight: FontWeight.bold, fontSize: 14),
                      ),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: canWithdraw && finalCreditAmount > 0
                          ? () {
                              try {
                                AppLoader.easyLoader();
                                context.read<DepositBloc>().add(
                                      DepositEvent.withdrawDeposit(
                                        withdrawAmount: widget.depositAmount,
                                      ),
                                    );
                                Navigator.of(context).pop();
                              } catch (e, s) {
                                AppLogger.logError(e.toString());
                                AppLogger.logError(s.toString());
                              }
                            }
                          : null,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.secondary,
                        foregroundColor: AppColors.primary,
                        disabledBackgroundColor:
                            AppColors.white.withValues(alpha: 0.05),
                        disabledForegroundColor:
                            AppColors.white.withValues(alpha: 0.2),
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        elevation: 0,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                      ),
                      child: const Text(
                        'Confirm',
                        style: TextStyle(
                            fontWeight: FontWeight.w900, fontSize: 15),
                      ),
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

  Widget _buildRefundOption({
    required RefundType type,
    required String title,
    required String subtitle,
    required IconData icon,
    required bool isSelected,
  }) {
    return GestureDetector(
      onTap: () => setState(() => _selectedRefundType = type),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: isSelected
              ? AppColors.secondary.withValues(alpha: 0.1)
              : AppColors.white.withValues(alpha: 0.02),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: isSelected ? AppColors.secondary : AppColors.cardBorder,
            width: 1.5,
          ),
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: isSelected
                    ? AppColors.secondary.withValues(alpha: 0.2)
                    : AppColors.white.withValues(alpha: 0.05),
                shape: BoxShape.circle,
              ),
              child: Icon(
                icon,
                color: isSelected
                    ? AppColors.secondary
                    : AppColors.white.withValues(alpha: 0.3),
                size: 20,
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      color: isSelected
                          ? AppColors.white
                          : AppColors.white.withValues(alpha: 0.7),
                      fontSize: 15,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    subtitle,
                    style: TextStyle(
                      color: isSelected
                          ? AppColors.secondary.withValues(alpha: 0.7)
                          : AppColors.white.withValues(alpha: 0.3),
                      fontSize: 11,
                    ),
                  ),
                ],
              ),
            ),
            Container(
              height: 20,
              width: 20,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: isSelected
                      ? AppColors.secondary
                      : AppColors.white.withValues(alpha: 0.2),
                  width: 2,
                ),
              ),
              child: isSelected
                  ? Center(
                      child: Container(
                        height: 10,
                        width: 10,
                        decoration: BoxDecoration(
                          color: AppColors.secondary,
                          shape: BoxShape.circle,
                        ),
                      ),
                    )
                  : null,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDetailRow(String label, double amount,
      {Color? color, bool isDeduction = false, bool isBold = false}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(
          child: Text(
            label,
            style: TextStyle(
              color: color ?? AppColors.white.withValues(alpha: 0.4),
              fontSize: 12,
              fontWeight: isBold ? FontWeight.bold : FontWeight.normal,
            ),
          ),
        ),
        Text(
          '${isDeduction ? "− " : ""}${AppStringsConstants.rupees}${amount.toStringAsFixed(2)}',
          style: TextStyle(
            color: color ??
                (isDeduction
                    ? Colors.orange.shade300
                    : AppColors.white.withValues(alpha: 0.8)),
            fontSize: 13,
            fontWeight: isBold ? FontWeight.bold : FontWeight.w600,
          ),
        ),
      ],
    );
  }
}
