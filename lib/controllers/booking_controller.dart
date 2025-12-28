import 'package:get/get.dart';

class BookingController extends GetxController {
  Rx<DateTime?> checkIn = Rx<DateTime?>(null);
  Rx<DateTime?> checkOut = Rx<DateTime?>(null);

  void setDates(DateTime start, DateTime end) {
    checkIn.value = start;
    checkOut.value = end;
  }

  int get nights {
    if (checkIn.value == null || checkOut.value == null) return 0;
    return checkOut.value!.difference(checkIn.value!).inDays;
  }

  double totalPrice(double pricePerNight) {
    return nights * pricePerNight;
  }

  bool get canBook => nights > 0;
}
