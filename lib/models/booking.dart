import '../models/property.dart';

enum BookingStatus { confirmed, pending, declined }

class Booking {
  int? id;
  final Property property;
  final DateTime checkIn;
  final DateTime checkOut;
  final BookingStatus status;
  final DateTime createdAt;

  Booking({
    this.id,
    required this.property,
    required this.checkIn,
    required this.checkOut,
    required this.status,
    required this.createdAt,
  });


  int get nights => checkOut.difference(checkIn).inDays;

  double totalPrice() => nights * property.price;
  factory Booking.fromJson(Map<String, dynamic> json) {
    int property=(json['apartments_id'] as num).toInt();
    late Property pr;
    for(Property p in propertiesss){
      if(p.id==property){
        pr=p;
      }
    }
    String st=json['status'];
    late BookingStatus b;
    if(st=="pending" || st=="modified"){
      b=BookingStatus.pending;
    }
    if(st=="cancelled"){
      b=BookingStatus.declined;
    }
    if(st=="accepted"){
      b=BookingStatus.confirmed;
    }
    int i=(json['id'] as num).toInt();
    print(i);
    return Booking(
        id:i,
        property: pr,
        checkIn: DateTime.parse(json['start_date']),
        checkOut: DateTime.parse(json['end_date']),
        status: b,
        createdAt: DateTime.parse(json['updated_at'])
    );
  }
}





class BackendBooking{
  final int apartment_id;
  final DateTime checkIn;
  final DateTime checkOut;
  BackendBooking ({
    required this.apartment_id,
    required this.checkIn,
    required this.checkOut,
});
  factory BackendBooking.fromJson(Map<String, dynamic> json) {
    return BackendBooking(
      apartment_id: json['id'],
      checkIn: DateTime.parse(json['start_date']),
      checkOut: DateTime.parse(json['end_date']),
    );
  }

  bool isDateBooked(DateTime date, List<BackendBooking> bookings) {
    for (final booking in bookings) {
      final start = booking.checkIn;
      final end = booking.checkOut;

      // normalize time
      final d = DateTime(date.year, date.month, date.day);

      if (!d.isBefore(start) && !d.isAfter(end)) {
        return true;
      }
    }
    return false;
  }
}
class UserBooking{
  final int apartment_id;
  final DateTime checkIn;
  final DateTime checkOut;
  final String state;
  final DateTime createdAt;
  UserBooking ({
    required this.apartment_id,
    required this.checkIn,
    required this.checkOut,
    required this.state,
    required this.createdAt,
  });
  factory UserBooking.fromJson(Map<String, dynamic> json) {
    return UserBooking(
      apartment_id: json['apartment_id'],
      checkIn: DateTime.parse(json['start_date']),
      checkOut: DateTime.parse(json['end_date']),
      state: json['status'],
      createdAt: DateTime.parse(json['updated_at'])
    );
  }

}