import 'package:airbnb_v1/views/explore_screen.dart';
import 'package:airbnb_v1/views/messages_screen.dart';
import 'package:airbnb_v1/views/profile_screen.dart';
import 'package:airbnb_v1/views/wishlist_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class NavbarController extends GetxController {
  final RxInt currentIndex = 0.obs;

  final List<Widget> screens = [
    ExploreScreen(),
    WishlistScreen(),
    const MessagesScreen(),
    ProfileScreen(),
  ];

  void changeIndex(int index) {
    currentIndex.value = index;
  }
}
class HostNavbarController extends GetxController {
  final RxInt currentIndex = 0.obs;

  final List<Widget> screens = [
    ExploreScreen(),
    WishlistScreen(),
    ProfileScreen(),
  ];

  void changeIndex(int index) {
    currentIndex.value = index;
  }
}
