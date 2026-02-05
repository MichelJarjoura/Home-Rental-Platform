 import 'package:airbnb_v1/controllers/filter_controller.dart';
import 'package:airbnb_v1/models/appartment_model.dart';
import 'package:airbnb_v1/models/property.dart';
  import 'package:get/get.dart';
 import 'package:dio/dio.dart' hide FormData;

import '../APIs/rating_api.dart';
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

       final response = await _dio.get("$baseUrl/api/apartments/index");
       final List data = response.data['data'];

       final list = data.map((e) => Apartment.fromJson(e)).toList();

       allApartments.clear();
       allApartments = list;
       propertiesss.clear();
       for(Apartment a in allApartments){
         makePropertyFromApartment(a);
       }
       for(Property p in propertiesss){
         p.rating=await fetchAverageRating(p.id);
       }
      print(propertiesss[0].images[0]);
       apartments.assignAll(list);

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
   Future<void> makePropertyFromApartment(Apartment apartment) async {
     List<String> images=[];
     for(String s in apartment.imagePaths){
       images.add(imageUrl(s));
     }
     Property property=new Property(id: apartment.id, title: apartment.title, location: apartment.state, price: apartment.pricePerMonth, rating: 1, guests: 1, description: apartment.description, images: images);
     property.fetchBookings();
     propertiesss.add(property);

   }

 }

