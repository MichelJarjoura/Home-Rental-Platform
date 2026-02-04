import 'package:dio/dio.dart';
import 'package:image_picker/image_picker.dart';

import '../views/profile_screen.dart';

class ApartmentApiService {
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
      'http://127.0.0.1:8000/api/apartments/store',
      // data: formData
    );
    return response;
  }

  Future<Response> createApartment({
    required String title,
    required String description,
    required String totalArea,
    required String pricePerDay,
    required String pricePerMonth,
    required String state,
    required String city,
    required String street,
    required String buildingNumber,
    required String level,
    required List<XFile> images,
  }) async {
    List<MultipartFile> photoFiles = [];
    for (var image in images) {
      photoFiles.add(
        await MultipartFile.fromFile(image.path, filename: image.name),
      );
    }
    FormData formData = FormData.fromMap({
      "title": title,
      "description": description,
      "total_area": totalArea,
      "price_per_day": pricePerDay,
      "price_per_month": pricePerMonth,
      "state": state,
      "city": city,
      "street": street,
      "building_number": buildingNumber,
      "level": level,
      "photos[]": photoFiles,
    });
    return await dio.post(
      "http://127.0.0.1:8000/api/apartments/store",
      data: formData,
      options: Options(headers: {"Authorization": "Bearer $loggedToken"}),
    );
  }
}
