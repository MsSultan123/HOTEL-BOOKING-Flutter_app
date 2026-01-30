import 'package:flutter/material.dart';

import '../data/demo_data.dart';
import '../models/discount.dart';

class DiscountState extends ChangeNotifier {
  final List<Discount> _discounts = List.from(DemoData.discounts);

  List<Discount> get discounts => List.unmodifiable(_discounts);

  Discount? findByCode(String code) {
    try {
      return _discounts.firstWhere(
        (discount) => discount.code.toLowerCase() == code.toLowerCase(),
      );
    } catch (_) {
      return null;
    }
  }

  void addDiscount(Discount discount) {
    _discounts.insert(0, discount);
    notifyListeners();
  }

  void toggleDiscount(String discountId) {
    final index = _discounts.indexWhere((discount) => discount.id == discountId);
    if (index == -1) return;
    _discounts[index] = _discounts[index]
        .copyWith(isActive: !_discounts[index].isActive);
    notifyListeners();
  }
}
