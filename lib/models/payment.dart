enum PaymentStatus { success, pending, failed }

typedef PaymentMethod = String;

class Payment {
  final String id;
  final String bookingId;
  final double amount;
  final DateTime paidAt;
  final PaymentStatus status;
  final PaymentMethod method;

  const Payment({
    required this.id,
    required this.bookingId,
    required this.amount,
    required this.paidAt,
    required this.status,
    required this.method,
  });
}
