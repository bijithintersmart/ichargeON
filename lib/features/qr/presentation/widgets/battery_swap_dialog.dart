import 'package:flutter/material.dart';
import 'package:ichargeon/core/theme/app_colors.dart';
class BatterySwapDialog extends StatelessWidget {
  final bool isSwapAvailable;
  final int currentSwapCount;
  final int totalSwapCount;
  final Function()? onSwapConfirmed;
  final Function()? onSwapDeclined;

  const BatterySwapDialog({
    super.key,
    required this.isSwapAvailable,
    required this.currentSwapCount,
    required this.totalSwapCount,
    this.onSwapConfirmed,
    this.onSwapDeclined,
  });

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16.0)),
      elevation: 0,
      backgroundColor: Colors.transparent,
      child: _buildDialogContent(context),
    );
  }

  Widget _buildDialogContent(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.primary,
        shape: BoxShape.rectangle,
        borderRadius: BorderRadius.circular(16),
        boxShadow: const [
          BoxShadow(
            color: Colors.black26,
            blurRadius: 10.0,
            offset: Offset(0.0, 10.0),
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                isSwapAvailable
                    ? Icons.battery_charging_full
                    : Icons.battery_alert,
                color: isSwapAvailable ? AppColors.secondary : Colors.orange,
                size: 28,
              ),
              const SizedBox(width: 12),
              Text(
                "Battery Swap",
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Text(
            isSwapAvailable
                ? "Battery swap is available at this vendor. Would you like to swap your battery now?"
                : "Unfortunately, battery swap is currently unavailable at this vendor.",
            style: Theme.of(context).textTheme.bodyLarge!.copyWith(
                  color: Colors.white,
                ),
          ),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: AppColors.cardShade,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "Swap Count:",
                  style: Theme.of(
                    context,
                  ).textTheme.bodyMedium?.copyWith(
                        fontWeight: FontWeight.w500,
                        color: Colors.white,
                      ),
                ),
                Text(
                  "$currentSwapCount of $totalSwapCount",
                  style: Theme.of(
                    context,
                  ).textTheme.bodyMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Expanded(
                child: TextButton(
                  style: TextButton.styleFrom(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 12,
                    ),
                    side: BorderSide(color: AppColors.secondary, width: 1),
                  ),
                  onPressed: () {
                    Navigator.of(context).pop();
                    if (onSwapDeclined != null) {
                      onSwapDeclined!();
                    }
                  },
                  child: Text(
                    "No, Go back",
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: Colors.white, fontWeight: FontWeight.bold),
                  ),
                ),
              ),
              const SizedBox(width: 15),
              Expanded(
                child: ElevatedButton(
                  onPressed: isSwapAvailable
                      ? () {
                          Navigator.of(context).pop();
                          if (onSwapConfirmed != null) {
                            onSwapConfirmed!();
                          }
                        }
                      : null,
                  style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.secondary,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 12,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      )),
                  child: Text(
                    "Yes, Swap Battery",
                    style: Theme.of(context)
                        .textTheme
                        .bodyMedium
                        ?.copyWith(fontWeight: FontWeight.bold,color: Colors.white,),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
