import 'dart:core';

import 'package:airbnb_v1/APIs/favourite_api.dart';
import 'package:airbnb_v1/views/profile_screen.dart';
import 'package:dio/dio.dart';
import 'package:get/get.dart' hide Response;

class WishlistController extends GetxController {
  final RxList<int> wishlist = <int>[].obs;
  @override
  Future<void> onInit() async {
    // TODO: implement onInit
    super.onInit();
    List l=await fetchFavoriteIds();
    print(l);
    for(int i in l){
      wishlist.add(i);
    }
  }
  var isLoading = false.obs;
  final FavouriteApi apiService = FavouriteApi();
  void toggleWishlist(int id) {
    if (wishlist.contains(id)) {
      wishlist.remove(id);
      deleteFavourite(id);
    } else {
      wishlist.add(id);
      submitFavourite(id);
    }
  }

  Future<void> submitFavourite(int id)async{
    isLoading.value=true;
    try{
      final response =await apiService.addToFavourite(id: id);
      if(response.statusCode==201){
        Get.snackbar("Success", "added to wishlist");
      }
      else{
        print(response.statusCode);
        print(response);
      }
    }catch(e){
      Get.snackbar("Error", e.toString());
    }
    finally{
      isLoading.value=false;
    }
  }
  Future<void> deleteFavourite(int id)async{
    isLoading.value=true;
    try{
      final response =await apiService.removeFromFavourite(id: id);
      if(response.statusCode==200){
        print(response);
        Get.snackbar("Success", "removed from wishlist");
      }
      else{
        print(response.statusCode);
        print(response);
      }
    }catch(e){
      Get.snackbar("Error", e.toString());
    }
    finally{
      isLoading.value=false;
    }
  }

  Future<List<int>> fetchFavoriteIds() async {
    final dio = Dio(
      BaseOptions(
        baseUrl: 'https://yourdomain.com/api',
        headers: {'Accept': 'application/json'},
        followRedirects: false,
        validateStatus: (status) => true,
      ),
    );

    try {
      final response = await dio.get(
        "http://127.0.0.1:8000/api/favorites/list",
        options: Options(
          headers: {

            "Authorization": "Bearer $loggedToken",
            'Accept': 'application/json',
          },
        ),
      );

      if (response.statusCode == 200) {
        // response.data is already a List because of Dio's auto-parsing
        return List<int>.from(response.data);
      } else {
        print("Sending Token: ---$loggedToken---"); // The dashes help see if there are leading/trailing spaces
        print('Dio Error: ${response?.data}');
        return [];
      }
    } on DioException catch (e) {
      print("Sending Token: ---$loggedToken---");
      print('Dio Error: ${e.response?.data?? e.message}');
      return [];
    }
  }
}
