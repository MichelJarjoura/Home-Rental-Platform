import 'package:airbnb_v1/controllers/booking_controller.dart';
import 'package:airbnb_v1/controllers/filter_controller.dart';
import 'package:airbnb_v1/controllers/navbar_controller.dart';
import 'package:airbnb_v1/controllers/property_controller';
import 'package:airbnb_v1/controllers/wishlist_controller.dart';
import 'package:airbnb_v1/views/history_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'views/explore_screen.dart';
import 'views/wishlist_screen.dart';
import 'views/profile_screen.dart';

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
      home: MainScreen(),
    );
  }
}

class MainScreen extends StatelessWidget {
  const MainScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final navController = Get.find<NavbarController>();

    final List<Widget> screens = [
      ExploreScreen(),
      WishlistScreen(),
      BookingHistoryScreen(),
      ProfileScreen(),
    ];

    return Obx(
      () => Scaffold(
        body: IndexedStack(
          index: navController.currentIndex.value,
          children: screens,
        ),
        bottomNavigationBar: BottomNavigationBar(
          currentIndex: navController.currentIndex.value,
          onTap: navController.changeIndex,
          type: BottomNavigationBarType.fixed,
          selectedItemColor: const Color(0xFFE11D48),
          unselectedItemColor: Colors.grey.shade600,
          items: const [
            BottomNavigationBarItem(icon: Icon(Icons.search), label: 'Explore'),
            BottomNavigationBarItem(
              icon: Icon(Icons.favorite_border),
              activeIcon: Icon(Icons.favorite),
              label: 'Wishlist',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.history_outlined),
              activeIcon: Icon(Icons.history),
              label: 'History',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.person_outline),
              activeIcon: Icon(Icons.person),
              label: 'Profile',
            ),
          ],
        ),
      ),
    );
  }
}
