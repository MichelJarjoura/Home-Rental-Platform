import 'dart:convert';



import 'package:dashboard_loco/appartment_controller.dart';
import 'package:dashboard_loco/auth_controler.dart';
import 'package:dashboard_loco/login_api.dart';
import 'package:dashboard_loco/main.dart';
import 'package:dashboard_loco/user_controller.dart';
import 'package:dashboard_loco/user_model.dart';
import 'package:flutter/material.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/route_manager.dart';
import 'package:get/state_manager.dart';

String ?loggedToken;
UserModel ?loggedUser;
class LoginController extends GetxController{
  final phoneController = TextEditingController();
  final passwordController = TextEditingController();


  var isLoading=false.obs;
  final LoginApi api=LoginApi();
  void login()async{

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
          Get.put(ApartmentController());
          Get.put(UserController());
          print(loggedToken);
          if(user.role!="admin"){
            Get.snackbar("failed", "you are not admin");
            isLoading.value=false;
            return;

          }
          Get.snackbar("Welcome", "Login Successful");
            

          try{
            Get.off(()=>DashboardScreen());}catch(e){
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