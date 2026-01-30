enum BookingStatus { confirmed, pending, cancelled }

class Booking {
  final String id;
  final String userId;
  final String hotelId;
  final String hotelName;
  final DateTime checkIn;
  final DateTime checkOut;
  final int guests;
  final double totalPrice;
  final BookingStatus status;
  final String appliedDiscountCode;

  const Booking({
    required this.id,
    required this.userId,
    required this.hotelId,
    required this.hotelName,
    required this.checkIn,
    required this.checkOut,
    required this.guests,
    required this.totalPrice,
    required this.status,
    required this.appliedDiscountCode,
  });

  Booking copyWith({
    BookingStatus? status,
    double? totalPrice,
    String? appliedDiscountCode,
  }) {
    return Booking(
      id: id,
      userId: userId,
      hotelId: hotelId,
      hotelName: hotelName,
      checkIn: checkIn,
      checkOut: checkOut,
      guests: guests,
      totalPrice: totalPrice ?? this.totalPrice,
      status: status ?? this.status,
      appliedDiscountCode: appliedDiscountCode ?? this.appliedDiscountCode,
    );
  }
}
