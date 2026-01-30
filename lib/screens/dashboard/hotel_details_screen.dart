import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

import '../../models/booking.dart';
import '../../models/notification_item.dart';
import '../../models/payment.dart';
import '../../state/booking_state.dart';
import '../../state/discount_state.dart';
import '../../state/hotel_state.dart';
import '../../state/notification_state.dart';
import '../../state/payment_state.dart';
import '../../state/profile_state.dart';
import '../../widgets/primary_button.dart';

class HotelDetailsScreen extends StatefulWidget {
  final String hotelId;

  const HotelDetailsScreen({super.key, required this.hotelId});

  @override
  State<HotelDetailsScreen> createState() => _HotelDetailsScreenState();
}

class _HotelDetailsScreenState extends State<HotelDetailsScreen> {
  DateTime _checkIn = DateTime.now().add(const Duration(days: 2));
  DateTime _checkOut = DateTime.now().add(const Duration(days: 5));
  int _guests = 2;
  final _discountController = TextEditingController();
  String _appliedCode = '';
  double _discountPercent = 0;

  @override
  void dispose() {
    _discountController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final hotel = context.watch<HotelState>().findById(widget.hotelId);
    if (hotel == null) {
      return const Scaffold(body: Center(child: Text('Hotel not found')));
    }
    final nights = _checkOut.difference(_checkIn).inDays.clamp(1, 60);
    final baseTotal = hotel.pricePerNight * nights;
    final total = baseTotal * (1 - _discountPercent / 100);

    return Scaffold(
      appBar: AppBar(title: Text(hotel.name)),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(20),
              child: Image.network(
                hotel.imageUrl,
                height: 220,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
            ),
            const SizedBox(height: 16),
            Text(hotel.location, style: Theme.of(context).textTheme.bodyMedium),
            const SizedBox(height: 8),
            Text(hotel.description),
            const SizedBox(height: 16),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: hotel.amenities.map((a) => Chip(label: Text(a))).toList(),
            ),
            const SizedBox(height: 20),
            Text('Plan your stay',
                style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: _DateCard(
                    label: 'Check-in',
                    date: _checkIn,
                    onTap: () => _pickDate(isCheckIn: true),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _DateCard(
                    label: 'Check-out',
                    date: _checkOut,
                    onTap: () => _pickDate(isCheckIn: false),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                const Text('Guests'),
                const SizedBox(width: 12),
                DropdownButton<int>(
                  value: _guests,
                  items: List.generate(
                    6,
                    (index) => DropdownMenuItem(
                      value: index + 1,
                      child: Text('${index + 1}'),
                    ),
                  ),
                  onChanged: (value) =>
                      setState(() => _guests = value ?? 2),
                ),
                const Spacer(),
                Text('$nights nights'),
              ],
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _discountController,
              decoration: InputDecoration(
                labelText: 'Discount code',
                suffixIcon: TextButton(
                  onPressed: () => _applyDiscount(context),
                  child: const Text('Apply'),
                ),
              ),
            ),
            if (_appliedCode.isNotEmpty)
              Padding(
                padding: const EdgeInsets.only(top: 8),
                child: Text(
                  'Applied $_appliedCode ($_discountPercent% off)',
                  style: TextStyle(color: Colors.green.shade700),
                ),
              ),
            const SizedBox(height: 20),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    _SummaryRow(label: 'Base price', value: '\$${baseTotal.toStringAsFixed(0)}'),
                    _SummaryRow(label: 'Discount', value: '-${_discountPercent.toStringAsFixed(0)}%'),
                    const Divider(),
                    _SummaryRow(
                      label: 'Total',
                      value: '\$${total.toStringAsFixed(0)}',
                      isBold: true,
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),
            PrimaryButton(
              label: 'Confirm booking & Pay',
              icon: Icons.lock_outline,
              onPressed: hotel.isAvailable ? () => _confirmBooking(context, hotel.pricePerNight, total) : null,
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _pickDate({required bool isCheckIn}) async {
    final initial = isCheckIn ? _checkIn : _checkOut;
    final picked = await showDatePicker(
      context: context,
      initialDate: initial,
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 365)),
    );
    if (picked == null) return;
    setState(() {
      if (isCheckIn) {
        _checkIn = picked;
        if (_checkOut.isBefore(_checkIn.add(const Duration(days: 1)))) {
          _checkOut = _checkIn.add(const Duration(days: 2));
        }
      } else {
        _checkOut = picked;
        if (_checkOut.isBefore(_checkIn.add(const Duration(days: 1)))) {
          _checkIn = _checkOut.subtract(const Duration(days: 2));
        }
      }
    });
  }

  void _applyDiscount(BuildContext context) {
    final discountState = context.read<DiscountState>();
    final discount = discountState.findByCode(_discountController.text.trim());
    if (discount == null || !discount.isActive) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Invalid or inactive discount code')),
      );
      return;
    }
    setState(() {
      _appliedCode = discount.code;
      _discountPercent = discount.percentage;
    });
  }

  void _confirmBooking(BuildContext context, double nightly, double total) {
    final profile = context.read<ProfileState>().profile;
    final bookingId = DateTime.now().millisecondsSinceEpoch.toString();
    final booking = Booking(
      id: bookingId,
      userId: profile.id,
      hotelId: widget.hotelId,
      hotelName: context.read<HotelState>().findById(widget.hotelId)!.name,
      checkIn: _checkIn,
      checkOut: _checkOut,
      guests: _guests,
      totalPrice: total,
      status: BookingStatus.confirmed,
      appliedDiscountCode: _appliedCode,
    );

    context.read<BookingState>().addBooking(booking);
    context.read<HotelState>().updateAvailability(widget.hotelId, -1);
    context.read<PaymentState>().addPayment(
          Payment(
            id: 'pay_$bookingId',
            bookingId: bookingId,
            amount: total,
            paidAt: DateTime.now(),
            status: PaymentStatus.success,
            method: 'Demo Card',
          ),
        );
    context.read<NotificationState>().addNotification(
          NotificationItem(
            id: 'n_$bookingId',
            title: 'Booking confirmed',
            body:
                'Your stay at ${booking.hotelName} is confirmed. Enjoy your trip!',
            createdAt: DateTime.now(),
            isRead: false,
          ),
        );

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Payment successful'),
        content: Text(
            'Your booking is confirmed. Total charged: \$${total.toStringAsFixed(0)}'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Done'),
          ),
        ],
      ),
    );
  }
}

class _DateCard extends StatelessWidget {
  final String label;
  final DateTime date;
  final VoidCallback onTap;

  const _DateCard({
    required this.label,
    required this.date,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final format = DateFormat('MMM d');
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: const Color(0xFFE4E7EC)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(label, style: Theme.of(context).textTheme.bodyMedium),
            const SizedBox(height: 6),
            Text(format.format(date),
                style: Theme.of(context).textTheme.titleMedium),
          ],
        ),
      ),
    );
  }
}

class _SummaryRow extends StatelessWidget {
  final String label;
  final String value;
  final bool isBold;

  const _SummaryRow({
    required this.label,
    required this.value,
    this.isBold = false,
  });

  @override
  Widget build(BuildContext context) {
    final style = isBold
        ? Theme.of(context).textTheme.titleMedium
        : Theme.of(context).textTheme.bodyMedium;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: style),
          Text(value, style: style),
        ],
      ),
    );
  }
}
