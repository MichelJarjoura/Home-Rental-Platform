import 'package:airbnb_v1/APIs/rating_api.dart';
import 'package:airbnb_v1/controllers/BackendRatingController.dart';
import 'package:airbnb_v1/controllers/booking_controller.dart';
import 'package:airbnb_v1/controllers/propertydetails_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../models/property.dart';
import '../controllers/wishlist_controller.dart';
import '../widgets/booking_calendar.dart';

class PropertydetailScreen extends StatelessWidget {
  final Property property;

  PropertydetailScreen({super.key, required this.property});

  final bookingController = Get.find<BookingController>();
  final propDetailcontroller = Get.find<PropertyDetailController>();
  final wishlistController = Get.find<WishlistController>();
  final RatingController controller = Get.put(RatingController());

  @override
  Widget build(BuildContext context) {
    int userRating=0;
    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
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
                          return Image.network(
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
                            onTap: () =>
                                wishlistController.toggleWishlist(property.id),
                          );
                        }),
                      ),Positioned(
                        top: 40,
                        right: 90,
                        child: Obx(() => Row(
                          mainAxisSize: MainAxisSize.min,
                          children: List.generate(5, (index) {
                            return GestureDetector(
                              onTap: () => controller.updateRating(index + 1),
                              child: Icon(
                                index < controller.rating.value
                                    ? Icons.star
                                    : Icons.star_border,
                                color: Colors.amber,
                                size: 40,
                              ),
                            );
                          }),
                        ))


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
                                      propDetailcontroller.currentImage.value ==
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
                      _DescriptionSection(property.description),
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
                color: Colors.white,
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
                           print(property.id);
                           print(controller.rating.value);
                           Backendratingcontroller back=Get.put(Backendratingcontroller());
                           back.submitRating(id: property.id.toString(), rating: controller.rating.value.toString());
                          Get.snackbar(
                            'Reserved'.tr,
                            'Your stay has been reserved successfully'.tr,
                            snackPosition: SnackPosition.BOTTOM,
                          );
                        }
                      : null,
                  child:  Text(
                    'Reserve'.tr,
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
       Text(' night'.tr),
    ],
  );
}

Widget _DescriptionSection(String d) {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children:  [
      Text(
        'About this place'.tr,
        style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
      ),
      SizedBox(height: 8),
      Text(
        d,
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
         Text(
          'Your trip'.tr,
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
        ),
        const SizedBox(height: 12),
        InkWell(
          onTap: () async {

            Get.bottomSheet(
              Container(
                padding: const EdgeInsets.all(16),
                decoration: const BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
                ),
                child: BookingCalendar(
                  property: property,
                  onRangeSelected: (range) {
                    // 👈 save to your controller exactly like you wanted
                    bookingController.setDates(range.start, range.end);
                    print("Saved Start: ${range.start}, End: ${range.end}");
                  },
                ),
              ),
              isScrollControlled: true,
            );
          }
          ,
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
                    ? 'Add dates'.tr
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
            'Total \$${bookingController.totalPrice(property.price)}'.tr,
            style: const TextStyle(fontWeight: FontWeight.w600),
          );
        }),
      ],
    ),
  );
}

class RatingController extends GetxController {
  // Observable variable to store the rating
  var rating = 0.obs;

  void updateRating(int value) {
    rating.value = value;
  }
}

class GetxRatingBar extends StatelessWidget {
  final RatingController controller = Get.put(RatingController());
  final int maxStars;

  GetxRatingBar({super.key, this.maxStars = 5});

  @override
  Widget build(BuildContext context) {
    return Obx(() => Row(
      mainAxisSize: MainAxisSize.min,
      children: List.generate(5, (index) {
        return GestureDetector(
          onTap: () => controller.updateRating(index + 1),
          child: Icon(
            index < controller.rating.value
                ? Icons.star
                : Icons.star_border,
            color: Colors.amber,
            size: 40,
          ),
        );
      }),
    ));
  }
}
