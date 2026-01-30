import 'package:flutter/material.dart';

import '../models/booking.dart';

class BookingState extends ChangeNotifier {
  final List<Booking> _bookings = [];

  List<Booking> get bookings => List.unmodifiable(_bookings);

  List<Booking> bookingsByUser(String userId) {
    return _bookings.where((booking) => booking.userId == userId).toList();
  }

  void addBooking(Booking booking) {
    _bookings.add(booking);
    notifyListeners();
  }

  void cancelBooking(String bookingId) {
    final index = _bookings.indexWhere((booking) => booking.id == bookingId);
    if (index == -1) return;
    _bookings[index] = _bookings[index].copyWith(status: BookingStatus.cancelled);
    notifyListeners();
  }

  void updateBooking(Booking updated) {
    final index = _bookings.indexWhere((booking) => booking.id == updated.id);
    if (index == -1) return;
    _bookings[index] = updated;
    notifyListeners();
  }

  void removeBooking(String bookingId) {
    _bookings.removeWhere((booking) => booking.id == bookingId);
    notifyListeners();
  }
}
