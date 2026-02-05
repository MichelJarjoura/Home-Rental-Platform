import 'package:airbnb_v1/models/booking.dart';
import 'package:dio/dio.dart';

import '../views/profile_screen.dart';

class HostBookingApi {
  final Dio dio = Dio(
    BaseOptions(
      baseUrl: 'https://yourdomain.com/api',
      headers: {'Accept': 'application/json'},
      followRedirects: false,
      validateStatus: (status) => true,
    ),
  );

  Future<Response> updateBooking({
    required int id,
  }) async {
    FormData formData = FormData.fromMap({
     "status":"accepted"
    });
    print("http://localhost:8000/api/book/update/$id");
    return await dio.post(
      "http://localhost:8000/api/book/update/$id",
      data: formData,
      options: Options(headers: {"Authorization": "Bearer $loggedToken","Accept": "application/json",}),
    );
  }
  Future<Response> removeBooking({required int id})async{
    return await dio.delete("http://localhost:8000/api/book/cancel/$id", options: Options(headers: {"Authorization": "Bearer $loggedToken","Accept": "application/json",}));
  }
}