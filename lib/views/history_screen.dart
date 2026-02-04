import 'package:airbnb_v1/models/booking.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/booking_controller.dart';
import '../widgets/booking_calendar.dart';

class BookingHistoryScreen extends StatelessWidget {
  final bookingController = Get.find<BookingController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title:  Text('Your Trips'.tr)),
      body: RefreshIndicator(child: Obx(() {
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
            _section(
              context: context,
              title: 'Pending'.tr,
              bookings: bookingController.pendingBookings,
            ),
          ],
        );
      }), onRefresh: () async {
    await bookingController.fetchBookings(); // 👈 your refresh logic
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

                  if ( booking.status == BookingStatus.pending) ...[
                    const Divider(),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        TextButton(
                          onPressed: () async {
                            Get.bottomSheet(
                              Container(
                                padding: const EdgeInsets.all(16),
                                decoration: const BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
                                ),
                                child: BookingCalendar(
                                  property: booking.property,
                                  onRangeSelected: (range) {
                                    // 👈 save to your controller exactly like you wanted
                                   bookingController.editBooking(booking, range.start, range.end);
                                    print("Saved Start: ${range.start}, End: ${range.end}");
                                  },
                                ),
                              ),
                              isScrollControlled: true,
                            );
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
