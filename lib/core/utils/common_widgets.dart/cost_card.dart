import 'package:flutter/material.dart';
import 'package:ichargeon/core/constant/app_strings.dart';
import 'package:ichargeon/core/theme/app_colors.dart';
import 'package:ichargeon/core/utils/common_widgets.dart/normal_text.dart';
import 'package:ichargeon/features/home/data/models/home/home_model.dart';

class CostCard extends StatelessWidget {
  final OnGoingRental onGoing;
  final bool isDarkMode;

  const CostCard({
    super.key,
    required this.onGoing,
    this.isDarkMode = false,
  });

  @override
  Widget build(BuildContext context) {
    Color valueColor = Colors.white;
    Color backgroundColor = Colors.grey[850]!;
    return Container(
      width: MediaQuery.of(context).size.width,
      margin: const EdgeInsets.symmetric(vertical: 8),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(15),
        boxShadow: [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 8,
            offset: Offset(0, 4),
            spreadRadius: 2,
          ),
        ],
      ),
      child: (onGoing.package?.type ?? "") == 'free' &&
              (onGoing.extraHours) < (onGoing.package?.duration ?? 0)
          ? Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 20,
                vertical: 15,
              ),
              child: NormalText(
                text: "Free Package",
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  letterSpacing: .9,
                  fontFamily: AppStringsConstants.fontFamily,
                  color: AppColors.secondary,
                  fontSize: 16,
                ),
              ),
            )
          : Column(
              children: [
                if (onGoing.extraCharge > 0) ...[
                  Padding(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 16, vertical: 10),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Extra Charges',
                          style: TextStyle(
                            color: valueColor,
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        Text(
                          '₹${onGoing.extraCharge}',
                          style: TextStyle(
                            color: valueColor,
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Divider(
                    color: AppColors.greyShade,
                    height: 1,
                    thickness: 1,
                    indent: 16,
                    endIndent: 16,
                  ),
                ],
                Padding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Net Amount',
                        style: TextStyle(
                          color: valueColor,
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      Text(
                        '₹${onGoing.netAmount}',
                        style: TextStyle(
                          color: valueColor,
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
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
