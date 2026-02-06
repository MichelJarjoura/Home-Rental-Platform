import 'package:airbnb_v1/views/profile_screen.dart';
import 'package:dio/dio.dart';
import 'package:get/get.dart';
import '../APIs/favourite_api.dart';

class WishlistController extends GetxController {
  /// reactive wishlist ids
  final RxList<int> wishlist = <int>[].obs;

  /// loading state
  final RxBool isLoading = false.obs;

  /// api service
  final FavouriteApi apiService = FavouriteApi();

  /// your base URL (CHANGE IP if using real device)
  final Dio dio = Dio(
    BaseOptions(
      baseUrl: "http://10.0.2.2:8000/api",
      connectTimeout: Duration(seconds: 10),
      receiveTimeout: Duration(seconds: 10),
      headers: {"Accept": "application/json"},
      validateStatus: (status) => true,
    ),
  );

  /// called automatically when controller starts
  @override
  Future<void> onInit() async {
    super.onInit();
    await loadWishlist();
  }

  /// load wishlist from backend
  Future<void> loadWishlist() async {
    try {
      isLoading.value = true;

      final response = await dio.get(
        "/favorites/list",
        options: Options(headers: {"Authorization": "Bearer $loggedToken"}),
      );

      if (response.statusCode == 200) {
        wishlist.assignAll(List<int>.from(response.data));
        print("Wishlist loaded: $wishlist");
      } else {
        print("Error loading wishlist: ${response.data}");
      }
    } catch (e) {
      print("Wishlist error: $e");
    } finally {
      isLoading.value = false;
    }
  }

  /// toggle wishlist state
  Future<void> toggleWishlist(int id) async {
    if (wishlist.contains(id)) {
      wishlist.remove(id);
      await removeFromWishlist(id);
    } else {
      wishlist.add(id);
      await addToWishlist(id);
    }
  }

  /// add favourite
  Future<void> addToWishlist(int id) async {
    try {
      final response = await apiService.addToFavourite(id: id);

      if (response.statusCode == 201) {
        Get.snackbar("Success", "Added to wishlist");
      } else {
        print("Add failed: ${response.data}");
      }
    } catch (e) {
      print("Add error: $e");
    }
  }

  /// remove favourite
  Future<void> removeFromWishlist(int id) async {
    try {
      final response = await apiService.removeFromFavourite(id: id);

      if (response.statusCode == 200) {
        Get.snackbar("Success", "Removed from wishlist");
      } else {
        print("Remove failed: ${response.data}");
      }
    } catch (e) {
      print("Remove error: $e");
    }
  }

  /// helper function
  bool isWishlisted(int id) {
    return wishlist.contains(id);
  }
}
