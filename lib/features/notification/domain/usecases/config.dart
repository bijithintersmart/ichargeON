import 'package:flutter/material.dart';
import 'package:ichargeon/features/notification/data/models/notification_model.dart';

class NotificationConfigService {
  static NotificationConfig getConfigByType(
    String? type,
    double? amount,
  ) {
    const primaryColor = Color(0xFF6ABE55);

    switch (type) {
      case 'order_success':
        return NotificationConfig(
          title: 'Order Successful',
          message:
              'Your power bank rental has been confirmed. You can now pick up your powerbank.',
          icon: Icons.check_circle_rounded,
          iconColor: primaryColor,
          accentColor: primaryColor,
        );
      case 'order_cancel':
        return NotificationConfig(
          title: 'Order Cancelled',
          message: amount != null
              ? 'Your rental has been cancelled. A refund will be processed within 3-5 business days.'
              : 'Your power bank rental has been cancelled.',
          icon: Icons.cancel_rounded,
          iconColor: Colors.red,
          accentColor: Colors.red.shade400,
        );
      case 'order_delayed':
        return NotificationConfig(
          title: 'Order Delayed',
          message: amount != null
              ? 'Your rental has been delayed. An additional fee will be charged for the extended period.'
              : 'Your power bank rental has been delayed. Please check the app for updates.',
          icon: Icons.timer,
          iconColor: Colors.orange,
          accentColor: Colors.orange,
        );
      case 'order_returned':
        return NotificationConfig(
          title: 'Power Bank Returned',
          message:
              'Your power bank has been successfully returned. Thank you for using our service!',
          icon: Icons.assignment_turned_in_rounded,
          iconColor: primaryColor,
          accentColor: Colors.blue,
        );
      default:
        return NotificationConfig(
          title: 'Notification',
          message:
              'You have a new notification regarding your power bank rental.',
          icon: Icons.notifications_rounded,
          iconColor: primaryColor,
          accentColor: Colors.grey.shade400,
        );
    }
  }

  static String getActionButtonText(String? type) {
    switch (type) {
      case 'order_success':
        return 'VIEW DETAILS';
      case 'order_cancel':
        return 'GOT IT';
      case 'order_delayed':
        return 'PAY NOW';
      case 'order_returned':
        return 'OK';
      default:
        return 'OK';
    }
  }

  static bool shouldShowCloseButton(String? type) {
    // Only show single button for order_cancel type
    return type != 'order_cancel';
  }
}
