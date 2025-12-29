import '../models/property.dart';

enum BookingStatus { confirmed, pending, declined }

class Booking {
  final Property property;
  final DateTime checkIn;
  final DateTime checkOut;
  final BookingStatus status;
  final DateTime createdAt;

  Booking({
    required this.property,
    required this.checkIn,
    required this.checkOut,
    required this.status,
    required this.createdAt,
  });

  int get nights => checkOut.difference(checkIn).inDays;

  double totalPrice() => nights * property.price;
}
