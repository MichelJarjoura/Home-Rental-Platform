
import 'package:dashboard_loco/appartment_model.dart';
import 'package:dashboard_loco/login_controller.dart';
import 'package:dashboard_loco/main.dart';
import 'package:dashboard_loco/user_model.dart';
  import 'package:get/get.dart';
 import 'package:dio/dio.dart';
 List<UserModel> allusers = [];
 class UserController extends GetxController {
   final Dio _dio = Dio();

   final RxList<UserModel> users = <UserModel>[].obs;
   final RxBool isLoading = false.obs;
   final RxString error = ''.obs;

   final String baseUrl = "http://127.0.0.1:8000";

   @override
   void onInit() {
     super.onInit();
     fetchUsers();
   }

   Future<void> fetchUsers() async {
     try {
       isLoading.value = true;
       error.value = '';

       final response = await _dio.get("$baseUrl/api/admin/users/all",options: Options(headers: {"Authorization": "Bearer $loggedToken"}));
       print(response.data);
       final List data = response.data['data'];
      print(List);
       final list = data.map((e) => UserModel.fromJson(e)).toList();

       allusers.clear();
       allusers = list;
       for(UserModel a in allusers){
        a.personalPhoto = "$baseUrl/storage/personal_photos/${a.personalPhoto}";
       }
       print(allusers[0].personalPhoto);
  
       userss.assignAll(allusers);

     } catch (e) {
       error.value = "Failed to load apartments";
       print(e);
     } finally {
       isLoading.value = false;
     }
   }

   // Build full image URL
   String imageUrl(String path) {
     return "$baseUrl/storage/$path";
   }

   // Return the first (primary) image
   String? getMainImage(Apartment apartment) {
     if (apartment.imagePaths.isEmpty) return null;
     return imageUrl(apartment.imagePaths.first);
   }
  
 }
