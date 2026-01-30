import 'package:flutter/material.dart';

import '../data/demo_data.dart';
import '../models/hotel.dart';

class HotelState extends ChangeNotifier {
  List<Hotel> _hotels = List.from(DemoData.hotels);
  String _query = '';

  List<Hotel> get hotels {
    if (_query.isEmpty) {
      return _hotels;
    }
    final q = _query.toLowerCase();
    return _hotels
        .where((hotel) =>
            hotel.name.toLowerCase().contains(q) ||
            hotel.location.toLowerCase().contains(q))
        .toList();
  }

  void updateSearch(String value) {
    _query = value;
    notifyListeners();
  }

  Hotel? findById(String id) {
    try {
      return _hotels.firstWhere((hotel) => hotel.id == id);
    } catch (_) {
      return null;
    }
  }

  void updateAvailability(String hotelId, int delta) {
    _hotels = _hotels.map((hotel) {
      if (hotel.id != hotelId) return hotel;
      final updatedRooms =
          (hotel.availableRooms + delta).clamp(0, hotel.totalRooms);
      return Hotel(
        id: hotel.id,
        name: hotel.name,
        location: hotel.location,
        city: hotel.city,
        country: hotel.country,
        pricePerNight: hotel.pricePerNight,
        overallRating: hotel.overallRating,
        starRating: hotel.starRating,
        category: hotel.category,
        totalRooms: hotel.totalRooms,
        availableRooms: updatedRooms,
        amenities: hotel.amenities,
        imageUrl: hotel.imageUrl,
        description: hotel.description,
        checkInTime: hotel.checkInTime,
        checkOutTime: hotel.checkOutTime,
        roomTypes: hotel.roomTypes,
      );
    }).toList();
    notifyListeners();
  }
}
