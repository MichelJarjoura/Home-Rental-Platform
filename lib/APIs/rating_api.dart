import 'package:airbnb_v1/views/profile_screen.dart';
import 'package:dio/dio.dart';

Future<double> fetchAverageRating(int apartmentId) async {
  final dio = Dio();

  final response = await dio.post(
    'http://127.0.0.1:8000/api/rating/averageRating/$apartmentId',
    options: Options(
      headers: {
        'Authorization': 'Bearer $loggedToken',
        'Accept': 'application/json',
      },
    ),
  );

  return (response.data['data']['average_rating'] as num).toDouble();
}

class RatingApi {
  final Dio dio = Dio(
    BaseOptions(
      baseUrl: 'https://yourdomain.com/api',
      headers: {'Accept': 'application/json'},
      followRedirects: false,
      validateStatus: (status) => true,
    ),
  );
  Future<Response> submitRating({
    required String rating,
    required String id
})async{
    FormData formData=FormData.fromMap(
        {"apartment_id": id,
        "rating":rating}
            
    );
    return await dio.post("http://127.0.0.1:8000/api/rating/add",data: formData, options: Options(headers: {"Authorization": "Bearer $loggedToken"}),);
  }
}