import 'package:airbnb_v1/controllers/navbar_controller.dart';
import 'package:airbnb_v1/views/explore_screen.dart';
import 'package:airbnb_v1/views/history_screen.dart';
import 'package:airbnb_v1/views/host/listing_screen.dart';
import 'package:airbnb_v1/views/host/today_screen.dart';
import 'package:airbnb_v1/views/profile_screen.dart';
import 'package:airbnb_v1/views/wishlist_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class UserMainScreen extends StatelessWidget {
  const UserMainScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final navController = Get.put(NavbarController());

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
          items: [
            BottomNavigationBarItem(
              icon: Icon(Icons.search),
              label: 'Explore'.tr,
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.favorite_border),
              activeIcon: Icon(Icons.favorite),
              label: 'Wishlist'.tr,
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.history_outlined),
              activeIcon: Icon(Icons.history),
              label: 'History'.tr,
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.person_outline),
              activeIcon: Icon(Icons.person),
              label: 'Profile'.tr,
            ),
          ],
        ),
      ),
    );
  }
}
class HostMainScreen extends StatelessWidget {
  const HostMainScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final navController = Get.find<HostNavbarController>();
    final List<Widget> screens = [
      TodayScreen(),
      ListingScreen(),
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
          items: [


            BottomNavigationBarItem(
              icon: Icon(Icons.book_outlined),
              activeIcon: Icon(Icons.book),
              label: "Requests".tr
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.add),

              label: ""
            ),

            BottomNavigationBarItem(
              icon: Icon(Icons.person_outline),
              activeIcon: Icon(Icons.person),
              label: 'Profile'.tr,
            ),
          ],
        ),
      ),
    );
  }
}
