import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/booking_controller.dart';

class BookingHistoryScreen extends StatelessWidget {
  final bookingController = Get.find<BookingController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Your Trips')),
      body: Obx(() {
        if (bookingController.bookings.isEmpty) {
          return const Center(child: Text('No trips yet'));
        }

        return ListView(
          padding: const EdgeInsets.all(16),
          children: [
            _section(
              title: 'Upcoming & Past Trips',
              bookings: bookingController.confirmedBookings,
            ),
            _section(
              title: 'Cancelled',
              bookings: bookingController.declinedBookings,
            ),
          ],
        );
      }),
    );
  }

  Widget _section({required String title, required List bookings}) {
    if (bookings.isEmpty) return const SizedBox();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 12),
        ...bookings.map((booking) {
          return Card(
            margin: const EdgeInsets.only(bottom: 12),
            child: ListTile(
              title: Text(booking.property.title),
              subtitle: Text(
                '${booking.checkIn.toString().split(' ')[0]} → '
                '${booking.checkOut.toString().split(' ')[0]}',
              ),
              trailing: Text(
                '\$${booking.totalPrice()}',
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
          );
        }).toList(),
      ],
    );
  }
}
