import 'package:airbnb_v1/controllers/propertydetails_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../models/property.dart';
import '../controllers/wishlist_controller.dart';

class PropertydetailScreen extends StatelessWidget {
  final Property property;

  PropertydetailScreen({super.key, required this.property});

  final propDetailcontroller = Get.find<PropertyDetailController>();

  final wishlistController = Get.find<WishlistController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: [
          SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                /// IMAGE
                Stack(
                  children: [
                    Image.network(
                      property.image,
                      height: 300,
                      width: double.infinity,
                      fit: BoxFit.cover,
                    ),

                    /// BACK BUTTON
                    Positioned(
                      top: 40,
                      left: 16,
                      child: _circleButton(
                        icon: Icons.arrow_back,
                        onTap: () => Get.back(),
                      ),
                    ),

                    /// WISHLIST
                    Positioned(
                      top: 40,
                      right: 16,
                      child: Obx(() {
                        final isWishlisted = wishlistController.wishlist
                            .contains(property.id);
                        return _circleButton(
                          icon: isWishlisted
                              ? Icons.favorite
                              : Icons.favorite_border,
                          color: isWishlisted ? Colors.red : Colors.black,
                          onTap: () =>
                              wishlistController.toggleWishlist(property.id),
                        );
                      }),
                    ),
                  ],
                ),

                /// DETAILS
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      /// TITLE
                      Text(
                        propDetailcontroller.title,
                        style: const TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      const SizedBox(height: 8),

                      /// LOCATION + RATING
                      Row(
                        children: [
                          Text(
                            propDetailcontroller.location,
                            style: TextStyle(
                              color: Colors.grey.shade600,
                              fontSize: 14,
                            ),
                          ),
                          const Spacer(),
                          const Icon(Icons.star, size: 16),
                          const SizedBox(width: 4),
                          Text(property.rating.toString()),
                        ],
                      ),

                      const SizedBox(height: 16),
                      const Divider(),

                      /// PRICE
                      Row(
                        children: [
                          Text(
                            '\$${propDetailcontroller.price}',
                            style: const TextStyle(
                              fontSize: 22,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const Text(' / night'),
                        ],
                      ),

                      const SizedBox(height: 24),

                      /// DESCRIPTION
                      const Text(
                        'About this place',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                        ),
                      ),

                      const SizedBox(height: 8),

                      Text(
                        // property description
                        'A beautiful place to stay with great amenities and a comfortable atmosphere.',
                        style: TextStyle(
                          fontSize: 14,
                          color: Colors.grey.shade700,
                          height: 1.5,
                        ),
                      ),

                      const SizedBox(height: 80),
                    ],
                  ),
                ),
              ],
            ),
          ),

          /// BOOK BUTTON
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                //color: Colors.white,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.05),
                    blurRadius: 10,
                  ),
                ],
              ),
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFE11D48),
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                onPressed: () {},
                child: const Text(
                  'Book now',
                  style: TextStyle(fontSize: 16, color: Colors.white70),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _circleButton({
    required IconData icon,
    required VoidCallback onTap,
    Color color = Colors.black,
  }) {
    return Material(
      color: Colors.white,
      shape: const CircleBorder(),
      elevation: 4,
      child: InkWell(
        customBorder: const CircleBorder(),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(10),
          child: Icon(icon, color: color),
        ),
      ),
    );
  }
}
