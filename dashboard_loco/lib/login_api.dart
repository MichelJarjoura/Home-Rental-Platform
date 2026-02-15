import 'package:dio/dio.dart';

class LoginApi {
  final Dio dio = Dio(
    BaseOptions(
      baseUrl: 'https://yourdomain.com/api',
      headers: {'Accept': 'application/json'},
      followRedirects: false,
      validateStatus: (status) => true,
    ),
  );
  Future<Response> loginUser({
    required String phone,
    required String password,
  }) async {
    FormData formData = FormData.fromMap({
      "phone": phone,
      "password": password,
    });
    print(phone);
    return await dio.post("http://127.0.0.1:8000/api/login",data: formData);
  }
}
