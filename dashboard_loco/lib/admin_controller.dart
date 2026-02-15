import 'package:dashboard_loco/login_controller.dart';
import 'package:dio/dio.dart';
import 'package:get/get.dart';

class AdminController extends GetxController {
  final Dio dio = Dio(
    BaseOptions(
      baseUrl: 'http://127.0.0.1:8000',
      headers: {
        'Accept': 'application/json',
        'Content-Type': 'application/json',
        // 'Authorization': 'Bearer YOUR_ADMIN_TOKEN',
      },
    ),
  );

  Future<void> validateUser({
   required int id
  }) async {
    try {
      final response = await dio.post(
        'http://127.0.0.1:8000/api/admin/Users/$id/conditions/',
        data: {
           "is_approved": true,
           "target_id": id,
          "action": "validate",
          "reason": "test reason"
        },
        options: Options(headers: {"Authorization": "Bearer $loggedToken"})
      );

      Get.snackbar('Success', 'User validated');
      print(response.data);
    } on DioException catch (e) {
      Get.snackbar('Error', e.response?.data.toString() ?? 'Unknown error');
    }
  } 

  Future<void> validateApartment({
   required int id
  }) async {
    try {
      final response = await dio.post(
        'http://127.0.0.1:8000/api/admin/apartments/$id/conditions/',
        data: {
           "is_available": true,
           "target_id": id,
          "action": "validate",
          "reason": "test reason"
        },
        options: Options(headers: {"Authorization": "Bearer $loggedToken"})
      );

      Get.snackbar('Success', 'User validated');
      print(response.data);
    } on DioException catch (e) {
      Get.snackbar('Error', e.response?.data.toString() ?? 'Unknown error');
    }
  }
}
