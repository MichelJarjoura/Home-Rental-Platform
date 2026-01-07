import 'package:airbnb_v1/models/booking.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/booking_controller.dart';

class BookingHistoryScreen extends StatelessWidget {
  final bookingController = Get.find<BookingController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title:  Text('Your Trips'.tr)),
      body: Obx(() {
        if (bookingController.bookings.isEmpty) {
          return  Center(child: Text('No trips yet'.tr));
        }

        return ListView(
          padding: const EdgeInsets.all(16),
          children: [
            _section(
              context: context,
              title: 'Upcoming & Past Trips'.tr,
              bookings: bookingController.confirmedBookings,
            ),
            _section(
              context: context,
              title: 'Cancelled'.tr,
              bookings: bookingController.declinedBookings,
            ),
          ],
        );
      }),
    );
  }

  Widget _section({
    required BuildContext context,
    required String title,
    required List bookings,
  }) {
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
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ListTile(
                    contentPadding: EdgeInsets.zero,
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

                  if (booking.status == BookingStatus.confirmed) ...[
                    const Divider(),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        TextButton(
                          onPressed: () async {
                            final picked = await showDateRangePicker(
                              context: context,
                              firstDate: DateTime.now(),
                              lastDate: DateTime.now().add(
                                const Duration(days: 365),
                              ),
                              initialDateRange: DateTimeRange(
                                start: booking.checkIn,
                                end: booking.checkOut,
                              ),
                            );

                            if (picked != null) {
                              bookingController.editBooking(
                                booking,
                                picked.start,
                                picked.end,
                              );
                            }
                          },
                          child:  Text('Edit'.tr),
                        ),
                        TextButton(
                          onPressed: () {
                            Get.defaultDialog(
                              title: 'Cancel booking?'.tr,
                              middleText: 'This action cannot be undone'.tr,
                              textConfirm: 'Yes, cancel'.tr,
                              textCancel: 'No'.tr,
                              confirmTextColor: Colors.white,
                              onConfirm: () {
                                bookingController.cancelBooking(booking);
                                Get.back();
                              },
                            );
                          },
                          child:  Text(
                            'Cancel'.tr,
                            style: TextStyle(color: Colors.red),
                          ),
                        ),
                      ],
                    ),
                  ],
                ],
              ),
            ),
          );
        }).toList(),
      ],
    );
  }
}
