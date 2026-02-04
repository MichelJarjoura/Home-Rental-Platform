import '../models/booking.dart';

bool isUnavailable(DateTime day, List<BackendBooking> bookings) {
  final today = DateTime.now();
  final d = DateTime(day.year, day.month, day.day);

  if (d.isBefore(DateTime(today.year, today.month, today.day))) {
    return true;
  }

  for (final booking in bookings) {
    final start = DateTime(
      booking.checkIn.year,
      booking.checkIn.month,
      booking.checkIn.day,
    );
    final end = DateTime(
      booking.checkOut.year,
      booking.checkOut.month,
      booking.checkOut.day,
    );

    if (!d.isBefore(start) && !d.isAfter(end)) {
      return true;
    }
  }

  return false;
}
