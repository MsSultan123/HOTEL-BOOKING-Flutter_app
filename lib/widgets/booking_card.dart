import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../models/booking.dart';

class BookingCard extends StatelessWidget {
  final Booking booking;
  final VoidCallback? onCancel;
  final VoidCallback? onEdit;
  final VoidCallback? onRemove;

  const BookingCard({
    super.key,
    required this.booking,
    this.onCancel,
    this.onEdit,
    this.onRemove,
  });

  @override
  Widget build(BuildContext context) {
    final dateFormat = DateFormat('MMM d, yyyy');
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 10),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(booking.hotelName,
                    style: Theme.of(context).textTheme.titleMedium),
                Chip(label: Text(booking.status.name.toUpperCase())),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              '${dateFormat.format(booking.checkIn)} - ${dateFormat.format(booking.checkOut)}',
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            const SizedBox(height: 8),
            Text('Guests: ${booking.guests}'),
            const SizedBox(height: 6),
            Text('Total: \$${booking.totalPrice.toStringAsFixed(0)}'),
            const SizedBox(height: 12),
            Wrap(
              spacing: 8,
              children: [
                if (onEdit != null)
                  OutlinedButton(
                    onPressed: onEdit,
                    child: const Text('Edit'),
                  ),
                if (onCancel != null)
                  OutlinedButton(
                    onPressed: onCancel,
                    child: const Text('Cancel'),
                  ),
                if (onRemove != null)
                  TextButton(
                    onPressed: onRemove,
                    child: const Text('Remove'),
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
