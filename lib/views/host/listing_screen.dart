import 'package:airbnb_v1/controllers/add_appartment_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/get_utils/src/extensions/internacionalization.dart';

class ListingScreen extends StatelessWidget {
  const ListingScreen({super.key});

  Widget input(String label,TextEditingController controller) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: TextField(
        controller: controller,
        decoration: InputDecoration(
          labelText: label,

          border: const OutlineInputBorder(),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    NewApartmentController controller=Get.put(NewApartmentController());
    return Scaffold(
      appBar: AppBar(
        title:  Text("Add Apartment".tr),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [

            input("Title".tr,controller.titleController),
            input("Description".tr,controller.descriptionController),
            input("Total Area".tr,controller.totalAreaController),
            input("Price Per Day".tr,controller.pricePerDayController),
            input("Price Per Month".tr,controller.pricePerMonthController),
            input("State".tr,controller.stateController),
            input("City".tr,controller.cityController),
            input("Street".tr,controller.streetController),
            input("Building Number".tr,controller.buildingNumberController),
            input("Level".tr,controller.levelController),

            const SizedBox(height: 16),

            // Pick Images Button
            ElevatedButton.icon(
              onPressed: ()async {
                await controller.pickImages();
              },
              icon: const Icon(Icons.photo),
              label:  Text("Pick Images".tr),
            ),

            const SizedBox(height: 12),

            // Image Preview Placeholder

            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: () {
               controller.submitApartment();
              },
              child:  Text("Submit Apartment".tr),
            ),

          ],
        ),
      ),
    );
  }
}
