import 'package:airbnb_v1/controllers/booking_controller.dart';
import 'package:airbnb_v1/controllers/propertydetails_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../models/property.dart';
import '../controllers/wishlist_controller.dart';

class PropertydetailScreen extends StatelessWidget {
  final Property property;

  PropertydetailScreen({super.key, required this.property});

  final bookingController = Get.find<BookingController>();
  final propDetailcontroller = Get.find<PropertyDetailController>();
  final wishlistController = Get.find<WishlistController>();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      body: SafeArea(
        child: Stack(
          children: [
            SingleChildScrollView(
              padding: const EdgeInsets.only(bottom: 140),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  /// IMAGE SLIDER
                  SizedBox(
                    height: 320,
                    child: Stack(
                      children: [
                        PageView.builder(
                          physics: const BouncingScrollPhysics(
                            parent: PageScrollPhysics(),
                          ),
                          itemCount: property.images.length,
                          onPageChanged: propDetailcontroller.onImageChanged,
                          itemBuilder: (context, index) {
                            return Image.asset(
                              property.images[index],
                              width: double.infinity,
                              fit: BoxFit.cover,
                            );
                          },
                        ),

                        /// BACK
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
                              onTap: () => wishlistController.toggleWishlist(
                                property.id,
                              ),
                            );
                          }),
                        ),

                        /// DOTS
                        Positioned(
                          bottom: 12,
                          left: 0,
                          right: 0,
                          child: Obx(() {
                            return Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: List.generate(
                                property.images.length,
                                (index) => Container(
                                  margin: const EdgeInsets.symmetric(
                                    horizontal: 4,
                                  ),
                                  width:
                                      propDetailcontroller.currentImage.value ==
                                          index
                                      ? 10
                                      : 6,
                                  height: 6,
                                  decoration: BoxDecoration(
                                    color:
                                        propDetailcontroller
                                                .currentImage
                                                .value ==
                                            index
                                        ? Colors.white
                                        : Colors.white54,
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                ),
                              ),
                            );
                          }),
                        ),
                      ],
                    ),
                  ),

                  /// CONTENT
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SizedBox(height: 16),
                        _TitleSection(property),
                        const Divider(height: 32),
                        _PriceSection(property),
                        const Divider(height: 32),
                        _DescriptionSection(),
                        const Divider(height: 32),
                        _BookingSection(
                          property: property,
                          bookingController: bookingController,
                          context: context,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            /// BOTTOM BAR
            Positioned(
              bottom: 0,
              left: 0,
              right: 0,
              child: Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: theme.cardColor,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.08),
                      blurRadius: 12,
                    ),
                  ],
                ),
                child: Obx(() {
                  return ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFFE11D48),
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),
                    onPressed: bookingController.canBook
                        ? () {
                            bookingController.confirmBooking(property);

                            Get.snackbar(
                              'Reserved',
                              'Your stay has been reserved successfully',
                              snackPosition: SnackPosition.BOTTOM,
                            );
                          }
                        : null,
                    child: const Text(
                      'Reserve',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: Colors.white,
                      ),
                    ),
                  );
                }),
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// ---------- UI HELPERS ----------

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

/// ---------- SECTIONS ----------

Widget _TitleSection(Property property) {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(
        property.title,
        style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
      ),
      const SizedBox(height: 8),
      Row(
        children: [
          const Icon(Icons.star, size: 16),
          const SizedBox(width: 4),
          Text(property.rating.toString()),
          const SizedBox(width: 12),
          Text(
            property.location,
            style: TextStyle(color: Colors.grey.shade600),
          ),
        ],
      ),
    ],
  );
}

Widget _PriceSection(Property property) {
  return Row(
    children: [
      Text(
        '\$${property.price}',
        style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
      ),
      const Text(' night'),
    ],
  );
}

Widget _DescriptionSection() {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: const [
      Text(
        'About this place',
        style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
      ),
      SizedBox(height: 8),
      Text(
        'A beautiful place to stay with great amenities and a comfortable atmosphere.',
        style: TextStyle(height: 1.5),
      ),
    ],
  );
}

Widget _BookingSection({
  required Property property,
  required BookingController bookingController,
  required BuildContext context,
}) {
  return Container(
    padding: const EdgeInsets.all(16),
    decoration: BoxDecoration(
      border: Border.all(color: Colors.grey.shade300),
      borderRadius: BorderRadius.circular(16),
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Your trip',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
        ),
        const SizedBox(height: 12),
        InkWell(
          onTap: () async {
            final range = await showDateRangePicker(
              context: context,
              firstDate: DateTime.now(),
              lastDate: DateTime.now().add(const Duration(days: 365)),
            );
            if (range != null) {
              bookingController.setDates(range.start, range.end);
            }
          },
          child: Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              border: Border.all(color: Colors.grey.shade300),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Obx(() {
              final inDate = bookingController.checkIn.value;
              final outDate = bookingController.checkOut.value;
              return Text(
                inDate == null
                    ? 'Add dates'
                    : '${inDate.toLocal().toString().split(' ')[0]} → '
                          '${outDate!.toLocal().toString().split(' ')[0]}',
              );
            }),
          ),
        ),
        const SizedBox(height: 12),
        Obx(() {
          if (!bookingController.canBook) return const SizedBox();
          return Text(
            '${bookingController.nights} nights · '
            'Total \$${bookingController.totalPrice(property.price)}',
            style: const TextStyle(fontWeight: FontWeight.w600),
          );
        }),
      ],
    ),
  );
}
