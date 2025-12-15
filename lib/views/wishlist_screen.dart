import 'package:airbnb_v1/controllers/wishlist_controller.dart';
import 'package:airbnb_v1/models/property.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../widgets/property_card.dart';

class WishlistScreen extends StatelessWidget {
  const WishlistScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final wishlistController = Get.find<WishlistController>();

    return Scaffold(
      backgroundColor: const Color(0xFFF9FAFB),
      body: SafeArea(
        child: Column(
          children: [
            // Header
            Container(
              color: Colors.white,
              padding: const EdgeInsets.all(16),
              width: double.infinity,
              child: const Text(
                'Wishlist',
                style: TextStyle(fontSize: 28, fontWeight: FontWeight.w700),
              ),
            ),
            // Content
            Expanded(
              child: Obx(() {
                final wishlistedProperties = properties
                    .where((p) => wishlistController.wishlist.contains(p.id))
                    .toList();

                if (wishlistedProperties.isEmpty) {
                  return _EmptyWishlist();
                }

                return ListView.builder(
                  padding: const EdgeInsets.all(16),
                  itemCount: wishlistController.wishlist.length,
                  itemBuilder: (context, index) {
                    final property = wishlistedProperties[index];
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 24),
                      child: PropertyCard(
                        property: property,
                        onToggleWishlist: wishlistController.toggleWishlist,
                      ),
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

class _EmptyWishlist extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 96,
              height: 96,
              decoration: BoxDecoration(
                color: Colors.grey.shade100,
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.favorite_border,
                size: 48,
                color: Colors.grey.shade400,
              ),
            ),
            const SizedBox(height: 16),
            const Text(
              'No wishlisted places yet',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 8),
            Text(
              'Start exploring and save your favorite places to stay',
              style: TextStyle(fontSize: 15, color: Colors.grey.shade600),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
