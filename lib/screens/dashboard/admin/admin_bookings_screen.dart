import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../models/booking.dart';
import '../../../state/booking_state.dart';
import '../../../state/hotel_state.dart';
import '../../../widgets/booking_card.dart';

class AdminBookingsScreen extends StatelessWidget {
  const AdminBookingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final bookings = context.watch<BookingState>().bookings;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Manage bookings'),
        actions: [
          IconButton(
            icon: const Icon(Icons.add),
            onPressed: () => _addBooking(context),
          ),
        ],
      ),
      body: bookings.isEmpty
          ? const Center(child: Text('No bookings created yet.'))
          : ListView(
              padding: const EdgeInsets.all(16),
              children: bookings
                  .map(
                    (booking) => BookingCard(
                      booking: booking,
                      onCancel: booking.status == BookingStatus.confirmed
                          ? () => context
                              .read<BookingState>()
                              .cancelBooking(booking.id)
                          : null,
                      onEdit: () => _editBooking(context, booking),
                      onRemove: () => context
                          .read<BookingState>()
                          .removeBooking(booking.id),
                    ),
                  )
                  .toList(),
            ),
    );
  }

  void _addBooking(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (_) => const _AddBookingSheet(),
    );
  }

  void _editBooking(BuildContext context, Booking booking) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (_) => _EditBookingSheet(booking: booking),
    );
  }
}

class _AddBookingSheet extends StatefulWidget {
  const _AddBookingSheet();

  @override
  State<_AddBookingSheet> createState() => _AddBookingSheetState();
}

class _AddBookingSheetState extends State<_AddBookingSheet> {
  String? _hotelId;
  DateTime _checkIn = DateTime.now().add(const Duration(days: 1));
  DateTime _checkOut = DateTime.now().add(const Duration(days: 3));
  int _guests = 2;

  @override
  Widget build(BuildContext context) {
    final hotels = context.watch<HotelState>().hotels;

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
          Text('Add booking', style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 12),
          DropdownButtonFormField<String>(
            value: _hotelId,
            decoration: const InputDecoration(labelText: 'Hotel'),
            items: hotels
                .map(
                  (hotel) => DropdownMenuItem(
                    value: hotel.id,
                    child: Text(hotel.name),
                  ),
                )
                .toList(),
            onChanged: (value) => setState(() => _hotelId = value),
          ),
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
            onPressed: _hotelId == null
                ? null
                : () {
                    final hotel = context.read<HotelState>().findById(_hotelId!);
                    if (hotel == null) return;
                    final nights = _checkOut.difference(_checkIn).inDays.clamp(1, 30);
                    final booking = Booking(
                      id: DateTime.now().millisecondsSinceEpoch.toString(),
                      userId: 'u1',
                      hotelId: hotel.id,
                      hotelName: hotel.name,
                      checkIn: _checkIn,
                      checkOut: _checkOut,
                      guests: _guests,
                      totalPrice: hotel.pricePerNight * nights,
                      status: BookingStatus.confirmed,
                      appliedDiscountCode: '',
                    );
                    context.read<BookingState>().addBooking(booking);
                    Navigator.pop(context);
                  },
            child: const Text('Add booking'),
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

class _EditBookingSheet extends StatefulWidget {
  final Booking booking;

  const _EditBookingSheet({required this.booking});

  @override
  State<_EditBookingSheet> createState() => _EditBookingSheetState();
}

class _EditBookingSheetState extends State<_EditBookingSheet> {
  late DateTime _checkIn;
  late DateTime _checkOut;

  @override
  void initState() {
    _checkIn = widget.booking.checkIn;
    _checkOut = widget.booking.checkOut;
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
          const SizedBox(height: 16),
          ElevatedButton(
            onPressed: () {
              context.read<BookingState>().updateBooking(
                    Booking(
                      id: widget.booking.id,
                      userId: widget.booking.userId,
                      hotelId: widget.booking.hotelId,
                      hotelName: widget.booking.hotelName,
                      checkIn: _checkIn,
                      checkOut: _checkOut,
                      guests: widget.booking.guests,
                      totalPrice: widget.booking.totalPrice,
                      status: widget.booking.status,
                      appliedDiscountCode: widget.booking.appliedDiscountCode,
                    ),
                  );
              Navigator.pop(context);
            },
            child: const Text('Save updates'),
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
