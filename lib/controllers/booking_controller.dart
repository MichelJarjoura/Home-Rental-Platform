import 'package:airbnb_v1/APIs/booking_api.dart';
import 'package:airbnb_v1/models/property.dart';
import 'package:dio/dio.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import '../models/booking.dart';
import '../views/profile_screen.dart';

class BookingController extends GetxController {
  Rx<DateTime?> checkIn = Rx<DateTime?>(null);
  Rx<DateTime?> checkOut = Rx<DateTime?>(null);

  RxList<Booking> bookings = <Booking>[].obs;
  @override
  Future<void> onInit() async {
    // TODO: implement onInit
    super.onInit();
    fetchBookings();
  }
  final Dio _dio = Dio();
  final RxBool isLoading = false.obs;
  final RxString error = ''.obs;

  Future<void> fetchBookings()async{
   try{

      isLoading.value = true;
    error.value = '';

    final response = await _dio.get("http://localhost:8000/api/book/show/all",options: Options(headers: {"Authorization": "Bearer $loggedToken"}),);
    final List data = response.data["bookings"];
    print(data);
    final list = data.map((e) => Booking.fromJson(e)).toList();
      bookings.clear();
     bookings.assignAll(list);
    print("asdfhjklashdfklhalksdfhkljhasdjklfhjklasdhfjasdhfjklhasdjfkhkjlasdfh");
    print(bookings[0].status);
    }
    catch (e) {
      print(e);

    } finally {
      isLoading.value = false;
    }
  }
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
  Future<void> confirmBooking(Property property) async {
    DateTime? inn=checkIn.value;
    String start= DateFormat('yyyy-MM-dd').format(inn!);
    DateTime? outt=checkOut.value;
    String end= DateFormat('yyyy-MM-dd').format(outt!);


    bookings.add(
      Booking(
        id: await submitBooking(property.id, start, end),
        property: property,
        checkIn: checkIn.value!,
        checkOut: checkOut.value!,
        status: BookingStatus.pending,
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
  List<Booking> get pendingBookings =>
      bookings.where((b) => b.status == BookingStatus.pending).toList();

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
    submitRemoveBooking(booking.id!);
  }

  void editBooking(Booking booking, DateTime newCheckIn, DateTime newCheckOut) {
    final index = bookings.indexOf(booking);
    DateTime? inn=newCheckIn;
    String start= DateFormat('yyyy-MM-dd').format(inn!);
    DateTime? outt=newCheckOut;
    String end= DateFormat('yyyy-MM-dd').format(outt!);
    print("object");
    if (index != -1) {
      bookings[index] = Booking(
        property: booking.property,
        checkIn: newCheckIn,
        checkOut: newCheckOut,
        status: booking.status, // keep confirmed
        createdAt: booking.createdAt,
      );
    }
    print(booking.id);
    print(start);
    print(end);
    submitEditBooking(booking.id!, start, end);
  }
  final BookingApi apiService =BookingApi();
  Future<int?> submitBooking(int id,String start,String end)async{
    isLoading.value=true;
    try{
      final response=await apiService.createBooking(id: id, checkIn: start, checkOut: end);
      if(response.statusCode==200){
        Get.snackbar("Success", "you reverse a booking wait until host accept");
        final List data = response.data["bookings"];
        print(data);
        final list = data.map((e) => Booking.fromJson(e)).toList();
        return list[0].id;
      }
      else{
        print(response.statusCode);
        print(response);
      }
    }
    catch(e){
      Get.snackbar("Error",e.toString());
    }
    finally{
      isLoading.value=false;
    }
  }
  Future<void> submitEditBooking(int id,String start,String end)async{
    isLoading.value=true;
    try{
      final response=await apiService.updateBooking(id: id, checkIn: start, checkOut: end, );
      if(response.statusCode==200){
        Get.snackbar("Success", "updated");

      }
      else{
        print(response.statusCode);
        print(response.data);
      }
    }
    catch(e){
      Get.snackbar("Error",e.toString());
    }
    finally{
      isLoading.value=false;
    }
  }
  Future<void> submitRemoveBooking(int id)async{
    isLoading.value=false;
    try{
      final response=await apiService.removeBooking(id: id);if(response.statusCode==200){
        Get.snackbar("Success", "updated");

      }
      else{
        print(response.statusCode);
        print(response.data);
      }
    }
    catch(e){
      Get.snackbar("Error",e.toString());
    }
    finally{
      isLoading.value=false;
    }
  }
}
class BackendBookingController extends GetxController{
  final Dio _dio=Dio();
  final RxList<BackendBooking> bookings=<BackendBooking>[].obs;
  final RxBool isLoading = false.obs;
  final RxString error = ''.obs;
  final String baseUrl = "http://127.0.0.1:8000";
  Future<void> fetchApartmentBookings(Property p,int id)async{
    try{
      isLoading.value = true;
      error.value = '';

      final response = await _dio.get("$baseUrl/api/book/ShowOneApartmentBooking/$id/");
      final List data = response.data['booking'];
      final list =data.map((e)=>BackendBooking.fromJson(e)).toList();
      p.bookings=list;
    }catch (e) {
      error.value = "Failed to load apartments";
      print(e);
    } finally {
      isLoading.value = false;
    }
  }
}
