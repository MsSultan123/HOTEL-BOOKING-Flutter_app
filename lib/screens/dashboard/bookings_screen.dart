import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../models/booking.dart';
import '../../state/auth_state.dart';
import '../../state/booking_state.dart';
import '../../state/hotel_state.dart';
import '../../widgets/booking_card.dart';

class BookingsScreen extends StatelessWidget {
  const BookingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final userId = context.watch<AuthState>().currentUser.id;
    final bookings = context.watch<BookingState>().bookingsByUser(userId);

    if (bookings.isEmpty) {
      return const Center(child: Text('No bookings yet.'));
    }

    return ListView(
      padding: const EdgeInsets.all(20),
      children: bookings
          .map(
            (booking) => BookingCard(
              booking: booking,
              onCancel: booking.status == BookingStatus.confirmed
                  ? () => _cancelBooking(context, booking)
                  : null,
              onRemove: () => _removeBooking(context, booking),
              onEdit: () => _editBooking(context, booking),
            ),
          )
          .toList(),
    );
  }

  void _cancelBooking(BuildContext context, Booking booking) {
    context.read<BookingState>().cancelBooking(booking.id);
    context.read<HotelState>().updateAvailability(booking.hotelId, 1);
  }

  void _removeBooking(BuildContext context, Booking booking) {
    context.read<BookingState>().removeBooking(booking.id);
  }

  void _editBooking(BuildContext context, Booking booking) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (_) => _EditBookingSheet(booking: booking),
    );
  }
}

class _EditBookingSheet extends StatefulWidget {
  final Booking booking;

  const _EditBookingSheet({required this.booking});

  @override
  State<_EditBookingSheet> createState() => _EditBookingSheetState();
}

class _EditBookingSheetState extends State<_EditBookingSheet> {
  late DateTime _checkIn;
  late DateTime _checkOut;
  late int _guests;

  @override
  void initState() {
    _checkIn = widget.booking.checkIn;
    _checkOut = widget.booking.checkOut;
    _guests = widget.booking.guests;
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        left: 20,
        right: 20,
        top: 20,
        bottom: MediaQuery.of(context).viewInsets.bottom + 20,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text('Edit booking', style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: TextButton(
                  onPressed: () => _pickDate(context, true),
                  child: Text('Check-in: ${_checkIn.toLocal().toString().split(' ')[0]}'),
                ),
              ),
              Expanded(
                child: TextButton(
                  onPressed: () => _pickDate(context, false),
                  child: Text('Check-out: ${_checkOut.toLocal().toString().split(' ')[0]}'),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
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
                onChanged: (value) => setState(() => _guests = value ?? 2),
              ),
            ],
          ),
          const SizedBox(height: 16),
          ElevatedButton(
            onPressed: () {
              final updated = widget.booking.copyWith(
                status: BookingStatus.confirmed,
              );
              context.read<BookingState>().updateBooking(
                    Booking(
                      id: updated.id,
                      userId: updated.userId,
                      hotelId: updated.hotelId,
                      hotelName: updated.hotelName,
                      checkIn: _checkIn,
                      checkOut: _checkOut,
                      guests: _guests,
                      totalPrice: updated.totalPrice,
                      status: updated.status,
                      appliedDiscountCode: updated.appliedDiscountCode,
                    ),
                  );
              Navigator.pop(context);
            },
            child: const Text('Save changes'),
          ),
        ],
      ),
    );
  }

  Future<void> _pickDate(BuildContext context, bool isCheckIn) async {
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
}
