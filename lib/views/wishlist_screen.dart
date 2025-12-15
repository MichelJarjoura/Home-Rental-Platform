import 'package:flutter/material.dart';
import '../models/property.dart';
import '../widgets/property_card.dart';

class WishlistScreen extends StatelessWidget {
  final List<int> wishlist;
  final Function(int) onToggleWishlist;

  const WishlistScreen({
    super.key,
    required this.wishlist,
    required this.onToggleWishlist,
  });

  @override
  Widget build(BuildContext context) {
    final wishlistedProperties = properties
        .where((property) => wishlist.contains(property.id))
        .toList();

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
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
            // Content
            Expanded(
              child: wishlistedProperties.isEmpty
                  ? Center(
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
                              style: TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.w600,
                              ),
                              textAlign: TextAlign.center,
                            ),
                            const SizedBox(height: 8),
                            Text(
                              'Start exploring and save your favorite places to stay',
                              style: TextStyle(
                                fontSize: 15,
                                color: Colors.grey.shade600,
                              ),
                              textAlign: TextAlign.center,
                            ),
                          ],
                        ),
                      ),
                    )
                  : ListView.builder(
                      padding: const EdgeInsets.all(16),
                      itemCount: wishlistedProperties.length,
                      itemBuilder: (context, index) {
                        final property = wishlistedProperties[index];
                        return Padding(
                          padding: const EdgeInsets.only(bottom: 24),
                          child: PropertyCard(
                            property: property,
                            isWishlisted: true,
                            onToggleWishlist: onToggleWishlist,
                          ),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
