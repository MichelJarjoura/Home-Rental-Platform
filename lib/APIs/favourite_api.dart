import 'package:dio/dio.dart';

import '../views/profile_screen.dart';

class FavouriteApi {
  final Dio dio = Dio(
    BaseOptions(
      baseUrl: 'https://yourdomain.com/api',
      headers: {'Accept': 'application/json'},
      followRedirects: false,
      validateStatus: (status) => true,
    ),
  );
  Future<Response> addToFavourite({required int id})async{
    FormData formData=FormData.fromMap({
      "apartment_id":id,
    });
    return await dio.post(
      "http://127.0.0.1:8000/api/favorites/add",
      data: formData,
      options: Options(headers: {"Authorization": "Bearer $loggedToken"}),
    );
  }
  Future<Response> removeFromFavourite({required int id})async{

    return await dio.delete(
      "http://127.0.0.1:8000/api/favorites/remove?apartment_id=$id",
      options: Options(headers: {"Authorization": "Bearer $loggedToken"}),
    );
  }
}