import 'package:dio/dio.dart';

class RegisterApiService {
  final Dio dio = Dio(
    BaseOptions(
      baseUrl: 'https://yourdomain.com/api',
      headers: {'Accept': 'application/json'},
      followRedirects: false,
      validateStatus: (status) => true,
    ),
  );
  Future<Response> test() async {
    final response = await dio.post(
      'http://127.0.0.1:8000/api/register',
      // data: formData
    );

    return response;
  }

  Future<Response> registerUser({
    required String firstName,
    required String lastName,
    String? email,
    required String phone,
    required String date,
    required String password,
  }) async {
    FormData formData = FormData.fromMap({
      "first_name": firstName,
      "last_name": lastName,
      "email": email,
      "phone": phone,
      "birth_date": date,
      "password": password,
    });

    return await dio.post("http://127.0.0.1:8000/api/register", data: formData);
  }
}
