import 'package:flutter/material.dart';

import '../models/discount.dart';

class DiscountChip extends StatelessWidget {
  final Discount discount;

  const DiscountChip({super.key, required this.discount});

  @override
  Widget build(BuildContext context) {
    return Chip(
      label: Text('${discount.code} • ${discount.percentage.toInt()}%'),
      avatar: Icon(
        discount.isActive ? Icons.check_circle : Icons.pause_circle_filled,
        color: discount.isActive
            ? Colors.green.shade600
            : Colors.orange.shade600,
      ),
    );
  }
}
