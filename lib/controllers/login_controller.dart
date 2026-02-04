import 'dart:convert';

import 'package:airbnb_v1/APIs/login_api.dart';
import 'package:airbnb_v1/controllers/appartment_controller.dart';
import 'package:airbnb_v1/controllers/booking_controller.dart';
import 'package:airbnb_v1/controllers/filter_controller.dart';
import 'package:airbnb_v1/controllers/navbar_controller.dart';
import 'package:airbnb_v1/controllers/property_controller';
import 'package:airbnb_v1/controllers/theme_controller.dart';
import 'package:airbnb_v1/controllers/user_controller.dart';
import 'package:airbnb_v1/controllers/wishlist_controller.dart';
import 'package:airbnb_v1/models/user_model.dart';
import 'package:airbnb_v1/views/main_screen.dart';
import 'package:airbnb_v1/views/profile_screen.dart';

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
    Get.put(ApartmentController());

    // ApartmentController apartmentController=Get.find();
    if(phoneController.text.isEmpty||passwordController.text.isEmpty){
      Get.snackbar("Error", "All field are required");
      return;
    }
    isLoading.value=true;
    try{
      final response = await api.loginUser(phone: phoneController.text, password: passwordController.text);
      // print(response);


      // Map<String ,dynamic> login_token = responseData['token'];
      try{

       // Map<String ,dynamic> user = responseData["user"
        if (response.statusCode == 200) {

          Map<String ,dynamic> responseData = jsonDecode(response.toString());
          UserModel user =UserModel.fromJson(responseData["user"]);
          String login_token = responseData["token"];
          String baseUrl = 'http://127.0.0.1:8000/storage/personal_photos/';
          if(user.personalPhoto!=' '){
            user.personalPhoto = baseUrl + user.personalPhoto;
          }
          print(user.isApproved);
          print( user.firstName);
          print( user.personalPhoto);
          loggedUser=user;
          loggedToken=login_token;
          print(loggedToken);
          if(!user.isApproved){
            Get.snackbar("failed", "your account is not approved yet");
            isLoading.value=false;
            return;

          }
          Get.snackbar("Welcome", "Login Successful");
            Get.put(WishlistController());
            Get.put(FilterController());
            Get.put(PropertyController());
            BookingController b=Get.put(BookingController());
            b.fetchBookings();
            Get.put(ThemeController());

          try{
            Get.off(()=>UserMainScreen());}catch(e){
            print(1);

            print(e);
          }

        } else {
          Get.snackbar("Error", "Registration failed");
          return;
        }
      }
      catch (e) {
        Get.snackbar("Error", e.toString());
      } finally {
        isLoading.value = false;
      }
      }catch(e){print("failedfailed");}

  }
}