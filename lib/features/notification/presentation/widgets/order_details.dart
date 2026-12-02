import 'package:flutter/material.dart';
import 'package:ichargeon/core/constant/app_strings.dart';
import 'package:ichargeon/features/notification/data/models/notification_model.dart';
import 'package:ichargeon/features/notification/domain/usecases/formatter.dart';

class OrderDetailsCard extends StatelessWidget {
  final NotificationData data;
  final Animation<double> fadeAnimation;

  const OrderDetailsCard({
    super.key,
    required this.data,
    required this.fadeAnimation,
  });

  @override
  Widget build(BuildContext context) {
    return FadeTransition(
      opacity: fadeAnimation,
      child: Container(
        width: double.infinity,
        margin: const EdgeInsets.fromLTRB(24, 0, 24, 18),
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: const Color(0xFF222222),
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: const Color(0xFF333333),
            width: 1,
          ),
          boxShadow: const [
            BoxShadow(
              color: Color(0x33000000),
              blurRadius: 6,
              offset: Offset(0, 3),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Section title with improved styling
            Text(
              "Rental Details",
              style: TextStyle(
                fontSize: 16.5,
                fontWeight: FontWeight.bold,
                color: Colors.white.withValues(alpha: 0.95),
                fontFamily: AppStringsConstants.fontFamily,
                letterSpacing: 0.3,
              ),
            ),
            const SizedBox(height: 16),

            // Power Bank Model
            if (data.powerBankModel != null)
              _buildDetailRow(
                icon: Icons.battery_charging_full,
                label: "Power Bank: ",
                value: data.powerBankModel!,
              ),

            // Location
            if (data.locationName != null)
              _buildDetailRow(
                icon: Icons.location_on_outlined,
                label: "Location: ",
                value: data.locationName!,
                allowOverflow: true,
              ),

            // Station ID
            // if (data.stationId != null)
            //   _buildDetailRow(
            //     icon: Icons.earbuds_battery_outlined,
            //     label: "Station ID: ",
            //     value: data.stationId!,
            //   ),

            // Order Time
            // if (data.orderTime != null)
            //   _buildDetailRow(
            //     icon: Icons.access_time,
            //     label: "Order Time: ",
            //     value: NotificationFormatter.formatDateTime(data.orderTime),
            //     allowOverflow: true,
            //   ),

            // Rental Hours
            if (data.rentalHours != null)
              _buildDetailRow(
                icon: Icons.timer_outlined,
                label: "Rental Duration: ",
                value: NotificationFormatter.formatRentalDuration(
                    data.rentalHours),
                isLast: true,
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildDetailRow({
    required IconData icon,
    required String label,
    required String value,
    bool allowOverflow = false,
    bool isLast = false,
  }) {
    return Padding(
      padding: EdgeInsets.only(bottom: isLast ? 0 : 10),
      child: Row(crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(
            icon,
            size: 17,
            color: Colors.white.withValues(alpha: 0.6),
          ),
          const SizedBox(width: 10),
          Text(
            label,
            style: TextStyle(
              fontSize: 13.5,
              color: Colors.white.withValues(alpha: 0.6),
              fontFamily: AppStringsConstants.fontFamily,
            ),
          ),
         Expanded(
                  child: Text(
                    value,maxLines: 2,
                    style: TextStyle(
                      fontSize: 13.5,
                color: Colors.white.withValues(alpha: 0.95),
                      fontFamily: AppStringsConstants.fontFamily,
                      fontWeight: FontWeight.w500,
                    ),
                    // overflow: TextOverflow.ellipsis,
                  ),
                )
        ],
      ),
    );
  }
} // amount_info_card.dart
