import 'package:freezed_annotation/freezed_annotation.dart';

enum OrderStatus {
  @JsonValue("ongoing")
  ongoing,
  @JsonValue("completed")
  complete,
  @JsonValue("overdue")
  overdue,
  @JsonValue("payment_pending")
  paymentPending,
  unknown
}

extension OrderStatusExtension on OrderStatus {
  String get value {
    switch (this) {
      case OrderStatus.ongoing:
        return 'ongoing';
      case OrderStatus.complete:
        return 'completed';
      case OrderStatus.overdue:
        return 'overdue';
      case OrderStatus.paymentPending:
        return 'payment_pending';
      case OrderStatus.unknown:
        return 'unknown';
    }
  }

  String get name {
    switch (this) {
      case OrderStatus.ongoing:
        return 'Ongoing';
      case OrderStatus.complete:
        return 'Completed';
      case OrderStatus.overdue:
        return 'Overdue';
      case OrderStatus.paymentPending:
        return 'Payment Pending';
      case OrderStatus.unknown:
        return 'Unknown';
    }
  }

  static OrderStatus fromString(String status) {
    final s = status.trim().toLowerCase();
    return OrderStatus.values.firstWhere(
      (e) => e.value == s,
      orElse: () => OrderStatus.unknown,
    );
  }
}
