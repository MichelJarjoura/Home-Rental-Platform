import 'package:airbnb_v1/controllers/property_controller.dart';
import 'package:airbnb_v1/controllers/theme_controller.dart';
import 'package:get/get.dart';
import '../controllers/navbar_controller.dart';
import '../controllers/wishlist_controller.dart';
import '../controllers/filter_controller.dart';
import '../controllers/booking_controller.dart';

class MainBinding extends Bindings {
  @override
  void dependencies() {
    Get.put(NavbarController(), permanent: true);
    Get.put(ThemeController(), permanent: true);
    Get.put(WishlistController(), permanent: true);
    Get.lazyPut(() => FilterController(), fenix: true);
    Get.lazyPut(() => PropertyController(), fenix: true);
    Get.lazyPut(() => BookingController(), fenix: true);
  }
}
