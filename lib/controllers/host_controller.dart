import 'package:airbnb_v1/APIs/host_booking_api.dart';
import 'package:airbnb_v1/models/booking.dart';
import 'package:dio/dio.dart';
import 'package:get/get.dart';

import '../views/profile_screen.dart';

class HostController extends GetxController{
 final Dio _dio =Dio();
 final RxList<Booking> hostBookings=<Booking>[].obs;
 final RxBool isLoading = false.obs;
 final RxString error = ''.obs;
 final String baseUrl = "http://127.0.0.1:8000";
 void onInit() {
   super.onInit();
   fetchBookings();
 }
 Future<void> fetchBookings()async{
   try{

     isLoading.value = true;
     error.value = '';

     final response = await _dio.get("http://localhost:8000/api/book/show/owner/all",options: Options(headers: {"Authorization": "Bearer $loggedToken"}),);
     final List data = response.data["bookings"];
     print(data);
     final list = data.map((e) => Booking.fromJson(e)).toList();
     hostBookings.clear();
     hostBookings.assignAll(list);
     print("asdfhjklashdfklhalksdfhkljhasdjklfhjklasdhfjasdhfjklhasdjfkhkjlasdfh");
   }
   catch (e) {
     print(e);

   } finally {
     isLoading.value = false;
   }
 }
 List<Booking> get confirmedBookings =>
     hostBookings.where((b) => b.status == BookingStatus.confirmed).toList();
 List<Booking> get declinedBookings =>
     hostBookings.where((b) => b.status == BookingStatus.declined).toList();
 List<Booking> get pendingBookings =>
     hostBookings.where((b) => b.status == BookingStatus.pending).toList();
 void cancelBooking(Booking booking) {
   final index = hostBookings.indexOf(booking);

   if (index != -1) {
     hostBookings[index] = Booking(
       property: booking.property,
       checkIn: booking.checkIn,
       checkOut: booking.checkOut,
       status: BookingStatus.declined,
       createdAt: booking.createdAt,
     );
   }
   submitRemoveBooking(booking.id!);
 }

 void editBooking(Booking booking) {
   final index = hostBookings.indexOf(booking);
   if (index != -1) {
     hostBookings[index] = Booking(
       property: booking.property,
       checkIn: booking.checkIn,
       checkOut: booking.checkOut,
       status: BookingStatus.confirmed, // keep confirmed
       createdAt: booking.createdAt,
     );
   }
   print(booking.id);

   submitEditBooking(booking.id!);
 }
 final HostBookingApi apiService =HostBookingApi();
 Future<void> submitEditBooking(int id)async{
   isLoading.value=true;
   try{
     final response=await apiService.updateBooking(id: id);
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