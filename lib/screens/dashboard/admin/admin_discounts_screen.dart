import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../models/discount.dart';
import '../../../state/discount_state.dart';
import '../../../widgets/discount_chip.dart';

class AdminDiscountsScreen extends StatelessWidget {
  const AdminDiscountsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final discounts = context.watch<DiscountState>().discounts;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Discounts'),
        actions: [
          IconButton(
            icon: const Icon(Icons.add),
            onPressed: () => _addDiscount(context),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: discounts
            .map(
              (discount) => Card(
                child: ListTile(
                  title: Text('${discount.code} • ${discount.percentage}%'),
                  subtitle: Text(discount.description),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      DiscountChip(discount: discount),
                      IconButton(
                        icon: Icon(
                          discount.isActive
                              ? Icons.pause_circle_outline
                              : Icons.play_circle_outline,
                        ),
                        onPressed: () => context
                            .read<DiscountState>()
                            .toggleDiscount(discount.id),
                      ),
                    ],
                  ),
                ),
              ),
            )
            .toList(),
      ),
    );
  }

  void _addDiscount(BuildContext context) {
    final codeController = TextEditingController();
    final descController = TextEditingController();
    final percentController = TextEditingController();

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Add discount'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: codeController,
              decoration: const InputDecoration(labelText: 'Code'),
            ),
            const SizedBox(height: 8),
            TextField(
              controller: descController,
              decoration: const InputDecoration(labelText: 'Description'),
            ),
            const SizedBox(height: 8),
            TextField(
              controller: percentController,
              decoration: const InputDecoration(labelText: 'Percentage'),
              keyboardType: TextInputType.number,
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              final code = codeController.text.trim();
              final desc = descController.text.trim();
              final percent = double.tryParse(percentController.text.trim()) ?? 0;
              if (code.isEmpty || percent <= 0) return;
              context.read<DiscountState>().addDiscount(
                    Discount(
                      id: DateTime.now().millisecondsSinceEpoch.toString(),
                      code: code.toUpperCase(),
                      description: desc.isEmpty ? 'Promo offer' : desc,
                      percentage: percent,
                      isActive: true,
                    ),
                  );
              Navigator.pop(context);
            },
            child: const Text('Add'),
          ),
        ],
      ),
    );
  }
}
