import 'package:flutter/material.dart';

import '../models/payment.dart';

class PaymentState extends ChangeNotifier {
  final List<Payment> _payments = [];

  List<Payment> get payments => List.unmodifiable(_payments);

  void addPayment(Payment payment) {
    _payments.insert(0, payment);
    notifyListeners();
  }
}
