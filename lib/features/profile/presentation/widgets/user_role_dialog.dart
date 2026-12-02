import 'package:flutter/material.dart';
import 'package:ichargeon/core/theme/app_colors.dart';

class UserTypeDialog extends StatelessWidget {
  final bool isCorporateUser;

  const UserTypeDialog({
    super.key,
    required this.isCorporateUser,
  });

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.transparent,
      child: Container(
        constraints: const BoxConstraints(maxWidth: 360),
        decoration: BoxDecoration(
          color: AppColors.primary,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.6),
              blurRadius: 24,
              spreadRadius: 6,
            ),
          ],
        ),
        child: _buildContent(),
      ),
    );
  }

  Widget _buildContent() {
    return Padding(
      padding: const EdgeInsets.all(18),
      child: isCorporateUser ? _buildCorporatePerk() : _buildIndividualPerk(),
    );
  }

  // ---------------- CORPORATE ----------------

  Widget _buildCorporatePerk() {
    return _buildCard(
      borderColor: AppColors.secondary,
      title: 'Corporate Benefits',
      titleColor: AppColors.secondary,
      icon: Icons.verified,
      items: [
        _perk(
          Icons.account_balance_wallet_outlined,
          'No Joining Fees Required',
          'Corporate users can borrow power banks without paying any joining fees.',
        ),
        _perk(
          Icons.location_on_outlined,
          'Borrow From Any Location',
          'Corporate users can take power banks from supported locations and corporates without joining fees.',
        ),
        _perk(
          Icons.assignment_return_outlined,
          'Corporate Return Policy',
          'Corporate-issued power banks must be returned to the same corporate entity.',
        ),
      ],
    );
  }

  // ---------------- INDIVIDUAL ----------------

  Widget _buildIndividualPerk() {
    return _buildCard(
      borderColor: AppColors.secondary,
      title: 'Individual User Rules',
      titleColor: AppColors.secondary,
      icon: Icons.rule,
      items: [
        _perk(
          Icons.lock_outline,
          'Joining Fees Required',
          'A one-time joining fee is mandatory and must be paid before receiving your first power bank.',
        ),
        _perk(
          Icons.info_outline,
          'Non-Refundable Fee',
          'Joining fees are a one-time payment for service access and are non-refundable.',
        ),
        _perk(
          Icons.discount_outlined,
          'Skip Fee with Promo Code',
          'If you have a promo code, you may be eligible to skip the joining fee process (if available).',
        ),
        _perk(
          Icons.store_outlined,
          'Vendor OTP Verification',
          'An OTP is required to both receive and return the power bank. The OTP is sent directly to the vendor.',
        ),
      ],
    );
  }

  // ---------------- SHARED UI ----------------

  Widget _buildCard({
    required Color borderColor,
    required String title,
    required Color titleColor,
    required IconData icon,
    required List<Widget> items,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.cardShade,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: borderColor, width: 1.2),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: borderColor.withValues(alpha: 0.2),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(icon, color: borderColor, size: 20),
              ),
              const SizedBox(width: 10),
              Text(
                title,
                style: TextStyle(
                  color: titleColor,
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          ...items,
        ],
      ),
    );
  }

  Widget _perk(IconData icon, String title, String desc) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(
            icon,
            size: 18,
            color: isCorporateUser ? AppColors.secondary : AppColors.grey,
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    color: AppColors.grey,
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  desc,
                  style: TextStyle(
                    color: AppColors.grey,
                    fontSize: 12,
                    height: 1.35,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
