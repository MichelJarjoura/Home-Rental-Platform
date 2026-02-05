import 'dart:io';
import 'package:airbnb_v1/models/new_appartment_model.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';

import '../APIs/appartments_api.dart';
 // You need to create this

class NewApartmentController extends GetxController {
  // Text controllers
  final titleController = TextEditingController();
  final descriptionController = TextEditingController();
  final totalAreaController = TextEditingController();
  final pricePerDayController = TextEditingController();
  final pricePerMonthController = TextEditingController();
  final stateController = TextEditingController();
  final cityController = TextEditingController();
  final streetController = TextEditingController();
  final buildingNumberController = TextEditingController();
  final levelController = TextEditingController();

  // Image picker
  final ImagePicker _picker = ImagePicker();
  var images = <XFile>[].obs;

  // Loading state
  var isLoading = false.obs;

  // API service
  final ApartmentApiService apiService = ApartmentApiService();

  // Pick multiple images
  Future<void> pickImages() async {
    final picked = await _picker.pickMultiImage();
    if (picked != null) {
      images.value = picked;
      for (var img in images) {
        print("Name: ${img.name}");
        print("Path: ${img.path}");
        print("-------------");
      }
    }
  }

  // Remove an image
  void removeImage(int index) {
    images.removeAt(index);
  }

  // Submit apartment
  Future<void> submitApartment() async {
    // Validation
    if (titleController.text.isEmpty ||
        descriptionController.text.isEmpty ||
        totalAreaController.text.isEmpty ||
        pricePerDayController.text.isEmpty ||
        pricePerMonthController.text.isEmpty ||
        stateController.text.isEmpty ||
        cityController.text.isEmpty ||
        streetController.text.isEmpty ||
        buildingNumberController.text.isEmpty ||
        levelController.text.isEmpty) {
      Get.snackbar("Error", "All fields are required");
      return;
    }

    if (images.isEmpty) {
      Get.snackbar("Error", "Please select at least one image");
      return;
    }

    isLoading.value = true;

    try {
      NewAppartmentModel apartment = NewAppartmentModel(
          title: titleController.text,
          description: descriptionController.text,
          totalArea:totalAreaController.text,
          pricePerDay: pricePerDayController.text,
          pricePerMonth: pricePerMonthController.text,
          state: stateController.text,
          city: cityController.text,
          street: streetController.text,
          buildingNumber: buildingNumberController.text,
          level: levelController.text
      );

      final response = await apiService.createApartment(
        title: apartment.title,
        description: apartment.description,
        totalArea: apartment.totalArea,
        pricePerDay: apartment.pricePerDay,
        pricePerMonth: apartment.pricePerMonth,
        state: apartment.state,
        city: apartment.city,
        street: apartment.street,
        buildingNumber: apartment.buildingNumber,
        level: apartment.level,
        images: images,
      );

      if (response.statusCode == 201) {
        Get.snackbar("Success", "Apartment created successfully");
      } else {
        print(response.statusCode);
        Get.snackbar("Error", "Failed to create apartment");
      }
    } catch (e) {
      Get.snackbar("Error", e.toString());
    } finally {
      isLoading.value = false;
    }
  }

 // @override
  // void onClose() {
  //   titleController.dispose();
  //   descriptionController.dispose();
  //   totalAreaController.dispose();
  //   pricePerDayController.dispose();
  //   pricePerMonthController.dispose();
  //   stateController.dispose();
  //   cityController.dispose();
  //   streetController.dispose();
  //   buildingNumberController.dispose();
  //   levelController.dispose();
  //   super.onClose();
  // }
}
