import 'package:airbnb_v1/routes/app_routes.dart';
import 'package:airbnb_v1/views/explore_screen.dart';
import 'package:airbnb_v1/views/messages_screen.dart';
import 'package:airbnb_v1/views/profile_screen.dart';
import 'package:airbnb_v1/views/wishlist_screen.dart';
import 'package:get/get_navigation/src/routes/get_route.dart';

class AppPages {
  static final pages = [
    //GetPage(name: Routes.explore, page: () => ExploreScreen()),
    //GetPage(name: Routes.wishlist, page: () => WishlistScreen()),
    GetPage(name: Routes.messages, page: () => MessagesScreen()),
    GetPage(name: Routes.profile, page: () => ProfileScreen()),
  ];
}
