import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/wishlist_controller.dart';
import '../controllers/property_controller.dart';
import '../models/property.dart';
import '../widgets/property_card.dart';

class WishlistScreen extends StatelessWidget {
  const WishlistScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final WishlistController wishlistController =
        Get.find<WishlistController>();
    final PropertyController propertyController =
        Get.find<PropertyController>();

    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      body: SafeArea(
        child: Column(
          children: [
            /// Header
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              child: const Text(
                "Wishlist",
                style: TextStyle(fontSize: 28, fontWeight: FontWeight.w700),
              ),
            ),

            /// Content
            Expanded(
              child: Obx(() {
                /// USE REACTIVE allProperties (NOT propertiesss)
                final List<Property> wishlistedProperties = propertyController
                    .allProperties
                    .where(
                      (property) =>
                          wishlistController.wishlist.contains(property.id),
                    )
                    .toList();

                /// Empty state
                if (wishlistedProperties.isEmpty) {
                  return const EmptyWishlist();
                }

                /// List
                return ListView.builder(
                  padding: const EdgeInsets.all(16),
                  itemCount: wishlistedProperties.length,
                  itemBuilder: (context, index) {
                    final property = wishlistedProperties[index];

                    return Padding(
                      padding: const EdgeInsets.only(bottom: 24),
                      child: PropertyCard(property: property),
                    );
                  },
                );
              }),
            ),
          ],
        ),
      ),
    );
  }
}

class EmptyWishlist extends StatelessWidget {
  const EmptyWishlist({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: const [
          Icon(Icons.favorite_border, size: 60, color: Colors.grey),

          SizedBox(height: 16),

          Text(
            "No wishlist yet",
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),

          SizedBox(height: 8),

          Text(
            "Add properties to wishlist",
            style: TextStyle(color: Colors.grey),
          ),
        ],
      ),
    );
  }
}
