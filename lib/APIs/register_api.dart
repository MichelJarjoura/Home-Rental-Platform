import 'dart:io';
import 'package:dio/dio.dart';
import 'package:image_picker/image_picker.dart' show XFile;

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
    required XFile profileImage,
    required XFile idImage,
  }) async {
    FormData formData = FormData.fromMap({
      "first_name": firstName,
      "last_name": lastName,
      "email": email,
      "phone": phone,
      "birth_date": date,
      "password": password,
      "personal_photo": await MultipartFile.fromFile(
        profileImage.path,
        filename: "profile.jpg",
      ),
      "id_photo": await MultipartFile.fromFile(
        idImage.path,
        filename: "id.jpg",
      ),
    });
    for (var f in formData.fields) {
      print('${f.key}: ${f.value}');
    }
    for (var f in formData.files) {
      print('${f.key}: ${f.value.filename}');
    }
    print(profileImage.path);
    

    return await dio.post("http://127.0.0.1:8000/api/register", data: formData);
  }
}
