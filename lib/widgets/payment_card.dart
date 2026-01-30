import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../models/payment.dart';

class PaymentCard extends StatelessWidget {
  final Payment payment;

  const PaymentCard({super.key, required this.payment});

  @override
  Widget build(BuildContext context) {
    final date = DateFormat('MMM d, yyyy').format(payment.paidAt);
    return Card(
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: payment.status == PaymentStatus.success
              ? Colors.green.shade100
              : Colors.orange.shade100,
          child: Icon(
            payment.status == PaymentStatus.success
                ? Icons.check_circle_outline
                : Icons.timelapse_outlined,
            color: payment.status == PaymentStatus.success
                ? Colors.green.shade700
                : Colors.orange.shade700,
          ),
        ),
        title: Text('\$${payment.amount.toStringAsFixed(0)} • ${payment.method}'),
        subtitle: Text('Booking ${payment.bookingId} • $date'),
        trailing: Text(payment.status.name.toUpperCase()),
      ),
    );
  }
}
