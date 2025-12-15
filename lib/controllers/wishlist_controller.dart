import 'package:get/get.dart';

class WishlistController extends GetxController {
  final RxList<int> wishlist = <int>[].obs;

  void toggleWishlist(int id) {
    if (wishlist.contains(id)) {
      wishlist.remove(id);
    } else {
      wishlist.add(id);
    }
  }

  bool isWishlisted(int propertyId) {
    return wishlist.contains(propertyId);
  }
}
