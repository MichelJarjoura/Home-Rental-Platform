import 'package:airbnb_v1/controllers/host_controller.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
import 'package:get/get_utils/src/extensions/internacionalization.dart';

import '../../models/booking.dart';

class TodayScreen extends StatelessWidget {
 final bookingController =Get.put(HostController());



  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title:  Text('Booking Requests'.tr)),
      body: RefreshIndicator(child: Obx(() {
        if (bookingController.hostBookings.isEmpty) {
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
                            Get.defaultDialog(
                              title: 'Accept booking?'.tr,
                              middleText: 'This action cannot be undone'.tr,
                              textConfirm: 'Yes'.tr,
                              textCancel: 'No'.tr,
                              confirmTextColor: Colors.white,
                              onConfirm: () {
                                bookingController.editBooking(booking);
                                Get.back();
                              },
                            );
                          },
                          child:  Text('Accept'.tr),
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
