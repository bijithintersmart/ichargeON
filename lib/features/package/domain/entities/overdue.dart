/// Result of verifying a return OTP (PUT verify-rental-otp, order_type=return).
class ReturnVerifyResult {
  final bool requiresPayment;
  final String rentalId;
  final double extraCharge;
  final int extraHours;

  const ReturnVerifyResult({
    required this.requiresPayment,
    required this.rentalId,
    this.extraCharge = 0,
    this.extraHours = 0,
  });
}

/// Server-created Razorpay order for an overdue charge. [amount] is in paise.
class OverdueOrder {
  final String orderId;
  final String currency;
  final int amount;

  const OverdueOrder({
    required this.orderId,
    required this.currency,
    required this.amount,
  });
}
