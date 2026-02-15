
import 'package:dashboard_loco/appartment_model.dart';
import 'package:dashboard_loco/login_controller.dart';
import 'package:dashboard_loco/main.dart';
  import 'package:get/get.dart';
 import 'package:dio/dio.dart';
 List<Apartment> allApartments = [];
 class ApartmentController extends GetxController {
   final Dio _dio = Dio();

   final RxList<Apartment> apartments = <Apartment>[].obs;
   final RxBool isLoading = false.obs;
   final RxString error = ''.obs;

   final String baseUrl = "http://127.0.0.1:8000";

   @override
   void onInit() {
     super.onInit();
     fetchApartments();
   }

   Future<void> fetchApartments() async {
     try {
       isLoading.value = true;
       error.value = '';

       final response = await _dio.get("$baseUrl/api/admin/apartments/all",options: Options(headers: {"Authorization": "Bearer $loggedToken"}));
       print(response.data);
       final List data = response.data['data'];
      print(List);
       final list = data.map((e) => Apartment.fromJson(e)).toList();

       allApartments.clear();
       allApartments = list;
       for(Apartment a in allApartments){
        for(int i=0;i<a.imagePaths.length;i++){
          String s=a.imagePaths[i];
          a.imagePaths[i]
          ="$baseUrl/storage/$s";
        }
       }
       print(allApartments[0].imagePaths[0]);
  
       apartmentss.assignAll(allApartments);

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
