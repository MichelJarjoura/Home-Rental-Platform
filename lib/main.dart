import 'package:airbnb_v1/controllers/booking_controller.dart';
import 'package:airbnb_v1/controllers/filter_controller.dart';
import 'package:airbnb_v1/controllers/navbar_controller.dart';
import 'package:airbnb_v1/controllers/property_controller';
import 'package:airbnb_v1/controllers/wishlist_controller.dart';
import 'package:airbnb_v1/views/auth/auth_screen.dart';
import 'package:airbnb_v1/views/main_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';


void main() {
  Get.put(WishlistController());
  Get.put(NavbarController());
  Get.put(FilterController());
  Get.put(PropertyController());
  Get.put(BookingController());
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'AirBnB',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFFE11D48),
          primary: const Color(0xFFE11D48),
        ),
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xFFF9FAFB),
        fontFamily: 'System',
      ),
      debugShowCheckedModeBanner: false,
      home: AuthScreen(),
    );
  }
}
