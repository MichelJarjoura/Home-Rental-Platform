import 'package:airbnb_v1/models/property.dart';
import 'package:get/get.dart';
import '../models/booking.dart';

class BookingController extends GetxController {
  Rx<DateTime?> checkIn = Rx<DateTime?>(null);
  Rx<DateTime?> checkOut = Rx<DateTime?>(null);

  RxList<Booking> bookings = <Booking>[].obs;

  void setDates(DateTime start, DateTime end) {
    checkIn.value = start;
    checkOut.value = end;
  }

  int get nights {
    if (checkIn.value == null || checkOut.value == null) return 0;
    return checkOut.value!.difference(checkIn.value!).inDays;
  }

  bool get canBook => nights > 0;

  /// CONFIRM BOOKING
  void confirmBooking(Property property) {
    bookings.add(
      Booking(
        property: property,
        checkIn: checkIn.value!,
        checkOut: checkOut.value!,
        status: BookingStatus.confirmed,
        createdAt: DateTime.now(),
      ),
    );

    clearDates();
  }

  /// DECLINE / CANCEL
  void declineBooking(Property property) {
    bookings.add(
      Booking(
        property: property,
        checkIn: checkIn.value!,
        checkOut: checkOut.value!,
        status: BookingStatus.declined,
        createdAt: DateTime.now(),
      ),
    );

    clearDates();
  }

  void clearDates() {
    checkIn.value = null;
    checkOut.value = null;
  }

  /// FILTERS
  List<Booking> get confirmedBookings =>
      bookings.where((b) => b.status == BookingStatus.confirmed).toList();

  List<Booking> get declinedBookings =>
      bookings.where((b) => b.status == BookingStatus.declined).toList();

  double totalPrice(double pricePerNight) {
    return nights * pricePerNight;
  }

  void cancelBooking(Booking booking) {
    final index = bookings.indexOf(booking);

    if (index != -1) {
      bookings[index] = Booking(
        property: booking.property,
        checkIn: booking.checkIn,
        checkOut: booking.checkOut,
        status: BookingStatus.declined,
        createdAt: booking.createdAt,
      );
    }
  }

  void editBooking(Booking booking, DateTime newCheckIn, DateTime newCheckOut) {
    final index = bookings.indexOf(booking);

    if (index != -1) {
      bookings[index] = Booking(
        property: booking.property,
        checkIn: newCheckIn,
        checkOut: newCheckOut,
        status: booking.status, // keep confirmed
        createdAt: booking.createdAt,
      );
    }
  }
}
