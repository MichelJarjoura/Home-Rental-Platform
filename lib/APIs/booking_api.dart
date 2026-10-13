import 'package:dio/dio.dart';

import '../views/profile_screen.dart';

class BookingApi {
  final Dio dio = Dio(
    BaseOptions(
      baseUrl: 'https://yourdomain.com/api',
      headers: {'Accept': 'application/json'},
      followRedirects: false,
      validateStatus: (status) => true,
    ),
  );
  Future<Response> createBooking({
    required int id,
    required String checkIn,
    required String checkOut,
  }) async {
    FormData formData = FormData.fromMap({
      "apartments_id": id,
      "start_date": checkIn,
      "end_date": checkOut,
    });
    return await dio.post(
      "http://localhost:8000/api/book/create",
      data: formData,
      options: Options(headers: {"Authorization": "Bearer $loggedToken"}),
    );
  }

  Future<Response> updateBooking({
    required int id,
    required String checkIn,
    required String checkOut,
  }) async {
    FormData formData = FormData.fromMap({
      "start_date": checkIn,
      "end_date": checkOut,
    });

    return await dio.post(
      "http://localhost:8000/api/book/update/$id",
      data: formData,
      options: Options(
        headers: {
          "Authorization": "Bearer $loggedToken",
          "Accept": "application/json",
        },
      ),
    );
  }

  Future<Response> removeBooking({required int id}) async {
    return await dio.delete(
      "http://localhost:8000/api/book/cancel/$id",
      options: Options(
        headers: {
          "Authorization": "Bearer $loggedToken",
          "Accept": "application/json",
        },
      ),
    );
  }
}
