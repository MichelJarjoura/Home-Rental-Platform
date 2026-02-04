import 'package:airbnb_v1/APIs/register_api.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import '../models/register_model.dart';

class RegisterController extends GetxController {
  final firstNameController = TextEditingController();
  final lastNameController = TextEditingController();
  final emailController = TextEditingController();
  final phoneController = TextEditingController();
  final dateController = TextEditingController();
  final passwordController = TextEditingController();
   final ImagePicker _personalpicker = ImagePicker();
   final ImagePicker _idpicker = ImagePicker();

  XFile? profileImage;
  XFile? idImage;

  var isLoading = false.obs;
  final RegisterApiService apiService = RegisterApiService();

  Future<void> pickProfileImage() async {
     profileImage = await _personalpicker.pickImage(source: ImageSource.gallery);
  }

  Future<void> pickIdImage() async {
   idImage = await _idpicker.pickImage(source: ImageSource.gallery);
    
  }
  Future<void> test () async {try{final response = await apiService.test();if (response.statusCode == 200) {
        Get.snackbar("Success", response.data.toString());
      } else {
        Get.snackbar("Error", "Registration failed");
      }
    } catch (e) {
      Get.snackbar("Error", e.toString());
    } finally {
      isLoading.value = false;
    }
  }

  void register() async {
    if (firstNameController.text.isEmpty ||
        lastNameController.text.isEmpty ||
        phoneController.text.isEmpty ||
        dateController.text.isEmpty ||
        passwordController.text.isEmpty) {
      Get.snackbar("Error", "All fields except email are required");
      return;
    }

    if (profileImage == null || idImage == null) {
      Get.snackbar("Error", "Both images are required");
      return;
    }

    isLoading.value = true;

    try {
      RegisterModel user = RegisterModel(
        firstName: firstNameController.text,
        lastName: lastNameController.text,
        email: emailController.text.isEmpty ? null : emailController.text,
        phone: phoneController.text,
        date: dateController.text,
        password: passwordController.text,
      );
      

      final response = await apiService.registerUser(
        firstName: user.firstName,
        lastName: user.lastName,
        email: user.email,
        phone: user.phone,
        date: user.date,
        password: user.password,
        profileImage: profileImage!,
        idImage: idImage!,
      );
      print(response.data);
      if (response.statusCode == 200) {
        Get.snackbar("Requested", "you can login when approved try after a short period");
        apiService.test();
      } else {
        Get.snackbar("Error", "Registration failed");
        apiService.test();
      }
    } catch (e) {
      Get.snackbar("Error", e.toString());
    } finally {
      isLoading.value = false;
    }
  }
}
