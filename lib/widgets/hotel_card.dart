import 'package:flutter/material.dart';

import '../models/hotel.dart';

class HotelCard extends StatelessWidget {
  final Hotel hotel;
  final VoidCallback onView;
  final VoidCallback onBook;

  const HotelCard({
    super.key,
    required this.hotel,
    required this.onView,
    required this.onBook,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 10),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: Image.network(
                hotel.imageUrl,
                height: 160,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(hotel.name,
                          style: Theme.of(context).textTheme.titleMedium),
                      const SizedBox(height: 4),
                      Text(hotel.location,
                          style: Theme.of(context).textTheme.bodyMedium),
                    ],
                  ),
                ),
                Chip(
                  label: Text('${hotel.overallRating}★'),
                ),
              ],
            ),
            const SizedBox(height: 10),
            Wrap(
              spacing: 8,
              runSpacing: 6,
              children: hotel.amenities
                  .map((amenity) => Chip(label: Text(amenity)))
                  .toList(),
            ),
            const SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('\$${hotel.pricePerNight.toStringAsFixed(0)} / night',
                    style: Theme.of(context).textTheme.titleMedium),
                Text(
                  hotel.isAvailable
                      ? '${hotel.availableRooms} rooms available'
                      : 'Sold out',
                  style: TextStyle(
                    color: hotel.isAvailable
                        ? Colors.green.shade700
                        : Colors.red.shade400,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: onView,
                    child: const Text('Explore'),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: ElevatedButton(
                    onPressed: hotel.isAvailable ? onBook : null,
                    child: const Text('Book now'),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
