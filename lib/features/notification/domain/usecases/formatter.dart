// notification_formatter.dart
import 'package:intl/intl.dart';

class NotificationFormatter {
  static String formatDateTime(DateTime? dateTime) {
    if (dateTime == null) return "N/A";
    return DateFormat('dd MMM yyyy, hh:mm a').format(dateTime);
  }

  static String formatRentalDuration(int? hours) {
    if (hours == null) return "N/A";
    if (hours < 24) {
      return "$hours ${hours == 1 ? 'hour' : 'hours'}";
    } else {
      int days = hours ~/ 24;
      int remainingHours = hours % 24;
      return "$days ${days == 1 ? 'day' : 'days'}${remainingHours > 0 ? " $remainingHours ${remainingHours == 1 ? 'hour' : 'hours'}" : ""}";
    }
  }
}
