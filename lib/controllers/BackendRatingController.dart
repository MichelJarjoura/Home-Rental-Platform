import 'package:airbnb_v1/APIs/rating_api.dart';
import 'package:get/get.dart';

class Backendratingcontroller extends GetxController{
  final RxBool isLoading = false.obs;
  RatingApi apiService=RatingApi();
Future<void> submitRating({required String rating,required String id})async{
  try{
    final response = await apiService.submitRating(id: id, rating: rating);
    if (response.statusCode == 200) {
      Get.snackbar("Success", "thanks for rating");
    }
    else {
      print(response.statusCode);
      print(response);
    }
  }
  catch(e){
  Get.snackbar("Error",e.toString());
  }
  finally{
  isLoading.value=false;
  }
}
}