import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../state/payment_state.dart';
import '../../widgets/payment_card.dart';

class PaymentsScreen extends StatelessWidget {
  const PaymentsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final payments = context.watch<PaymentState>().payments;

    if (payments.isEmpty) {
      return const Center(child: Text('No payments yet.'));
    }

    return ListView(
      padding: const EdgeInsets.all(20),
      children: payments.map((payment) => PaymentCard(payment: payment)).toList(),
    );
  }
}
