import 'package:airbnb_v1/APIs/login_api.dart';
import 'package:airbnb_v1/controllers/booking_controller.dart';
import 'package:airbnb_v1/controllers/filter_controller.dart';
import 'package:airbnb_v1/controllers/navbar_controller.dart';
import 'package:airbnb_v1/controllers/property_controller';
import 'package:airbnb_v1/controllers/wishlist_controller.dart';
import 'package:airbnb_v1/main.dart';
import 'package:airbnb_v1/views/main_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/route_manager.dart';
import 'package:get/state_manager.dart';


class LoginController extends GetxController{
  final phoneController = TextEditingController();
  final passwordController = TextEditingController();
  var isLoading=false.obs;
  final LoginApi api=LoginApi();
  void login()async{
    if(phoneController.text.isEmpty||passwordController.text.isEmpty){
      Get.snackbar("Error", "All field are required");
      return;
    }
    isLoading.value=true;
    try{
      final response = await api.loginUser(phone: phoneController.text, password: passwordController.text);
       print(response);
      if (response.statusCode == 200) {
        Get.snackbar("Welcome", "Login Successful");
        Get.put(WishlistController());
        Get.put(NavbarController());
        Get.put(FilterController());
        Get.put(PropertyController());
        Get.put(BookingController());
        try{Get.off(()=>MainScreen());}catch(e){
          print(e.toString());
        }
      
      } else {
        Get.snackbar("Error", "Registration failed");
      }
    }
    catch (e) {
      Get.snackbar("Error", e.toString());
    } finally {
      isLoading.value = false;
    }
  }
}